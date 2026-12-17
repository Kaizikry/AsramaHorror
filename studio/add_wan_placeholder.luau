-- One-time additive Edit setup. Existing map and player controllers are untouched.
assert(not workspace:FindFirstChild("GB_Wan"),"Wan already exists; inspect before rebuilding")
local wan=Instance.new("Model");wan.Name="GB_Wan"
local home=CFrame.lookAt(Vector3.new(60,4,52),Vector3.new(30,4,52))
local function part(name,size,offset,color)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.CFrame=home*CFrame.new(offset)
 p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false
 p.Material=Enum.Material.SmoothPlastic;p.Color=color;p.Parent=wan;return p
end
local shirt=Color3.fromRGB(75,83,65)
local dark=Color3.fromRGB(30,34,32)
wan.PrimaryPart=part("Root",Vector3.new(1,1,1),Vector3.zero,dark);wan.PrimaryPart.Transparency=1
part("Body",Vector3.new(2.3,2.6,1.3),Vector3.new(0,.1,0),shirt)
part("Head",Vector3.new(1.25,1.3,1.25),Vector3.new(0,2.05,0),Color3.fromRGB(153,119,88))
part("Cap",Vector3.new(1.4,.35,1.4),Vector3.new(0,2.8,0),dark)
for _,x in {-1,1} do
 part(x<0 and "LeftArm" or "RightArm",Vector3.new(.65,2.4,.75),Vector3.new(x*1.5,0,0),shirt)
 part(x<0 and "LeftLeg" or "RightLeg",Vector3.new(.85,1.6,.85),Vector3.new(x*.6,-2,0),dark)
 part(x<0 and "LeftSlipper" or "RightSlipper",Vector3.new(.95,.2,1.4),Vector3.new(x*.6,-2.9,-.2),Color3.fromRGB(75,65,48))
end
local torch=part("Torch",Vector3.new(.45,.45,1.2),Vector3.new(1.5,-.7,-.8),dark)
local light=Instance.new("SpotLight");light.Name="WanBeam";light.Face=Enum.NormalId.Front
light.Brightness=3;light.Range=45;light.Angle=55;light.Color=Color3.fromRGB(255,217,145);light.Shadows=true;light.Parent=torch
wan:SetAttribute("Home",home);wan:SetAttribute("State","Idle");wan:SetAttribute("TargetUserId",0)
wan.Parent=workspace
local route=Instance.new("Folder");route.Name="GB_WanPatrol"
for i,pos in {Vector3.new(60,4,52),Vector3.new(0,4,52),Vector3.new(0,4,0),Vector3.new(60,4,0),Vector3.new(80,4,0),Vector3.new(80,4,26),Vector3.new(80,4,52)} do
 local v=Instance.new("Vector3Value");v.Name=tostring(i);v.Value=pos;v.Parent=route
end
route.Parent=workspace
local state=Instance.new("Folder");state.Name="AsramaWanState"
for _,name in {"Waypoints","Sight"} do local f=Instance.new("Folder");f.Name=name;f.Parent=state end
state.Parent=game:GetService("ServerStorage")
return "Added Wan blockout, seven patrol destinations and server state containers"
