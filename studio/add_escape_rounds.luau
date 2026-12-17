-- Run once in Edit; only adds the landing and round transport Instances.
assert(not workspace:FindFirstChild("GB_ExitLanding"),"Exit already installed")
local landing=Instance.new("Model")
landing.Name="GB_ExitLanding"
local function part(name,size,position)
 local p=Instance.new("Part")
 p.Name=name;p.Size=size;p.Position=position;p.Anchored=true
 p.Material=Enum.Material.Concrete;p.Color=Color3.fromRGB(75,85,80);p.Parent=landing
 return p
end
part("Floor",Vector3.new(12,1,15),Vector3.new(76,.5,100.5))
part("WestRail",Vector3.new(.5,4,15),Vector3.new(69.75,3,100.5))
part("EastRail",Vector3.new(.5,4,15),Vector3.new(82.25,3,100.5))
part("EndRail",Vector3.new(12,4,.5),Vector3.new(76,3,108.25))
local marker=part("ExitLine",Vector3.new(12,.05,.3),Vector3.new(76,1.03,94.25))
marker.Color=Color3.fromRGB(85,180,125);marker.CanCollide=false
landing.Parent=workspace
local round=Instance.new("Folder")
round.Name="AsramaRound";round:SetAttribute("Phase","Waiting");round:SetAttribute("RoundId",0)
local members=Instance.new("Folder");members.Name="Members";members.Parent=round
local restart=Instance.new("RemoteEvent");restart.Name="Restart";restart.Parent=round
round.Parent=game:GetService("ReplicatedStorage")
