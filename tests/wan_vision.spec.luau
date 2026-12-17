-- Play server. Real map, stock ready character; restores positions and AI afterward.
local Services=game.ServerScriptService.Services
local Vision=require(Services.WanVision)
local Wan=require(Services.WanService)
local p=assert(game.Players:GetPlayers()[1])
local c=assert(p.Character);local saved=c:GetPivot()
local wan=workspace.GB_Wan
local r=game.ReplicatedStorage.AsramaRound.Members[tostring(p.UserId)]
assert(r:GetAttribute("Status")=="Active")
local protection=r:GetAttribute("ProtectedUntil") or 0
r:SetAttribute("ProtectedUntil",0)
local function look(position,at) wan:PivotTo(CFrame.lookAt(position,at)) end
local function position(value) c:PivotTo(CFrame.new(value)) end
local wall
local ok,err=pcall(function()
 look(Vector3.new(10,4,0),Vector3.new(20,4,0));position(Vector3.new(18,4,0))
 assert(Vision.canSee(p),"Visible ahead")
 position(Vector3.new(0,4,0));assert(not Vision.canSee(p),"Behind is outside cone")
 position(Vector3.new(80,4,0));assert(not Vision.canSee(p),"Range limit")
 position(Vector3.new(18,4,0))
 wall=Instance.new("Part");wall.Name="WanVisionTestWall";wall.Size=Vector3.new(1,10,10);wall.Position=Vector3.new(14,6,0);wall.Anchored=true;wall.Parent=workspace
 assert(not Vision.canSee(p),"Solid wall blocks sight")
 wall.CanCollide=false;assert(Vision.canSee(p),"Noncolliding decoration does not block")
 wall:Destroy();wall=nil
 r:SetAttribute("Status","Recovering");assert(not Vision.canSee(p),"Recovering is ineligible")
 r:SetAttribute("Status","Escaped");assert(not Vision.canSee(p),"Escaped is ineligible")
 r:SetAttribute("Status","Eliminated");assert(not Vision.canSee(p),"Eliminated is ineligible")
 r:SetAttribute("Status","Disconnected");assert(not Vision.canSee(p),"Disconnected is ineligible")
 r:SetAttribute("Status","Active")
 p.Character:SetAttribute("FlashlightOn",false);assert(Vision.canSee(p),"Flashlight off does not hide a visible player")
end)
if wall then wall:Destroy() end
r:SetAttribute("Status","Active");c:PivotTo(saved);c.HumanoidRootPart.Anchored=false
r:SetAttribute("ProtectedUntil",protection)
Wan.Reset()
assert(ok,err)
return "PASS: forward cone, range, solid/noncolliding cover, inactive states and flashlight-independent vision"
