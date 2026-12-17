-- Play server, fresh solo round. Explicit chase/position fixtures isolate server validation.
-- Uses actual character reloads and leaves Results after the third capture.
local p=assert(game.Players:GetPlayers()[1])
local S=game.ServerScriptService.Services
local Capture=require(S.CaptureService)
local Config=require(S.CaptureConfig)
local Gate=require(S.GateService)
local Wan=require(S.WanService)
local Vision=require(S.WanVision)
local round=game.ReplicatedStorage.AsramaRound
assert(#game.Players:GetPlayers()==1,"Solo check")
local Round=require(S.RoundService)
if round:GetAttribute("Phase")=="Playing" then Round.Transition(p,"Eliminated",round:GetAttribute("RoundId")) end
assert(Round.RequestRestart(p,round:GetAttribute("RoundId")),"Fresh fixture attempt")
local readyDeadline=os.clock()+25
repeat task.wait(.1) until (p.Character and p.Character:GetAttribute("MovementReady") and round.Members[tostring(p.UserId)]:GetAttribute("Status")=="Active") or os.clock()>readyDeadline
Wan.Reset()
local r=round.Members[tostring(p.UserId)]
assert(r:GetAttribute("Status")=="Active" and (r:GetAttribute("Catches") or 0)==0,"Start a fresh ready round")
local id=round:GetAttribute("RoundId")
local function move(pos) p.Character:PivotTo(CFrame.new(pos));p.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero end
local function chase()
 Wan.Reset();move(Vector3.new(77,4,90))
 workspace.GB_Wan:PivotTo(CFrame.lookAt(Vector3.new(77,4,87.5),Vector3.new(77,4,90)))
 workspace.GB_Wan:SetAttribute("State","Chase");workspace.GB_Wan:SetAttribute("TargetUserId",p.UserId)
end
move(Vector3.new(86,4,29));assert(require(S.GateKeyService).TryCollect(p))
move(Vector3.new(-26,4,26));assert(require(S.PrepCodeService).RecordForTeam(p))
local code=game.ReplicatedStorage.AsramaObjectives:GetAttribute("JournalCode")
chase()
assert(not Capture.TryCapture(p,id-1),"Stale round rejected")
workspace.GB_Wan:SetAttribute("TargetUserId",0);assert(not Capture.TryCapture(p,id),"Wrong target rejected")
workspace.GB_Wan:SetAttribute("TargetUserId",p.UserId)
local wall=Instance.new("Part");wall.Name="CaptureTestWall";wall.Size=Vector3.new(8,10,.3);wall.Position=Vector3.new(77,5,88.75);wall.Anchored=true;wall.Parent=workspace
local blocked=not Capture.TryCapture(p,id);wall:Destroy();assert(blocked,"Solid wall blocks capture")
move(Vector3.new(77,4,92));assert(not Capture.TryCapture(p,id),"Out of range rejected")
for count=1,3 do
 r:SetAttribute("ProtectedUntil",0) -- Controlled expiry fixture; natural expiry is checked separately.
 chase()
 assert(Gate.OpenKeypad(p),"Fixture operator admission")
 local old=p.Character
 assert(Capture.TryCapture(p,id),"Valid capture")
 assert(r:GetAttribute("Catches")==count)
 assert(not Capture.TryCapture(p,id),"Duplicate capture rejected")
 assert(game.ReplicatedStorage.AsramaObjectives:GetAttribute("KeypadOperator")==0,"Capture releases keypad")
 assert(game.ReplicatedStorage.AsramaObjectives:GetAttribute("HasGateKey"))
 assert(game.ReplicatedStorage.AsramaObjectives:GetAttribute("JournalCode")==code,"Journal survives")
 if count<3 then
  assert(r:GetAttribute("Status")=="Recovering" and round:GetAttribute("Phase")=="Playing")
  assert(old.HumanoidRootPart.Anchored)
  local deadline=os.clock()+25
  while (p.Character==old or r:GetAttribute("Status")~="Active" or not p.Character:GetAttribute("MovementReady")) and os.clock()<deadline do task.wait(.1) end
  assert(p.Character~=old and r:GetAttribute("Status")=="Active","Automatic recovery")
  assert(p.Character:GetAttribute("MovementReady"),"Movement reload ready")
  assert((p.Character.HumanoidRootPart.Position-workspace.SpawnLocation.Position).Magnitude<12)
  assert(not p.Character.HumanoidRootPart.Anchored and p.Character:GetAttribute("Stamina")==100)
  local protected=r:GetAttribute("ProtectedUntil")
  assert(protected>workspace:GetServerTimeNow(),"Protection starts at recovery")
  workspace.GB_Wan:PivotTo(CFrame.lookAt(p.Character.HumanoidRootPart.Position+Vector3.new(0,0,2.5),p.Character.HumanoidRootPart.Position))
  workspace.GB_Wan:SetAttribute("State","Chase");workspace.GB_Wan:SetAttribute("TargetUserId",p.UserId)
  assert(not Vision.canSee(p) and not Capture.TryCapture(p,id),"Protected player cannot be spotted or caught")
  Wan.Reset()
 else
  assert(r:GetAttribute("Status")=="Eliminated" and round:GetAttribute("Phase")=="Results")
  assert(round:GetAttribute("EscapedCount")==0 and not round:GetAttribute("TeamSuccess"))
  task.wait(Config.RecoverySeconds+.2)
  assert(p.Character==old and r:GetAttribute("Status")=="Eliminated","No third-catch recovery")
 end
end
return "PASS: capture validation, duplicate/stale rejection, shared objectives/keypad, two protected recoveries and third-catch solo failure"
