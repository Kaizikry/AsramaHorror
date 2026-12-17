-- Play server, after round_escape. Real character reload; bounded readiness wait.
local RS=game:GetService("ReplicatedStorage")
local round=RS.AsramaRound
local p=assert(game.Players:GetPlayers()[1])
local Round=require(game.ServerScriptService.Services.RoundService)
local Prep=require(game.ServerScriptService.Services.PrepCodeService)
local id=round:GetAttribute("RoundId")
assert(Round.RequestRestart(p,id))
assert(not Round.RequestRestart(p,id),"Duplicate restart rejected")
assert(not Round.Transition(p,"Eliminated",id),"Stale transition rejected")
assert(round:GetAttribute("RoundId")==id+1)
local o=RS.AsramaObjectives
for _,attribute in {"HasGateKey","GateKeyApplied","GateCodeAccepted","GateUnlocked"} do assert(o:GetAttribute(attribute)==false,attribute) end
assert(o:GetAttribute("JournalCode")=="" and o:GetAttribute("KeypadOperator")==0)
assert(string.match(Prep.GetCode(),"^%d%d%d%d$"))
assert(workspace.GB_PrepCodeNote.Paper.Note.Code.Text==Prep.GetCode())
assert(workspace.GB_GateApproach.Gate_Placeholder.CanCollide)
local deadline=os.clock()+30
local r=round.Members:FindFirstChild(tostring(p.UserId))
while r:GetAttribute("Status")~="Active" and os.clock()<deadline do task.wait(.1) end
assert(r:GetAttribute("Status")=="Active","Character did not return")
assert(r:GetAttribute("Catches")==0 and r:GetAttribute("ProtectedUntil")==0,"Personal capture state resets")
local root=p.Character.HumanoidRootPart
assert(not root.Anchored and (root.Position-workspace.SpawnLocation.Position).Magnitude<12)
return "PASS: one restart, stale rejection, full objectives/code reset and fresh Dorm 8 character"
