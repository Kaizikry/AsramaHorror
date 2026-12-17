-- Developer integration check in Play Server. Leaves a fresh locked attempt.
-- Catches missing validation, erased progress, wrong code source, and stale occupancy.
local services=game.ServerScriptService.Services
assert(services:FindFirstChild("GateService"),"Gate interactions are not installed")
local Gate=require(services.GateService)
local Key=require(services.GateKeyService)
local Prep=require(services.PrepCodeService)
local state=game.ReplicatedStorage.AsramaObjectives
local round=game.ServerStorage.AsramaRoundState
local player=assert(game.Players:GetPlayers()[1],"Start Play with a player")
local character=assert(player.Character)
local root=character.HumanoidRootPart
local original=root.CFrame
local gate=workspace.GB_GateApproach
local function approach()
 root.CFrame=CFrame.new(77.5,4,89)
 root.AssemblyLinearVelocity=Vector3.zero
 task.wait(.1)
end
local function fixture()
 Gate.ResetAttempt()
 round:SetAttribute("GateCode","0042")
 workspace.GB_PrepCodeNote.Paper.Note.Code.Text="0042"
 approach()
end
local ok,err=xpcall(function()
 fixture()
 assert(not Gate.ApplyKey(player),"Uncollected key must fail")
 assert(not Gate.Submit(player,"0042"),"Nonoperator must fail")
 assert(Gate.OpenKeypad(player),"Nearby operator must be admitted")
 assert(not Gate.Submit(player,42),"Numeric code must be rejected")
 assert(not Gate.Submit(player,"42"),"Leading zeros are required")
 assert(not Gate.Submit(player,"9999"),"Wrong code must fail")
 assert(not Gate.Submit(player,"0042"),"Retry delay must hold")
 task.wait(1.6)
 assert(Gate.Submit(player,"0042"),"Stored leading-zero code must succeed")
 assert(state:GetAttribute("GateCodeAccepted") and not state:GetAttribute("GateUnlocked"))
 assert(gate.Gate_Placeholder.CanCollide,"Code alone must keep collision")
 state:SetAttribute("HasGateKey",true)
 assert(Gate.ApplyKey(player),"Code-first then key must unlock")
 assert(state:GetAttribute("GateUnlocked") and not gate.Gate_Placeholder.CanCollide)
 fixture()
 state:SetAttribute("HasGateKey",true)
 state:SetAttribute("JournalCode","0042")
 assert(Gate.ApplyKey(player) and not state:GetAttribute("GateUnlocked"))
 assert(Gate.OpenKeypad(player))
 assert(not Gate.Submit(player,"1234"))
 assert(state:GetAttribute("GateKeyApplied") and state:GetAttribute("JournalCode")=="0042")
 task.wait(1.6)
 assert(Gate.Submit(player,"0042") and state:GetAttribute("GateUnlocked"),"Key-first must unlock")
 fixture()
 assert(Gate.OpenKeypad(player))
 Gate.Release(player)
 assert(state:GetAttribute("KeypadOperator")==0,"Cancel must release")
 assert(Gate.OpenKeypad(player))
 root.CFrame=CFrame.new(0,4,-34)
 task.wait(.3)
 assert(state:GetAttribute("KeypadOperator")==0,"Moving away must release")
 assert(not Gate.ApplyKey(player) and not Gate.OpenKeypad(player),"Distant requests must fail")
 approach()
 local wall=Instance.new("Part")
 wall.Name="GateTestWall";wall.Anchored=true;wall.Size=Vector3.new(.5,10,12)
 wall.Position=Vector3.new(79.4,5,89);wall.Parent=workspace
 local blocked=not Gate.OpenKeypad(player)
 wall:Destroy()
 assert(blocked,"Wall must block keypad use")
 assert(Gate.OpenKeypad(player))
 Gate.ResetAttempt()
 assert(state:GetAttribute("KeypadOperator")==0 and not state:GetAttribute("GateUnlocked"))
 assert(not state:GetAttribute("HasGateKey") and state:GetAttribute("JournalCode")=="")
 assert(not state:GetAttribute("GateCodeAccepted") and not state:GetAttribute("GateKeyApplied"))
 assert(gate.Gate_Placeholder.CanCollide and gate.Gate_Placeholder.Transparency==0)
 assert(string.match(Prep.GetCode(),"^%d%d%d%d$"))
end,debug.traceback)
Gate.ResetAttempt()
if root.Parent then root.CFrame=original end
assert(ok,err)
return "Gate validation, leading zeros, retry, both orders, discovery persistence, cancel, distance, wall and reset passed."
