-- Client, disposable Play, Playing phase. Stop Play after the fresh-controller probe.
local player=game.Players.LocalPlayer
local runtime=game.SoundService.AsramaAudioRuntime
local real=workspace:FindFirstChild("GB_Wan")
if real then real.Name="AudioTest_OriginalWan" end
local fixture=Instance.new("Model");fixture.Name="GB_Wan"
local root=Instance.new("Part");root.Anchored=true;root.CanCollide=false;root.Transparency=1
root.CFrame=workspace.CurrentCamera.CFrame*CFrame.new(0,0,-6);root.Parent=fixture
fixture.PrimaryPart=root;fixture:SetAttribute("State","Idle");fixture.Parent=workspace
local source=runtime.Spotting
local asset=source.Player.Asset
local played=source:GetAttribute("Played") or 0
local skipped=source:GetAttribute("Skipped") or 0
local clone
local ok,err=xpcall(function()
 source.Player:Stop();source.Player.Asset="";task.wait(.3)
 assert(not source.Player.IsReady)
 fixture:SetAttribute("State","Spotting");task.wait(.3)
 assert((source:GetAttribute("Skipped") or 0)==skipped+1)
 source.Player.Asset=asset
 local deadline=os.clock()+12
 repeat task.wait(.1) until source.Player.IsReady or os.clock()>deadline
 assert(source.Player.IsReady)
 task.wait(.4)
 assert(not source.Player.IsPlaying and (source:GetAttribute("Played") or 0)==played,"No late cue replay")
 -- Isolate startup binding. This is not an actual network join/reconnect test.
 fixture:SetAttribute("State","Chase");task.wait(.2)
 runtime.Name="AudioOriginalRuntime"
 clone=player.PlayerScripts.AsramaAudio:Clone();clone.Name="AudioFreshBindProbe";clone.Parent=player.PlayerScripts
 local fresh=game.SoundService:WaitForChild("AsramaAudioRuntime",5)
 assert(fresh,"Fresh controller started");task.wait(.5)
 assert((fresh.Whistle:GetAttribute("Played") or 0)==0,"No old chase whistle on binding")
 fixture:SetAttribute("State","Idle");task.wait(.3)
 fixture:SetAttribute("State","Chase");task.wait(.4)
 assert(fresh.Whistle:GetAttribute("Played")==1,"Future chase transition still cues")
end,debug.traceback)
source.Player.Asset=asset
fixture:Destroy();if real then real.Name="GB_Wan" end
if clone then clone:Destroy() end
assert(ok,err)
return "PASS: missing cue drops, late-ready cue stays silent, fresh controller consumes current Chase and plays future transition; STOP Play to discard probe graphs"
