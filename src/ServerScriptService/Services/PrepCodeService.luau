local Players=game:GetService("Players")
local state=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local Interaction=require(script.Parent.ObjectiveInteraction)
local note=workspace:WaitForChild("GB_PrepCodeNote")
local anchor=note:WaitForChild("Interact")
local prompt=anchor:WaitForChild("ReadPrompt")
local paper=note.Paper.Note
local roundState=game:GetService("ServerStorage"):WaitForChild("AsramaRoundState")
local connected=false
local lastRequest={}
local PrepCode={}
function PrepCode.GetCode()
 return roundState:GetAttribute("GateCode") or ""
end
-- The future round controller resets code and key independently.
function PrepCode.Reset()
 local code=string.format("%04d",Random.new():NextInteger(0,9999))
 roundState:SetAttribute("GateCode",code)
 table.clear(lastRequest)
 paper.Code.Text=code
 paper.Footer.Text="Record for the whole team"
 state:SetAttribute("JournalCode","")
 prompt.Enabled=true
end
function PrepCode.RecordForTeam(player)
 if not prompt.Enabled or state:GetAttribute("JournalCode")~="" then return false end
 local now=os.clock()
 if lastRequest[player] and now-lastRequest[player]<.2 then return false end
 lastRequest[player]=now
 if not Interaction.canUse(player,anchor,8) then return false end
 -- Keep the claim synchronous; the paper stays available to read visually.
 state:SetAttribute("JournalCode",PrepCode.GetCode())
 prompt.Enabled=false
 paper.Footer.Text="RECORDED IN SHARED JOURNAL"
 return true
end
function PrepCode.Init()
 if connected then return end
 connected=true
 PrepCode.Reset()
 prompt.Triggered:Connect(PrepCode.RecordForTeam)
 Players.PlayerRemoving:Connect(function(player) lastRequest[player]=nil end)
end
return PrepCode
