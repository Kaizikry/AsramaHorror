-- One-time Edit command; a fixed noticeboard position for the greybox.
assert(workspace:FindFirstChild("GB_BilikPrep"),"Bilik Prep is missing.")
assert(not workspace:FindFirstChild("GB_PrepCodeNote"),"Inspect the existing note before rebuilding.")
assert(not game.ServerStorage:FindFirstChild("AsramaRoundState"),"Inspect existing round state before installing.")
local model=Instance.new("Model");model.Name="GB_PrepCodeNote"
local function part(name,size,position,color)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.Position=position;p.Color=color
 p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false
 p.Material=Enum.Material.SmoothPlastic;p.Parent=model;return p
end
part("Noticeboard",Vector3.new(.3,6,8),Vector3.new(-30.8,6,26),Color3.fromRGB(108,78,50))
local paper=part("Paper",Vector3.new(.1,4.6,4),Vector3.new(-30.55,5.9,26),Color3.fromRGB(236,231,213))
local gui=Instance.new("SurfaceGui");gui.Name="Note";gui.Face=Enum.NormalId.Right
gui.CanvasSize=Vector2.new(600,690);gui.LightInfluence=0;gui.AlwaysOnTop=false;gui.Parent=paper
local function label(name,text,y,height,size)
 local l=Instance.new("TextLabel");l.Name=name;l.Text=text
 l.Position=UDim2.fromScale(.05,y);l.Size=UDim2.fromScale(.9,height)
 l.BackgroundTransparency=1;l.TextColor3=Color3.fromRGB(30,33,35)
 l.Font=Enum.Font.SourceSansBold;l.TextSize=size;l.TextWrapped=true;l.Parent=gui
 return l
end
label("Title","NOTIS PENYELENGGARAAN\nPINTU BELAKANG",.06,.24,37)
label("Description","BACK GATE CODE",.32,.1,32)
label("Code","----",.43,.27,106)
label("Footer","Record for the whole team",.75,.17,31)
local anchor=part("Interact",Vector3.new(.2,.2,.2),Vector3.new(-30.15,5.9,26),Color3.new(1,1,1))
anchor.Transparency=1
local prompt=Instance.new("ProximityPrompt");prompt.Name="ReadPrompt"
prompt.ObjectText="Gate code note";prompt.ActionText="Record for team"
prompt.KeyboardKeyCode=Enum.KeyCode.E;prompt.GamepadKeyCode=Enum.KeyCode.ButtonX
prompt.HoldDuration=0;prompt.MaxActivationDistance=7
prompt.RequiresLineOfSight=true;prompt.ClickablePrompt=true;prompt.Parent=anchor
model.Parent=workspace
local roundState=Instance.new("Folder");roundState.Name="AsramaRoundState"
roundState:SetAttribute("GateCode","");roundState.Parent=game.ServerStorage
game.ReplicatedStorage.AsramaObjectives:SetAttribute("JournalCode","")
return "Added the labeled gate-maintenance note to Bilik Prep."
