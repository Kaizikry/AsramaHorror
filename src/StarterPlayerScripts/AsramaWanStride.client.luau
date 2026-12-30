-- Client presentation for Wan's anchored, server-driven model.
local RunService = game:GetService("RunService")
local storage = game:GetService("ReplicatedStorage")
local audio = require(storage:WaitForChild("AsramaAudio"):WaitForChild("Config"))
local round = storage:WaitForChild("AsramaRound")
local cf, angles = CFrame.new, CFrame.Angles
local group = {
    Head="head", Cap="head", CapCrown="head", Peak="head", CapBadge="head", Nose="head", Moustache="head",
    LeftLeg="leftLeg", LeftSlipper="leftFoot", RightLeg="rightLeg", RightSlipper="rightFoot",
    LeftHand="freeArm", LeftArm="freeArm", RightArm="torchArm", RightForearm="torchArm",
    TorchHand="torchArm", Torch="torchArm", TorchLens="torchArm", TorchBezel="torchArm",
}
local function hinge(x,y,z,rx,rz)
    return cf(x,y,z) * angles(rx,0,rz or 0) * cf(-x,-y,-z)
end
local wan, added, removed, previous, roundId
local pieces = {}
local phase, weight, chase, still = 0,0,0,0
local searchWeight = 0
local function register(p)
    if p:IsA("BasePart") and p:GetAttribute("StrideRest") then
        pieces[p] = {rest=p:GetAttribute("StrideRest"), group=group[p.Name] or "torso"}
    end
end
local function bind(model)
    if added then added:Disconnect(); removed:Disconnect() end
    table.clear(pieces)
    searchWeight = 0
    wan, previous, phase, weight, chase, still = model,nil,0,0,0,0
    if wan then
        added = wan.DescendantAdded:Connect(register)
        removed = wan.DescendantRemoving:Connect(function(p) pieces[p]=nil end)
        for _,p in wan:GetDescendants() do register(p) end
    end
end
RunService.PreRender:Connect(function(dt)
    local model = workspace:FindFirstChild("GB_Wan")
    if model ~= wan then bind(model) end
    local root = wan and wan.PrimaryPart
    if not root then previous=nil; return end
    local frame = root.CFrame
    local pos = frame.Position
    local delta = previous and (pos-previous)*Vector3.new(1,0,1) or Vector3.zero
    previous = pos
    local id = round:GetAttribute("RoundId")
    local state = wan:GetAttribute("State")
    local playing = round:GetAttribute("Phase") == "Playing"
    local walking = playing and (state == "Patrol" or state == "Chase" or state == "Investigate" or state == "Search" or state == "CheckLocker")
    local reset = id ~= roundId or delta.Magnitude >= audio.TeleportDistance
    roundId = id
    if reset or not playing then
        phase,weight,chase,still = 0,0,0,1
        searchWeight = 0
    else
        if walking and delta.Magnitude > .001 then
            phase = (phase + math.pi*delta.Magnitude/audio.StepDistance) % (2*math.pi)
            still = 0
        else
            still += dt
        end
        local blend = 1-math.exp(-14*dt)
        searchWeight += ((state == "Search" and 1 or 0)-searchWeight)*(1-math.exp(-6*dt))
        local target = walking and still < .09 and 1 or 0
        weight += (target-weight)*blend
        chase += ((state == "Chase" and 1 or 0)-chase)*blend
        if not walking and weight < .01 then phase=0 end
    end

    local swing = math.cos(phase)*weight
    local bend = math.sin(phase)
    local arc = (.42+.32*chase-.13*searchWeight)*swing
    local lift = (.16+.29*chase)*weight
    local bob = math.abs(bend)*(.065+.12*chase)*weight
    local sway = .055*swing
    local torso = cf(sway,bob,0)*hinge(0,-.82,0,-(.035+.19*chase)*weight,.045*swing)
    local function legPose(side)
        return cf(0,lift*math.max(0,-side*bend),0)*hinge(side*.60,-1.18,0,side*arc)
    end
    local left,right = legPose(-1),legPose(1)
    -- Round the ends of each glance into a brief hold. The torch trails the head.
    local clock = workspace:GetServerTimeNow()*1.8
    local function glance(t)
        local s = math.sin(t)
        return s*(1.5-.5*s*s)*searchWeight
    end
    local look = glance(clock)
    local shoulder = torso*angles(0,.10*look,0)
    local neck = cf(0,1.48,0)*angles(0,.46*look,0)*cf(0,-1.48,0)
    local torchScan = cf(1.25,1.12,0)*angles(.07*searchWeight,.39*glance(clock-.38),0)*cf(-1.25,-1.12,0)
    local transforms = {
        torso=shoulder, head=shoulder*neck, leftLeg=left, rightLeg=right,
        leftFoot=left*hinge(-.6,-2.82,0,.70*arc), rightFoot=right*hinge(.6,-2.82,0,-.70*arc),
        freeArm=shoulder*hinge(-1.25,1.12,0,(.40+.33*chase)*swing),
        -- A small translation keeps the lens and beam on Wan's heading throughout the lean.
        torchArm=torchScan*cf(sway*.6,bob*.55,-.12*chase*weight)*hinge(1.25,1.12,0,-.052*swing),
    }
    for part, info in pieces do
        part.CFrame = frame * transforms[info.group] * info.rest
    end
end)
