local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local round=game.ReplicatedStorage:WaitForChild("AsramaRound")
local lockers=workspace:WaitForChild("GB_LockerPlaceholders")
local Config=require(script.Parent.LockerConfig)
local Eligibility=require(script.Parent.RoundEligibility)
local Interaction=require(script.Parent.ObjectiveInteraction)
local Vision=require(script.Parent.WanVision)
local Gate=require(script.Parent.GateService)
local Locker={}
local connected=false

local function valid(locker) return typeof(locker)=="Instance" and locker.Parent==lockers and locker:IsA("BasePart") and locker:FindFirstChild("Interact") end
local function present(locker)
 local occupied=locker:GetAttribute("Occupant")~=0
 locker.Interact.HidePrompt.Enabled=not occupied
 locker.LockerLabel.TextLabel.Text="LOCKER\n"..locker.Name:sub(8,9).."\n\n"..(occupied and "OCCUPIED" or "HIDE").."\n---"
end
local function appearance(character,hidden)
 for _,part in character:GetDescendants() do
  if part:IsA("BasePart") or part:IsA("Decal") or part:IsA("Texture") then
   if hidden then
    if part:GetAttribute("LockerTransparency")==nil then part:SetAttribute("LockerTransparency",part.Transparency) end
    part.Transparency=1
    if part:IsA("BasePart") then
     if part:GetAttribute("LockerCollision")==nil then part:SetAttribute("LockerCollision",part.CanCollide) end
     part.CanCollide=false
    end
   else
    local alpha=part:GetAttribute("LockerTransparency")
    if alpha~=nil then part.Transparency=alpha;part:SetAttribute("LockerTransparency",nil) end
    local collision=part:GetAttribute("LockerCollision")
    if collision~=nil then part.CanCollide=collision;part:SetAttribute("LockerCollision",nil) end
   end
  end
 end
end
local function clearWitness(locker)
 for _,key in {"WitnessedAt","WitnessedUserId","WitnessedEntry","WitnessRoundId"} do locker:SetAttribute(key,nil) end
end
function Locker.ClearWitness(locker) if valid(locker) then clearWitness(locker) end end
function Locker.ForPlayer(player)
 for _,locker in lockers:GetChildren() do if locker:GetAttribute("Occupant")==player.UserId then return locker end end
end
local function exitFrame(locker,character)
 local frame=locker:GetAttribute("ExitCFrame")
 local params=OverlapParams.new();params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character,locker,workspace.GB_Wan};params.RespectCanCollide=true
 for _,offset in {Vector3.zero,frame.RightVector*3,-frame.RightVector*3} do
  local candidate=frame+offset
  if #workspace:GetPartBoundsInBox(candidate+Vector3.new(0,.4,0),Vector3.new(2.8,5.3,2.8),params)==0 then return candidate end
 end
end
-- Forced release is for lifecycle cleanup; normal exit never places someone into solid cover.
function Locker.Release(player,forced)
 local locker=Locker.ForPlayer(player)
 if not locker then return false end
 local character=locker.HiddenCharacter.Value
 local record=Eligibility.record(player)
 local frame=character and exitFrame(locker,character)
 if not frame and not forced then if record then record:SetAttribute("LockerNotice","Exit blocked. Try again when the space clears.") end;return false end
 locker:SetAttribute("Occupant",0);locker.HiddenCharacter.Value=nil;present(locker)
 if record then record:SetAttribute("LockerId",nil);record:SetAttribute("LockerNotice",nil);record:SetAttribute("PreviousPosition",nil) end
 if character and character.Parent then
  appearance(character,false)
  local human=character:FindFirstChildOfClass("Humanoid")
  local display=character:GetAttribute("LockerDisplay")
  if human and display then human.DisplayDistanceType=Enum.HumanoidDisplayDistanceType[display] end
  character:SetAttribute("LockerDisplay",nil)
  character:PivotTo(frame or workspace.SpawnLocation.CFrame*CFrame.new(0,4,0))
  local root=character:FindFirstChild("HumanoidRootPart")
  if root then root.AssemblyLinearVelocity=Vector3.zero;root.AssemblyAngularVelocity=Vector3.zero;root.Anchored=not Eligibility.participating(player) end
  local light=character:FindFirstChild("TeamBeam",true)
  local enabled=character:GetAttribute("LockerLight")==true
  if light then light.Enabled=enabled end
  character:SetAttribute("FlashlightOn",enabled);character:SetAttribute("LockerLight",nil)
 end
 return true
end
function Locker.TryEnter(player,locker,roundId)
 if roundId~=round:GetAttribute("RoundId") or not valid(locker) or not Eligibility.active(player) then return false end
 local record=Eligibility.record(player)
 local time=workspace:GetServerTimeNow()
 if time<(record:GetAttribute("LockerEntryAt") or 0) then return false end
 record:SetAttribute("LockerEntryAt",time+Config.EntryCooldown)
 if locker:GetAttribute("Occupant")~=0 or not locker.Interact.HidePrompt.Enabled then return false end
 local character=player.Character
 if not character or not character:GetAttribute("MovementReady") or not Interaction.canUse(player,locker.Interact,Config.UseDistance) then return false end
 local facing=locker:GetAttribute("ExitCFrame").LookVector
 if (character.HumanoidRootPart.Position-locker.Interact.Position):Dot(facing)<-.5 then return false end
 local witnessed=Vision.canSee(player)
 -- No yield between the exclusive claim and hidden state.
 local serial=(locker:GetAttribute("EntrySerial") or 0)+1
 locker:SetAttribute("EntrySerial",serial);locker:SetAttribute("Occupant",player.UserId)
 locker.HiddenCharacter.Value=character
 if witnessed then
  locker:SetAttribute("WitnessedAt",time);locker:SetAttribute("WitnessedUserId",player.UserId)
  locker:SetAttribute("WitnessedEntry",serial);locker:SetAttribute("WitnessRoundId",roundId)
 end
 Gate.Release(player)
 record:SetAttribute("LockerId",locker.Name);record:SetAttribute("LockerNotice",nil);record:SetAttribute("PreviousPosition",nil)
 character:SetAttribute("LockerLight",character:GetAttribute("FlashlightOn")==true)
 character:SetAttribute("LockerDisplay",character.Humanoid.DisplayDistanceType.Name)
 character.Humanoid.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 appearance(character,true);character:PivotTo(locker:GetAttribute("HideCFrame"))
 character.HumanoidRootPart.Anchored=true;character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
 character:SetAttribute("FlashlightOn",false)
 local light=character:FindFirstChild("TeamBeam",true);if light then light.Enabled=false end
 present(locker)
 return true
end
function Locker.RequestExit(player,roundId)
 if roundId~=round:GetAttribute("RoundId") or not Eligibility.participating(player) then return false end
 if not Locker.ForPlayer(player) then return false end
 local record=Eligibility.record(player);local time=workspace:GetServerTimeNow()
 if time<(record:GetAttribute("LockerExitAt") or 0) then return false end
 record:SetAttribute("LockerExitAt",time+Config.ExitRetry)
 return Locker.Release(player,false)
end
function Locker.NextWitness()
 local chosen
 for _,locker in lockers:GetChildren() do
  if locker:GetAttribute("WitnessRoundId")==round:GetAttribute("RoundId") and locker:GetAttribute("WitnessedAt") then
   if not chosen or locker:GetAttribute("WitnessedAt")<chosen:GetAttribute("WitnessedAt") then chosen=locker end
  end
 end
 return chosen
end
function Locker.AtCheck(locker)
 if not valid(locker) or locker:GetAttribute("WitnessRoundId")~=round:GetAttribute("RoundId") then return false end
 local wan=workspace.GB_Wan
 local state=game.ServerStorage.AsramaWanState
 if wan:GetAttribute("State")~="CheckLocker" or state:GetAttribute("CheckedLocker")~=locker.Name then return false end
 local delta=locker:GetAttribute("ExitCFrame").Position-wan.PrimaryPart.Position
 if delta.Magnitude>Config.CheckDistance then return false end
 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude
 local excluded={wan,locker};for _,p in Players:GetPlayers() do if p.Character then table.insert(excluded,p.Character) end end
 params.FilterDescendantsInstances=excluded;params.RespectCanCollide=true
 return workspace:Raycast(wan.Head.Position,locker.Interact.Position-wan.Head.Position,params)==nil
end
function Locker.Catchable(player,locker)
 return Locker.AtCheck(locker) and Locker.ForPlayer(player)==locker and Eligibility.participating(player)
  and locker:GetAttribute("WitnessedUserId")==player.UserId and locker:GetAttribute("WitnessedEntry")==locker:GetAttribute("EntrySerial")
  and locker.HiddenCharacter.Value==player.Character
end
function Locker.Reset()
 for _,p in Players:GetPlayers() do Locker.Release(p,true) end
 for _,locker in lockers:GetChildren() do
  locker:SetAttribute("Occupant",0);locker.HiddenCharacter.Value=nil;clearWitness(locker);present(locker)
 end
end
function Locker.Init()
 if connected then return end;connected=true;Locker.Reset()
 for _,locker in lockers:GetChildren() do locker.Interact.HidePrompt.Triggered:Connect(function(p) Locker.TryEnter(p,locker,round:GetAttribute("RoundId")) end) end
 game.ReplicatedStorage.AsramaLockers.Exit.OnServerEvent:Connect(Locker.RequestExit)
 local function watch(p) p.CharacterRemoving:Connect(function() Locker.Release(p,true) end) end
 Players.PlayerAdded:Connect(watch);for _,p in Players:GetPlayers() do watch(p) end
 local elapsed=0
 RunService.Heartbeat:Connect(function(dt)
  elapsed+=dt;if elapsed<.1 then return end;elapsed=0
  for _,locker in lockers:GetChildren() do
   local id=locker:GetAttribute("Occupant")
   if id~=0 then
    local p=Players:GetPlayerByUserId(id)
    local body=locker.HiddenCharacter.Value
    if not p then locker:SetAttribute("Occupant",0);locker.HiddenCharacter.Value=nil;present(locker)
    elseif not Eligibility.participating(p) or p.Character~=body or not body or not body.Parent or body.Humanoid.Health<=0 then Locker.Release(p,true)
    else appearance(body,true);body.HumanoidRootPart.Anchored=true end
   end
  end
 end)
end
return Locker
