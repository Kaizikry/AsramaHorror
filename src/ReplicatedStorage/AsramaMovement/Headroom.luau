local Headroom={}

local function floorBelow(character)
 local root=character:FindFirstChild("HumanoidRootPart")
 if not root then return nil end
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character}
 params.RespectCanCollide=true
 return workspace:Raycast(root.Position,Vector3.new(0,-10,0),params)
end

function Headroom.measure(character)
 local root=character:FindFirstChild("HumanoidRootPart")
 local head=character:FindFirstChild("Head")
 local floor=floorBelow(character)
 if not root or not head or not floor then return 5.5 end
 return math.max(4,head.Position.Y+head.Size.Y/2-floor.Position.Y)
end

function Headroom.canStand(character)
 local root=character:FindFirstChild("HumanoidRootPart")
 local floor=floorBelow(character)
 if not root or not floor then return false end
 local height=character:GetAttribute("StandingHeight") or 5.5
 local torso=character:FindFirstChild("UpperTorso") or root
 local size=Vector3.new(math.max(root.Size.X,torso.Size.X)+0.1,height,math.max(root.Size.Z,torso.Size.Z)+0.1)
 local center=Vector3.new(root.Position.X,floor.Position.Y+0.15+height/2,root.Position.Z)
 local params=OverlapParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character}
 params.RespectCanCollide=true
 params.MaxParts=1
 return #workspace:GetPartBoundsInBox(CFrame.new(center)*root.CFrame.Rotation,size,params)==0
end

return Headroom

