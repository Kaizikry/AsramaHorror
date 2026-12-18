-- Play server, one ready player. Scene/protection fixtures isolate locker rules.
local p=assert(game.Players:GetPlayers()[1]);assert(#game.Players:GetPlayers()==1)
local S=game.ServerScriptService.Services
local L=require(S.LockerService);local W=require(S.WanService);local R=require(S.RoundService)
local C=require(S.CaptureService);local E=require(S.RoundEligibility)
local round=game.ReplicatedStorage.AsramaRound
if round:GetAttribute("Phase")=="Playing" then R.Transition(p,"Eliminated",round:GetAttribute("RoundId")) end
assert(R.RequestRestart(p,round:GetAttribute("RoundId")))
local function ready()
 local deadline=os.clock()+25
 repeat task.wait(.1) until (p.Character and p.Character:GetAttribute("MovementReady") and E.participating(p)) or os.clock()>deadline
 assert(E.participating(p) and p.Character:GetAttribute("MovementReady"))
end
ready()
local m=E.record(p);local id=round:GetAttribute("RoundId")
local locker=workspace.GB_LockerPlaceholders.Locker_01_West
local frame=locker:GetAttribute("ExitCFrame")
local function move(cf) p.Character:PivotTo(cf);p.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero end
local function scene(seen)
 W.Reset();m:SetAttribute("ProtectedUntil",0);m:SetAttribute("LockerExitAt",0);move(frame)
 if seen then workspace.GB_Wan:PivotTo(CFrame.lookAt(frame.Position+frame.RightVector*10,frame.Position)) end
end
scene(false)
move(CFrame.new(76,4,90));assert(not L.TryEnter(p,locker,id),"Range rejected")
move(frame);m:SetAttribute("LockerEntryAt",0)
local wall=Instance.new("Part");wall.Anchored=true;wall.Size=Vector3.new(.3,8,8)
wall.Position=locker.Interact.Position+frame.LookVector*1.5;wall.Parent=workspace
assert(not L.TryEnter(p,locker,id),"Wall rejected");wall:Destroy();m:SetAttribute("LockerEntryAt",0)
assert(not L.TryEnter(p,locker,id-1),"Stale enter rejected")
assert(L.TryEnter(p,locker,id),"Unseen entry")
assert(m:GetAttribute("LockerId")==locker.Name and locker:GetAttribute("Occupant")==p.UserId)
assert(E.participating(p) and not E.active(p),"Hidden keeps round pending but cannot act")
assert(not L.NextWitness() and not require(S.WanVision).canSee(p))
assert(p.Character.Head.Transparency==1 and p.Character.HumanoidRootPart.Anchored)
assert(not require(S.GateService).OpenKeypad(p) and not R.CheckCrossing(p))
assert(not C.TryCapture(p,id) and not C.TryCaptureLocker(p,locker,id),"No blind or remote locker catch")
assert(not L.TryEnter(p,locker,id) and not L.RequestExit(p,id-1))
local block=Instance.new("Part");block.Anchored=true;block.Size=Vector3.new(4,8,12);block.CFrame=frame;block.Parent=workspace
assert(not L.RequestExit(p,id),"Blocked exit stays hidden safely");block:Destroy()
task.wait(.2)
assert(L.RequestExit(p,id) and not L.RequestExit(p,id),"One release")
assert(E.active(p) and not p.Character.HumanoidRootPart.Anchored and p.Character.Head.Transparency<1)
assert(locker:GetAttribute("Occupant")==0 and locker.Interact.HidePrompt.Enabled)
-- Chase flag alone is not evidence: Wan is far away and cannot see this entry.
scene(false);m:SetAttribute("LockerEntryAt",0)
workspace.GB_Wan:SetAttribute("State","Chase");workspace.GB_Wan:SetAttribute("TargetUserId",p.UserId)
assert(L.TryEnter(p,locker,id) and not L.NextWitness(),"Unseen chase entry conceals")
assert(L.RequestExit(p,id))
-- Actual sight, without Chase, records a witnessed entry and AI walks to the locker.
scene(true);m:SetAttribute("LockerEntryAt",0)
assert(require(S.WanVision).canSee(p))
assert(L.TryEnter(p,locker,id) and L.NextWitness()==locker)
assert(not C.TryCaptureLocker(p,locker,id),"Distant inspection cannot catch")
local deadline=os.clock()+15
repeat task.wait(.1) until m:GetAttribute("Catches")==1 or os.clock()>deadline
assert(m:GetAttribute("Catches")==1,"Wan did not approach/check the witnessed locker")
assert(locker:GetAttribute("Occupant")==0 and not m:GetAttribute("LockerId"))
ready();assert(m:GetAttribute("Catches")==1 and E.active(p))
-- Leave before the check. Emptying never grants remote capture credit.
scene(true);m:SetAttribute("LockerEntryAt",0)
assert(L.TryEnter(p,locker,id));assert(L.RequestExit(p,id))
m:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+60)
deadline=os.clock()+15
repeat task.wait(.1) until not locker:GetAttribute("WitnessedAt") or os.clock()>deadline
assert(not locker:GetAttribute("WitnessedAt"),"Wan never checked the empty locker")
assert(m:GetAttribute("Catches")==1 and E.active(p),"Empty check caught someone elsewhere")
-- Reset Character releases hidden occupancy without granting a catch.
W.Reset();move(frame);m:SetAttribute("LockerEntryAt",0)
assert(L.TryEnter(p,locker,id));p:LoadCharacterAsync();ready()
assert(locker:GetAttribute("Occupant")==0 and not m:GetAttribute("LockerId") and m:GetAttribute("Catches")==1)
m:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+120)
return "PASS: entry validation, unseen chase concealment, occupancy, blocked exit, witnessed AI approach/catch, empty check and character reset cleanup"
