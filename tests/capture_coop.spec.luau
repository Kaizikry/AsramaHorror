-- Play server with two real active clients in a fresh round. Leaves survivor at gate.
local players=game.Players:GetPlayers();assert(#players==2)
table.sort(players,function(a,b)return a.UserId>b.UserId end)
local a,b=players[1],players[2]
local S=game.ServerScriptService.Services
local Capture=require(S.CaptureService)
local Wan=require(S.WanService)
local round=game.ReplicatedStorage.AsramaRound
local ma=round.Members[tostring(a.UserId)]
local mb=round.Members[tostring(b.UserId)]
assert(ma and mb and ma:GetAttribute("Status")=="Active" and mb:GetAttribute("Status")=="Active")
assert(ma:GetAttribute("Catches")==0 and mb:GetAttribute("Catches")==0)
local function move(p,pos)p.Character:PivotTo(CFrame.new(pos));p.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero end
move(a,Vector3.new(86,4,29));assert(require(S.GateKeyService).TryCollect(a))
move(a,Vector3.new(-26,4,26));assert(require(S.PrepCodeService).RecordForTeam(a))
local journal=game.ReplicatedStorage.AsramaObjectives:GetAttribute("JournalCode")
for count=1,3 do
 ma:SetAttribute("ProtectedUntil",0) -- Expiry fixture; natural timer tested in solo.
 Wan.Reset();move(a,Vector3.new(40,4,52))
 workspace.GB_Wan:PivotTo(CFrame.lookAt(Vector3.new(42.5,4,52),Vector3.new(40,4,52)))
 workspace.GB_Wan:SetAttribute("State","Chase");workspace.GB_Wan:SetAttribute("TargetUserId",a.UserId)
 assert(not Capture.TryCapture(b,round:GetAttribute("RoundId")),"Only selected victim")
 assert(Capture.TryCapture(a,round:GetAttribute("RoundId")))
 assert(not Capture.TryCapture(a,round:GetAttribute("RoundId")),"One contact, one count")
 Wan.Reset()
 assert(mb:GetAttribute("Catches")==0 and mb:GetAttribute("Status")=="Active","Other player continues")
 assert(round:GetAttribute("Phase")=="Playing","Teammate keeps round alive")
 if count<3 then
  local deadline=os.clock()+25
  repeat task.wait(.1) until ma:GetAttribute("Status")=="Active" or os.clock()>deadline
  assert(ma:GetAttribute("Status")=="Active" and ma:GetAttribute("Catches")==count)
 else
  assert(ma:GetAttribute("Status")=="Eliminated" and ma:GetAttribute("Catches")==3)
  assert(not require(S.WanVision).canSee(a))
 end
end
assert(game.ReplicatedStorage.AsramaObjectives:GetAttribute("HasGateKey"))
assert(game.ReplicatedStorage.AsramaObjectives:GetAttribute("JournalCode")==journal)
move(b,Vector3.new(77,4,90));local Gate=require(S.GateService)
assert(Gate.ApplyKey(b) and Gate.OpenKeypad(b))
assert(Gate.Submit(b,require(S.PrepCodeService).GetCode()))
move(b,Vector3.new(76,4,91))
return "PASS: two real clients; only captured player's count changes, third catch spectates, shared discoveries survive; survivor ready to escape"
