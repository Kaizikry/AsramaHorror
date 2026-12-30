local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local SoundService=game:GetService("SoundService")
local player=Players.LocalPlayer
local round=game.ReplicatedStorage:WaitForChild("AsramaRound")
local Config=require(game.ReplicatedStorage:WaitForChild("AsramaAudio"):WaitForChild("Config"))
local runtime=Instance.new("Folder");runtime.Name="AsramaAudioRuntime";runtime.Parent=SoundService
local sources,lockerRecords={},{}
local wan,root,lastPosition,lastMode,lastRound,lastPlaying
local distance,elapsed=0,0
local bucket=math.floor(workspace:GetServerTimeNow()/Config.PatrolSeconds)
local wanSources={}
local function anchor(name,position)
 local attachment=Instance.new("Attachment");attachment.Name=name
 attachment.Position=position;attachment.Parent=workspace.Terrain
 return attachment
end
local wanAnchor=anchor("WanAudio",Vector3.zero)

local function playing()
 return round:GetAttribute("Phase")=="Playing" and player.Presence==Enum.PlayerPresence.Connected
end
local function stop(source)
 source.audio:Stop();source.audio.TimePosition=0
end
local function create(name,key,position)
 local spec=Config[key]
 local folder=Instance.new("Folder");folder.Name=name;folder.Parent=runtime
 local audio=Instance.new("AudioPlayer");audio.Name="Player";audio.Asset=spec.Asset
 audio.Volume=spec.Volume;audio.Looping=spec.Loop==true;audio.Parent=folder
 local emitter=Instance.new("AudioEmitter");emitter.Name="Emitter"
 emitter.DistanceAttenuationMode=Enum.DistanceAttenuationMode.InverseTapered
 emitter.DistanceAttenuationBounds=NumberRange.new(spec.Near,spec.Far);emitter.Parent=position
 local wire=Instance.new("Wire");wire.SourceInstance=audio;wire.TargetInstance=emitter;wire.Parent=folder
 local source={audio=audio,emitter=emitter,folder=folder,key=key,last=-math.huge,spec=spec}
 table.insert(sources,source)
 return source
end
local function play(source)
 local now=os.clock()
 if not playing() or now-source.last<(source.spec.Cooldown or 0) then return false end
 source.last=now
 -- Drop unavailable one-shots; loading must never replay an old warning later.
 if not source.audio.IsReady then
  source.folder:SetAttribute("Skipped",(source.folder:GetAttribute("Skipped") or 0)+1)
  return false
 end
 stop(source);source.audio:Play()
 source.folder:SetAttribute("Played",(source.folder:GetAttribute("Played") or 0)+1)
 return true
end
local function bark(key)
 for _,name in {"Spotting","Search","Patrol","Whistle"} do
  if name~=key then stop(wanSources[name]) end
 end
 play(wanSources[key])
end
for _,key in {"Spotting","Search","Patrol","Whistle","Footstep"} do
 wanSources[key]=create(key,key,wanAnchor)
end

local function ambient(name,key,position)
 return create(name,key,position)
end
-- Quiet finite sources, placed without adding collision or changing the map.
local cricketAnchor=anchor("CourtyardAudio",Vector3.new(30,4,26))
ambient("Courtyard","Crickets",cricketAnchor)
for name,position in {
 DormHum=Vector3.new(15.7,9.5,-30),PrepHum=Vector3.new(-30.7,9.5,26),
 WardenHum=Vector3.new(90.7,9.5,26),
} do
 ambient(name,"Hum",anchor(name,position))
end

local function watchLocker(locker)
 if not locker:IsA("BasePart") or lockerRecords[locker] then return end
 local source=create(locker.Name,"Locker",locker)
 local record={occupant=locker:GetAttribute("Occupant") or 0}
 lockerRecords[locker]=record
 record.connection=locker:GetAttributeChangedSignal("Occupant"):Connect(function()
  local occupant=locker:GetAttribute("Occupant") or 0
  if occupant~=record.occupant then
   record.occupant=occupant
   if playing() then play(source) end
  end
 end)
 record.source=source
end
local function reset()
 for _,source in sources do stop(source);source.last=-math.huge end
 distance=0;lastPosition=nil
 bucket=math.floor(workspace:GetServerTimeNow()/Config.PatrolSeconds)
end
RunService.Heartbeat:Connect(function(dt)
 elapsed+=dt;if elapsed<Config.SampleSeconds then return end;elapsed=0
 local lockers=workspace:FindFirstChild("GB_LockerPlaceholders")
 if lockers then for _,locker in lockers:GetChildren() do watchLocker(locker) end end
 for locker,record in lockerRecords do
  if not locker:IsDescendantOf(workspace) then
   record.connection:Disconnect();stop(record.source);record.source.folder:Destroy()
   record.source.emitter:Destroy()
   local index=table.find(sources,record.source);if index then table.remove(sources,index) end
   lockerRecords[locker]=nil
  end
 end
 local currentWan=workspace:FindFirstChild("GB_Wan")
 local currentRoot=currentWan and currentWan.PrimaryPart
 local active=playing()
 local roundId=round:GetAttribute("RoundId")
 local mode=currentWan and currentWan:GetAttribute("State") or "Idle"
 local changedRound=roundId~=lastRound or active~=lastPlaying
 if changedRound or currentWan~=wan or currentRoot~=root then
  reset();wan=currentWan;root=currentRoot;lastMode=mode
 end
 if root then wanAnchor.Position=root.Position end
 lastRound=roundId;lastPlaying=active
 runtime:SetAttribute("RoundId",roundId);runtime:SetAttribute("Playing",active)
 runtime:SetAttribute("WanMode",mode)
 for _,source in sources do
  if source.spec.Loop then
   if active and source.audio.IsReady then
    if not source.audio.IsPlaying then source.audio:Play() end
   elseif source.audio.IsPlaying then stop(source) end
  end
 end
 if not active or not root then lastMode=mode;lastPosition=nil;distance=0;return end
 if mode~=lastMode then
  if mode=="Chase" then bark("Whistle")
  elseif mode=="Spotting" then bark("Spotting")
  elseif mode=="Search" then bark("Search") end
  lastMode=mode
 end
 local currentBucket=math.floor(workspace:GetServerTimeNow()/Config.PatrolSeconds)
 if currentBucket~=bucket then
  bucket=currentBucket
  if mode=="Patrol" and not wanSources.Whistle.audio.IsPlaying then bark("Patrol") end
 end
 local position=root.Position
 if lastPosition then
  local delta=Vector3.new(position.X-lastPosition.X,0,position.Z-lastPosition.Z).Magnitude
  local moving=mode=="Patrol" or mode=="Chase" or mode=="Investigate" or mode=="Search" or mode=="CheckLocker"
  if moving and delta<Config.TeleportDistance then
   distance+=delta
   if distance>=Config.StepDistance then distance%=Config.StepDistance;play(wanSources.Footstep) end
  else distance=0 end
 end
 lastPosition=position
end)
