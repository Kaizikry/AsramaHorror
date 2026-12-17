-- One-time Edit command. Requires the existing objective room.
local room=workspace:FindFirstChild("GB_BilikWarden")
assert(room and room:FindFirstChild("Wall_Outer"),"Bilik Warden is missing.")
assert(not workspace:FindFirstChild("GB_WardenKey"),"Inspect the existing key before rebuilding.")
local model=Instance.new("Model")
model.Name="GB_WardenKey"
local function part(parent,name,size,pos,color,solid)
 local p=Instance.new("Part")
 p.Name=name;p.Size=size;p.Position=pos;p.Color=color
 p.Anchored=true;p.CanCollide=solid;p.CanTouch=false;p.CanQuery=solid
 p.Material=Enum.Material.SmoothPlastic
 p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=parent;return p
end
local wood=Color3.fromRGB(100,79,60)
part(model,"Desk_Top",Vector3.new(5,.4,7),Vector3.new(88.3,3.5,22),wood,true)
for _,x in {86.3,90.3} do for _,z in {19,25} do
 part(model,"Desk_Leg",Vector3.new(.5,2.3,.5),Vector3.new(x,2.15,z),wood,true)
end end
local board=part(model,"HookBoard",Vector3.new(.2,2.8,2),Vector3.new(90.8,5.7,29),Color3.fromRGB(65,69,73),false)
part(model,"Hook",Vector3.new(.7,.14,.14),Vector3.new(90.35,6.5,29),Color3.fromRGB(170,175,180),false)
local plaque=part(model,"LabelPlate",Vector3.new(.2,1.1,4.4),Vector3.new(90.8,7.8,29),Color3.fromRGB(35,40,45),false)
local gui=Instance.new("SurfaceGui")
gui.Name="Sign";gui.Face=Enum.NormalId.Left;gui.CanvasSize=Vector2.new(600,160)
gui.LightInfluence=0;gui.AlwaysOnTop=false
local label=Instance.new("TextLabel")
label.Name="Status";label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1
label.Text="KUNCI PINTU / GATE KEY";label.TextColor3=Color3.new(1,1,1)
label.Font=Enum.Font.SourceSansBold;label.TextScaled=true;label.Parent=gui;gui.Parent=plaque
local visual=Instance.new("Model");visual.Name="KeyVisual";visual.Parent=model
local gold=Color3.fromRGB(225,183,64)
for _,s in {
 {"Ring_Top",Vector3.new(.18,.16,1),Vector3.new(90.05,6.45,29)},
 {"Ring_Bottom",Vector3.new(.18,.16,1),Vector3.new(90.05,5.65,29)},
 {"Ring_Left",Vector3.new(.18,.8,.16),Vector3.new(90.05,6.05,28.58)},
 {"Ring_Right",Vector3.new(.18,.8,.16),Vector3.new(90.05,6.05,29.42)},
 {"Shaft",Vector3.new(.18,1.1,.18),Vector3.new(90.05,5.05,29)},
 {"Tooth_A",Vector3.new(.18,.18,.55),Vector3.new(90.05,4.6,29.2)},
 {"Tooth_B",Vector3.new(.18,.18,.45),Vector3.new(90.05,4.95,29.15)},
} do local p=part(visual,s[1],s[2],s[3],gold,false);p.Material=Enum.Material.Metal end
local anchor=part(model,"Interact",Vector3.new(.2,.2,.2),Vector3.new(89.85,5.65,29),gold,false)
anchor.Transparency=1
local prompt=Instance.new("ProximityPrompt")
prompt.Name="CollectPrompt";prompt.ObjectText="Gate Key";prompt.ActionText="Take for team"
prompt.KeyboardKeyCode=Enum.KeyCode.E;prompt.GamepadKeyCode=Enum.KeyCode.ButtonX
prompt.MaxActivationDistance=7;prompt.RequiresLineOfSight=true;prompt.HoldDuration=0
prompt.ClickablePrompt=true;prompt.Parent=anchor
model.Parent=workspace
local legacy=game.StarterPlayer.StarterPlayerScripts:FindFirstChild("HUDClient")
if legacy then
 assert(string.find(legacy.Source,"KeyColors") and string.find(legacy.Source,"KeyBar"),"Inspect the changed legacy HUD before archiving.")
 local archive=game.ServerStorage:FindFirstChild("GreyboxArchive")
 assert(archive and not archive:FindFirstChild("HUDClient"),"Inspect the legacy archive first.")
 legacy.Parent=archive
end
return "Added desk, labeled hook and shared gate-key pickup geometry."
