-- Real two-client Play server, both Active in a fresh round.
local players=game.Players:GetPlayers();assert(#players==2)
table.sort(players,function(a,b)return a.UserId>b.UserId end)
local a,b=players[1],players[2]
local S=game.ServerScriptService.Services;local L=require(S.LockerService);local W=require(S.WanService)
local E=require(S.RoundEligibility);local C=require(S.CaptureService)
local round=game.ReplicatedStorage.AsramaRound;local id=round:GetAttribute("RoundId")
local ma=E.record(a);local mb=E.record(b);assert(E.active(a) and E.active(b))
local locker=workspace.GB_LockerPlaceholders.Locker_01_West
local frame=locker:GetAttribute("ExitCFrame")
W.Reset();ma:SetAttribute("ProtectedUntil",0);mb:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+120)
a.Character:PivotTo(frame);b.Character:PivotTo(frame)
assert(L.TryEnter(a,locker,id));assert(not L.TryEnter(b,locker,id),"One occupant wins")
assert(not L.RequestExit(b,id),"Cannot release someone else's locker")
assert(locker:GetAttribute("Occupant")==a.UserId and E.active(b) and not E.active(a))
b.Character:PivotTo(workspace.SpawnLocation.CFrame*CFrame.new(0,4,0))
assert(L.RequestExit(a,id))
-- A witnessed entry cannot later catch a different, unseen occupant.
ma:SetAttribute("LockerEntryAt",0);ma:SetAttribute("LockerExitAt",0)
a.Character:PivotTo(frame);workspace.GB_Wan:PivotTo(CFrame.lookAt(frame.Position+frame.RightVector*10,frame.Position))
assert(require(S.WanVision).canSee(a));assert(L.TryEnter(a,locker,id));assert(L.RequestExit(a,id))
ma:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+120)
a.Character:PivotTo(workspace.SpawnLocation.CFrame*CFrame.new(2,4,0))
mb:SetAttribute("LockerEntryAt",0);b.Character:PivotTo(frame)
assert(L.TryEnter(b,locker,id));assert(locker:GetAttribute("WitnessedUserId")==a.UserId)
assert(not C.TryCaptureLocker(b,locker,id),"Inspection cannot transfer to replacement occupant")
local deadline=os.clock()+15
repeat task.wait(.1) until not locker:GetAttribute("WitnessedAt") or os.clock()>deadline
assert(not locker:GetAttribute("WitnessedAt"),"Remembered locker was not checked")
assert(mb:GetAttribute("LockerId")==locker.Name and mb:GetAttribute("Catches")==0 and ma:GetAttribute("Catches")==0)
assert(round:GetAttribute("Phase")=="Playing","Hidden player keeps round alive")
return "PASS: two real clients, exclusive occupancy, owner-only exit and old witnessed entry cannot catch replacement occupant; Player2 remains hidden"
