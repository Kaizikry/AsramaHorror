local Players=game:GetService("Players")
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local Eligibility={}
function Eligibility.record(player)
 return round.Members:FindFirstChild(tostring(player.UserId))
end
function Eligibility.active(player)
 local record=Eligibility.record(player)
 return player.Parent==Players and round:GetAttribute("Phase")=="Playing" and record~=nil
  and record:GetAttribute("RoundId")==round:GetAttribute("RoundId") and record:GetAttribute("Status")=="Active"
end
return Eligibility
