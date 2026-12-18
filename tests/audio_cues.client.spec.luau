-- Client, disposable solo Play session. Uses a local Wan fixture, never server AI truth.
local runtime=assert(game.SoundService:FindFirstChild("AsramaAudioRuntime"))
local round=game.ReplicatedStorage.AsramaRound
assert(round:GetAttribute("Phase")=="Playing")
local deadline=os.clock()+15
repeat
 local ready=true
 for _,f in runtime:GetChildren() do if not f.Player.IsReady then ready=false end end
 if ready then break end
 task.wait(.2)
until os.clock()>deadline
for _,f in runtime:GetChildren() do assert(f.Player.IsReady,f.Name.." asset unavailable") end
local real=workspace:FindFirstChild("GB_Wan")
if real then real.Name="AudioTest_OriginalWan" end
local fixture=Instance.new("Model");fixture.Name="GB_Wan"
local root=Instance.new("Part");root.Anchored=true;root.CanCollide=false;root.Transparency=1
root.CFrame=workspace.CurrentCamera.CFrame*CFrame.new(0,0,-6);root.Parent=fixture
fixture.PrimaryPart=root;fixture:SetAttribute("State","Idle");fixture.Parent=workspace
local analyzer=Instance.new("AudioAnalyzer");analyzer.Parent=game.SoundService
local wire=Instance.new("Wire");wire.SourceInstance=runtime.Whistle.Player;wire.TargetInstance=analyzer;wire.Parent=analyzer
local phase,id=round:GetAttribute("Phase"),round:GetAttribute("RoundId")
local function count(name,attribute) return runtime[name]:GetAttribute(attribute or "Played") or 0 end
local peak=0
local ok,err=xpcall(function()
 task.wait(.3)
 local initial={}
 for _,name in {"Spotting","Search","Whistle","Footstep"} do initial[name]=count(name) end
 for _,pair in {{"Spotting","Spotting"},{"Search","Search"},{"Chase","Whistle"}} do
  fixture:SetAttribute("State",pair[1]);task.wait(.25)
  assert(count(pair[2])==initial[pair[2]]+1,pair[2].." transition")
  for _,other in {"Spotting","Search","Patrol","Whistle"} do
   if other~=pair[2] then assert(not runtime[other].Player.IsPlaying,"Bark priority: "..other) end
  end
 end
 for _=1,20 do peak=math.max(peak,analyzer.PeakLevel);task.wait(.05) end
 assert(peak>0,"Whistle decoded signal")
 fixture:SetAttribute("State","Idle");task.wait(.2)
 fixture:SetAttribute("State","Chase");task.wait(.2)
 assert(count("Whistle")==initial.Whistle+1,"Chase cooldown")
 fixture:SetAttribute("State","Patrol");task.wait(.2)
 for _=1,13 do root.Position+=Vector3.new(1,0,0);task.wait(.12) end
 assert(count("Footstep")>=initial.Footstep+3,"Movement-driven steps")
 local steps=count("Footstep");task.wait(.4)
 assert(count("Footstep")==steps,"Stationary Wan has no steps")
 root.Position+=Vector3.new(20,0,0);task.wait(.2)
 assert(count("Footstep")==steps,"Teleport has no footstep burst")
 local players=#runtime:GetChildren()
 round:SetAttribute("Phase","Results");task.wait(.3)
 for _,f in runtime:GetChildren() do assert(not f.Player.IsPlaying,"Results stops "..f.Name) end
 round:SetAttribute("RoundId",id+1);round:SetAttribute("Phase","Playing");task.wait(.3)
 assert(#runtime:GetChildren()==players,"Restart reuses audio graph")
 fixture:SetAttribute("State","Idle");task.wait(.2)
 fixture:SetAttribute("State","Chase");task.wait(.2)
 assert(count("Whistle")==initial.Whistle+2,"New round clears cooldown")
 assert(game.SoundService.DefaultListenerLocation==Enum.ListenerLocation.Camera)
end,debug.traceback)
round:SetAttribute("Phase",phase);round:SetAttribute("RoundId",id)
analyzer:Destroy();fixture:Destroy();if real then real.Name="GB_Wan" end
assert(ok,err)
return "PASS: ready assets, state cues, decoded whistle signal, cooldown, steps/stationary/teleport, Results silence and reusable restart graph; peak="..peak
