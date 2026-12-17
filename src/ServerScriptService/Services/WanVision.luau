local Players=game:GetService("Players")
local Eligibility=require(script.Parent.RoundEligibility)
local Config=require(script.Parent.WanConfig)
local Vision={}
function Vision.canSee(player)
 if not Eligibility.active(player) then return false end
 local record=Eligibility.record(player)
 if (record:GetAttribute("ProtectedUntil") or 0)>workspace:GetServerTimeNow() then return false end
 local wan=workspace:FindFirstChild("GB_Wan")
 local character=player.Character
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local head=character and character:FindFirstChild("Head")
 local humanoid=character and character:FindFirstChildOfClass("Humanoid")
 if not wan or not root or not head or not humanoid or humanoid.Health<=0 then return false end
 local eye=wan.Head.Position
 local delta=head.Position-eye
 local distance=delta.Magnitude
 if distance~=distance or distance>Config.SightRange then return false end
 local flat=Vector3.new(delta.X,0,delta.Z)
 if flat.Magnitude>.01 and wan.PrimaryPart.CFrame.LookVector:Dot(flat.Unit)<math.cos(math.rad(Config.FieldOfView/2)) then return false end
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 local excluded={wan}
 -- Teammate bodies do not act as portable opaque cover.
 for _,p in Players:GetPlayers() do if p.Character then table.insert(excluded,p.Character) end end
 params.FilterDescendantsInstances=excluded
 params.RespectCanCollide=true
 for _,point in {head.Position,root.Position:Lerp(head.Position,.35)} do
  if not workspace:Raycast(eye,point-eye,params) then return true end
 end
 return false
end
return Vision
