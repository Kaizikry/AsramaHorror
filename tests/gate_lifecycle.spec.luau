-- Play Server. Tests orphan/exclusive ownership and death/respawn persistence.
local Gate=require(game.ServerScriptService.Services.GateService)
local state=game.ReplicatedStorage.AsramaObjectives
local player=assert(game.Players:GetPlayers()[1])
Gate.ResetAttempt()
local character=player.Character
character:PivotTo(CFrame.new(77.5,4,89))
character.HumanoidRootPart.Anchored=true
task.wait(.1)
state:SetAttribute("KeypadOperator",123456789)
assert(not Gate.OpenKeypad(player),"Another operator must block admission")
assert(state:GetAttribute("KeypadOperator")==123456789,"Admission must not steal ownership")
task.wait(.3)
assert(state:GetAttribute("KeypadOperator")==0,"Orphan owner must be released")
state:SetAttribute("HasGateKey",true)
state:SetAttribute("JournalCode",require(game.ServerScriptService.Services.PrepCodeService).GetCode())
assert(Gate.ApplyKey(player))
assert(Gate.OpenKeypad(player))
local journal=state:GetAttribute("JournalCode")
character.Humanoid.Health=0
task.wait(.3)
assert(state:GetAttribute("KeypadOperator")==0,"Death must release keypad immediately")
assert(state:GetAttribute("GateKeyApplied") and state:GetAttribute("JournalCode")==journal,"Death must preserve accepted/discovered progress")
local deadline=os.clock()+20
while (not player.Character or player.Character==character or not player.Character:GetAttribute("MovementReady")) and os.clock()<deadline do task.wait(.1) end
assert(player.Character and player.Character~=character,"Player must respawn")
assert(player.Character:GetAttribute("MovementReady"),"Movement must initialize on respawn")
assert(state:GetAttribute("GateKeyApplied") and state:GetAttribute("JournalCode")==journal)
Gate.ResetAttempt()
return "Exclusive admission, orphan cleanup, death release, respawn movement and retained team progress passed."
