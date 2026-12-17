-- Developer integration check: run in Server during Play, before the learner pickup.
local Players=game:GetService("Players")
local player=assert(Players:GetPlayers()[1],"Start Play first.")
local service=require(game.ServerScriptService.Services.GateKeyService)
local state=game.ReplicatedStorage.AsramaObjectives
local pickup=workspace.GB_WardenKey
local c=assert(player.Character)
local root=c:WaitForChild("HumanoidRootPart")
local saved=c:GetPivot()
service.Reset()
assert(not service.TryCollect(player),"A distant player must not collect the key.")
c:PivotTo(CFrame.new(86,4,29))
task.wait(.25)
local barrier=Instance.new("Part")
barrier.Name="GateKeyTestBarrier";barrier.Size=Vector3.new(.5,10,8)
barrier.CFrame=CFrame.new(88,5,29);barrier.Anchored=true;barrier.Parent=workspace
assert(not service.TryCollect(player),"A wall must block collection.")
barrier:Destroy()
task.wait(.25)
assert(service.TryCollect(player),"A living nearby player with clear sight must collect.")
assert(state:GetAttribute("HasGateKey")==true)
assert(not pickup.Interact.CollectPrompt.Enabled)
for _,part in pickup.KeyVisual:GetChildren() do assert(part.Transparency==1) end
assert(not service.TryCollect(player),"A repeated request must not grant another pickup.")
service.Reset()
assert(state:GetAttribute("HasGateKey")==false and pickup.Interact.CollectPrompt.Enabled)
for _,part in pickup.KeyVisual:GetChildren() do assert(part.Transparency==0) end
c:PivotTo(saved)
return "Gate key checks passed: distance, wall, valid claim, repeat, visual/state reset."
