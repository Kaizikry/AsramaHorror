-- Edit pass for the single west locker at Bilik Prep.
local locker = workspace.GB_LockerPlaceholders.Locker_01_West
if locker:FindFirstChild("PrepLockerFinish") then return "Prep locker already finished" end
assert(locker.Size == Vector3.new(3,7.5,4) and locker.LockerLabel.Face == Enum.NormalId.Right)
local finish = Instance.new("Model")
finish.Name = "PrepLockerFinish"
local v, rgb = Vector3.new, Color3.fromRGB
local enamel, edge, dark = rgb(72,101,94), rgb(116,136,120), rgb(38,52,52)
local function panel(name,size,position,color)
    local p = Instance.new("Part")
    p.Name,p.Size,p.Position = name,size,position
    p.Color,p.Material = color,Enum.Material.Metal
    p.Anchored,p.CanCollide,p.CanTouch,p.CanQuery = true,false,false,false
    p.Parent=finish
    return p
end
-- Keep the solid parent for Wan's sight checks and the server's occupancy logic.
panel("Back",v(.10,7.5,4),v(-5.94,4.75,42),dark)
for _,z in {40.06,43.94} do panel("Side",v(3,7.5,.12),v(-4.5,4.75,z),enamel) end
for _,y in {1.06,8.44} do panel("Cap",v(3,.12,4),v(-4.5,y,42),edge) end
for _,z in {40.25,43.75} do panel("DoorStile",v(.14,7.26,.37),v(-3.06,4.75,z),enamel) end
panel("LowerDoor",v(.14,3.48,3.18),v(-3.06,2.86,42),enamel)
panel("UpperDoor",v(.14,1.33,3.18),v(-3.06,7.72,42),enamel)
for i=0,4 do
    local slat=panel("Louver"..i,v(.16,.14,3.26),v(-3.04,4.68+i*.57,42),edge)
    slat.CFrame*=CFrame.Angles(0,0,math.rad(-18))
end
-- A bowed-out pull reads in profile along the corridor.
for _,y in {3.35,4.22} do panel("HandleFoot",v(.38,.13,.23),v(-2.84,y,43.38),dark) end
local pull=panel("Pull",v(.19,1.0,.21),v(-2.64,3.79,43.38),rgb(201,178,121))
pull.Reflectance=.12
local plate=panel("NumberPlate",v(.04,.97,.98),v(-2.96,7.73,42),dark)
locker.LockerLabel.Adornee=plate
locker.LockerLabel.CanvasSize=Vector2.new(240,240)
local text=locker.LockerLabel.TextLabel
text.BackgroundColor3=dark
text.TextColor3=rgb(238,230,205)
local direction=panel("PrepDirection",v(.07,1.16,3.3),v(5.95,6.0,42),dark)
local sign=Instance.new("SurfaceGui")
sign.Face=Enum.NormalId.Left
sign.Name="Direction"
sign.CanvasSize=Vector2.new(450,155)
sign.LightInfluence=.35
local label=Instance.new("TextLabel")
label.Size=UDim2.fromScale(1,1)
label.BackgroundTransparency=1
label.TextScaled=true
label.Font=Enum.Font.SourceSansBold
label.TextColor3=rgb(236,230,203)
label.Text="BILIK PREP  →"
label.Parent=sign
sign.Parent=direction
local eye=v(-4.25,5.64,42)
locker:SetAttribute("ViewCFrame",CFrame.lookAt(eye,eye+v(1,-.13,.18)))
locker:SetAttribute("PhysicalSlats",true)
locker.Transparency=1
finish.Parent=locker
return "Finished Locker 01 with physical slats"
