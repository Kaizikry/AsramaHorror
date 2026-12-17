-- One-time Edit command after the shared key and Prep note milestones.
local approach=assert(workspace:FindFirstChild("GB_GateApproach"))
assert(not approach:FindFirstChild("KeyInteract"),"Gate interactions already exist")
local gate=assert(approach:FindFirstChild("Gate_Placeholder"))
local keypad=assert(approach:FindFirstChild("Keypad_Placeholder"))
assert(gate.Position==Vector3.new(76,6,93.5),"Inspect changed gate geometry first")
local function anchor(name,position)
 local p=Instance.new("Part")
 p.Name=name;p.Size=Vector3.one;p.Position=position;p.Anchored=true
 p.Transparency=1;p.CanCollide=false;p.CanQuery=false;p.CanTouch=false;p.Parent=approach
 return p
end
local function prompt(parent,name,object,action)
 local p=Instance.new("ProximityPrompt")
 p.Name=name;p.ObjectText=object;p.ActionText=action;p.KeyboardKeyCode=Enum.KeyCode.E
 p.GamepadKeyCode=Enum.KeyCode.ButtonX;p.MaxActivationDistance=7;p.RequiresLineOfSight=true
 p.HoldDuration=0;p.Parent=parent
end
prompt(anchor("KeyInteract",Vector3.new(74,4.5,92.7)),"ApplyKeyPrompt","Gate lock","Apply shared key")
prompt(anchor("KeypadInteract",Vector3.new(81.35,4.5,90)),"KeypadPrompt","Gate keypad","Enter code")
local sign=Instance.new("SurfaceGui")
sign.Name="GateStatus";sign.Face=Enum.NormalId.Front;sign.CanvasSize=Vector2.new(720,260)
sign.LightInfluence=0;sign.AlwaysOnTop=false;sign.Parent=gate
local label=Instance.new("TextLabel")
label.Name="Status";label.Size=UDim2.fromScale(1,1);label.BackgroundColor3=Color3.fromRGB(25,30,35)
label.TextColor3=Color3.new(1,1,1);label.Font=Enum.Font.SourceSansBold;label.TextSize=52
label.TextWrapped=true;label.Text="LOCKED\nKey + code required";label.Parent=sign
local remote=Instance.new("RemoteEvent")
remote.Name="GateRequest";remote.Parent=game.ReplicatedStorage.AsramaObjectives
for _,name in {"GateKeyApplied","GateCodeAccepted","GateUnlocked"} do
 game.ReplicatedStorage.AsramaObjectives:SetAttribute(name,false)
end
game.ReplicatedStorage.AsramaObjectives:SetAttribute("KeypadOperator",0)
return "Added shared-key lock, keypad prompts, gate status and GateRequest."
