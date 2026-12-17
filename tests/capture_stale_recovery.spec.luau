-- Play server. Cancels recovery using a terminal transition, starts a new round,
-- then verifies the old delayed recovery cannot replace its fresh character.
local p=assert(game.Players:GetPlayers()[1]);assert(#game.Players:GetPlayers()==1)
local S=game.ServerScriptService.Services
local round=game.ReplicatedStorage.AsramaRound
local Round=require(S.RoundService)
local Capture=require(S.CaptureService)
local Wan=require(S.WanService)
local m=round.Members[tostring(p.UserId)]
assert(m:GetAttribute("Status")=="Active")
m:SetAttribute("ProtectedUntil",0)
Wan.Reset();p.Character:PivotTo(CFrame.new(40,4,52))
workspace.GB_Wan:PivotTo(CFrame.lookAt(Vector3.new(42.5,4,52),Vector3.new(40,4,52)))
workspace.GB_Wan:SetAttribute("State","Chase");workspace.GB_Wan:SetAttribute("TargetUserId",p.UserId)
local id=round:GetAttribute("RoundId")
assert(Capture.TryCapture(p,id))
assert(Round.Transition(p,"Eliminated",id))
assert(Round.RequestRestart(p,id))
local deadline=os.clock()+25
repeat task.wait(.1) until (p.Character and p.Character:GetAttribute("MovementReady") and round.Members[tostring(p.UserId)]:GetAttribute("Status")=="Active") or os.clock()>deadline
local fresh=p.Character
Wan.Reset()
task.wait(2.5)
assert(p.Character==fresh,"Old recovery replaced the new round character")
assert(round.Members[tostring(p.UserId)]:GetAttribute("Catches")==0)
assert(round.Members[tostring(p.UserId)]:GetAttribute("ProtectedUntil")==0)
assert(not Capture.TryCapture(p,id),"Old-round capture rejected")
return "PASS: delayed recovery is cancelled across terminal transition and new round"
