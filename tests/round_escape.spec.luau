-- Play server developer check. Uses one real player plus a synthetic roster member;
-- this is NOT a two-client playtest. Finishes at Results for UI inspection.
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local round=RS.AsramaRound
local services=game.ServerScriptService.Services
local Round=require(services.RoundService)
local Gate=require(services.GateService)
local Prep=require(services.PrepCodeService)
local Key=require(services.GateKeyService)
local Interaction=require(services.ObjectiveInteraction)
local p=assert(Players:GetPlayers()[1])
local r=assert(round.Members:FindFirstChild(tostring(p.UserId)))
assert(r:GetAttribute("Status")=="Active","Wait for an active character")
local root=p.Character.HumanoidRootPart
local function move(position) p.Character:PivotTo(CFrame.new(position));root.AssemblyLinearVelocity=Vector3.zero end
local id=round:GetAttribute("RoundId")
assert(not Round.RequestRestart(p,id),"Cannot restart a live round")
move(Vector3.new(76,4,92));Round.CheckCrossing(p)
move(Vector3.new(76,4,96));assert(not Round.CheckCrossing(p),"Locked crossing rejected")
-- Test fixture only: use the real Submit comparison against the definitive Prep code.
RS.AsramaObjectives:SetAttribute("HasGateKey",true)
move(Vector3.new(77,4,90));assert(Gate.ApplyKey(p))
assert(Gate.OpenKeypad(p));assert(Gate.Submit(p,Prep.GetCode()))
assert(RS.AsramaObjectives:GetAttribute("GateUnlocked"))
local other=Instance.new("Folder");other.Name="SyntheticTeammate"
other:SetAttribute("PlayerName","Synthetic teammate");other:SetAttribute("RoundId",id);other:SetAttribute("Status","Active");other.Parent=round.Members
move(Vector3.new(76,4,92));Round.CheckCrossing(p)
move(Vector3.new(76,4,96));assert(Round.CheckCrossing(p))
assert(round:GetAttribute("Phase")=="Playing","First co-op escape must not end round")
assert(r:GetAttribute("Status")=="Escaped" and not Round.CheckCrossing(p),"Duplicate escape rejected")
assert(root.Anchored,"Escaped player is inactive")
assert(not Gate.OpenKeypad(p) and not Key.TryCollect(p) and not Prep.RecordForTeam(p))
assert(not Interaction.canUse(p,workspace.GB_GateApproach.KeyInteract,8))
assert(not Round.Transition(p,"Active",id),"Terminal result cannot re-enter")
-- Remove synthetic fixture and re-evaluate using a controlled status fixture.
other:Destroy();r:SetAttribute("Status","Recovering")
assert(Round.Transition(p,"Escaped",id))
assert(round:GetAttribute("Phase")=="Results")
assert(round:GetAttribute("TeamSuccess") and round:GetAttribute("EscapedCount")==1)
assert(not Round.RequestRestart(p,id-1),"Stale restart rejected")
return "PASS: locked/valid/duplicate crossing, co-op continuation fixture, inactivity, solo results, stale restart"
