local Players=game:GetService("Players")
local Eligibility=require(script.Parent.RoundEligibility)
local Interaction={}
function Interaction.canUse(player,anchor,maxDistance)
 if not Eligibility.active(player) then return false end
 local character=player.Character
 local humanoid=character and character:FindFirstChildOfClass("Humanoid")
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local head=character and character:FindFirstChild("Head")
 if not humanoid or humanoid.Health<=0 or not root or not head or not character:IsDescendantOf(workspace) then return false end
 local distance=(root.Position-anchor.Position).Magnitude
 if distance~=distance or distance>maxDistance then return false end
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character}
 params.RespectCanCollide=true
 return workspace:Raycast(head.Position,anchor.Position-head.Position,params)==nil
end
return Interaction
