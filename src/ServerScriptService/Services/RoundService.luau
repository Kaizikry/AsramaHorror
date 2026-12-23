local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local truth=game:GetService("ServerStorage"):WaitForChild("AsramaRoundState")
local objectives=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local Gate=require(script.Parent.GateService)
local Eligibility=require(script.Parent.RoundEligibility)
local CaptureConfig=require(script.Parent.CaptureConfig)
local Locker=require(script.Parent.LockerService)
local Round={}
local connected=false
local spectatorGroup="AsramaSpectators"

local function pending(record)
 local status=record:GetAttribute("Status")
 return status=="Active" or status=="Recovering"
end
local function hideSpectatorPart(part)
 if part:IsA("BasePart") then
  part.Transparency=1;part.CanCollide=false;part.CanTouch=false;part.CanQuery=false
  part.CollisionGroup=spectatorGroup
 elseif part:IsA("Decal") or part:IsA("Texture") then part.Transparency=1
 elseif part:IsA("Humanoid") then
  part.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 end
end
local function hideSpectatorBody(character)
 if not character then return end
 -- Terminal characters stay for lifecycle/camera references until the next fresh spawn.
 character:SetAttribute("AsramaSpectatorBody",true)
 for _,group in workspace:GetRegisteredCollisionGroups() do workspace:CollisionGroupSetCollidable(spectatorGroup,group.name,false) end
 for _,part in character:GetDescendants() do hideSpectatorPart(part) end
end
local function finishIfEmpty()
 if round:GetAttribute("Phase")~="Playing" then return end
 local escaped,total=0,0
 for _,record in round.Members:GetChildren() do
  if pending(record) then return end
  total+=1
  if record:GetAttribute("Status")=="Escaped" then escaped+=1 end
 end
 round:SetAttribute("EscapedCount",escaped)
 round:SetAttribute("TeamSuccess",escaped>0)
 round:SetAttribute("Elapsed",math.max(0,workspace:GetServerTimeNow()-(truth:GetAttribute("StartedAt") or workspace:GetServerTimeNow())))
 round:SetAttribute("Phase",total>0 and "Results" or "Waiting")
 Gate.Release()
end

-- Server integration seam for future capture/recovery; never exposed as a remote.
function Round.Transition(player,status,roundId)
 local record=Eligibility.record(player)
 if roundId~=round:GetAttribute("RoundId") or round:GetAttribute("Phase")~="Playing" or not record or not pending(record) then return false end
 if status~="Recovering" and status~="Active" and status~="Eliminated" and status~="Escaped" then return false end
 Gate.Release(player)
 Locker.Release(player,true)
 record:SetAttribute("Status",status)
 if status=="Escaped" or status=="Eliminated" then
  record:SetAttribute("RecoveryReason",nil);record:SetAttribute("RecoveryUntil",0)
  hideSpectatorBody(player.Character)
 end
 record:SetAttribute("PreviousPosition",nil)
 local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 if root then root.Anchored=status~="Active" end
 finishIfEmpty()
 return true
end

function Round.CheckCrossing(player)
 if not Eligibility.active(player) then return false end
 local record=Eligibility.record(player)
 local character=player.Character
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local human=character and character:FindFirstChildOfClass("Humanoid")
 if not root or not human or human.Health<=0 then return false end
 local position=root.Position
 local previous=record:GetAttribute("PreviousPosition")
 record:SetAttribute("PreviousPosition",position)
 if not objectives:GetAttribute("GateUnlocked") or typeof(previous)~="Vector3" then return false end
 -- Sampled segment must cross outward through the gate aperture and finish on the landing.
 if previous.Z>94.25 or position.Z<=94.25 or position.Z>108 or previous.Z<85 then return false end
 local alpha=(94.25-previous.Z)/(position.Z-previous.Z)
 local crossing=previous:Lerp(position,alpha)
 if crossing.X<70 or crossing.X>82 or crossing.Y<1 or crossing.Y>12 then return false end
 if position.X<70 or position.X>82 or position.Y<1 or position.Y>12 then return false end
 return Round.Transition(player,"Escaped",round:GetAttribute("RoundId"))
end

local function recordFor(player,status)
 local record=Instance.new("Folder")
 record.Name=tostring(player.UserId)
 record:SetAttribute("PlayerName",player.DisplayName)
 record:SetAttribute("RoundId",round:GetAttribute("RoundId"))
 record:SetAttribute("Status",status)
 record:SetAttribute("Catches",0)
 record:SetAttribute("ProtectedUntil",0)
 record:SetAttribute("RecoveryUntil",0)
 record:SetAttribute("RecoveryGeneration",0)
 record.Parent=round.Members
 return record
end

local function prepareCharacter(player,character)
 character:GetAttributeChangedSignal("MovementReady"):Connect(function()
  if character:GetAttribute("AsramaSpectatorBody") then hideSpectatorBody(character) end
 end)
 character.DescendantAdded:Connect(function(part)
  if character:GetAttribute("AsramaSpectatorBody") then hideSpectatorPart(part) end
 end)
 local id=round:GetAttribute("RoundId")
 local record=Eligibility.record(player)
 local root=character:WaitForChild("HumanoidRootPart",20)
 local human=character:WaitForChild("Humanoid",20)
 if not root or not human or player.Character~=character or player.Parent~=Players or id~=round:GetAttribute("RoundId") then return end
 if not record or not pending(record) then root.Anchored=true;hideSpectatorBody(character);return end
 if record:GetAttribute("RecoveryReason")=="Capture" then
  root.Anchored=true
  while workspace:GetServerTimeNow()<(record:GetAttribute("RecoveryUntil") or 0) do
   task.wait(.1)
   if player.Character~=character or player.Parent~=Players or id~=round:GetAttribute("RoundId") or Eligibility.record(player)~=record or not pending(record) then return end
  end
  character:PivotTo(workspace.SpawnLocation.CFrame*CFrame.new((player.UserId%3-1)*2,4,0))
  local loadingSince=workspace:GetServerTimeNow()
  while character:GetAttribute("MovementReady")~=true do
   task.wait(.1)
   if player.Character~=character or player.Parent~=Players or id~=round:GetAttribute("RoundId") or Eligibility.record(player)~=record or not pending(record) then return end
   if workspace:GetServerTimeNow()-loadingSince>12 then record:SetAttribute("RecoveryError","Movement is still loading. Reset Character or restart Play if it stays unavailable.") end
  end
  record:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+CaptureConfig.ProtectionSeconds)
  record:SetAttribute("RecoveryReason",nil);record:SetAttribute("RecoveryUntil",0);record:SetAttribute("RecoveryError",nil)
 end
 character:PivotTo(workspace.SpawnLocation.CFrame*CFrame.new((player.UserId%3-1)*2,4,0))
 root.AssemblyLinearVelocity=Vector3.zero
 root.AssemblyAngularVelocity=Vector3.zero
 root.Anchored=false
 record:SetAttribute("PreviousPosition",nil)
 record:SetAttribute("Status","Active")
 human.Died:Once(function()
  if player.Character==character then Round.Transition(player,"Recovering",id) end
 end)
end

function Round.Start(expectedId)
 local phase=round:GetAttribute("Phase")
 if expectedId~=round:GetAttribute("RoundId") or (phase~="Results" and phase~="Waiting") then return false end
 round:SetAttribute("Phase","Resetting")
 round:SetAttribute("RoundId",expectedId+1)
 Gate.Release()
 Locker.Reset()
 round.Members:ClearAllChildren()
 Gate.ResetAttempt()
 round:SetAttribute("EscapedCount",0)
 round:SetAttribute("TeamSuccess",false)
 round:SetAttribute("Elapsed",0)
 truth:SetAttribute("StartedAt",workspace:GetServerTimeNow())
 for _,player in Players:GetPlayers() do
  if player.Presence==Enum.PlayerPresence.Connected then recordFor(player,"Recovering") end
 end
 round:SetAttribute("Phase","Playing")
 for _,player in Players:GetPlayers() do
  if Eligibility.record(player) then
   local id=round:GetAttribute("RoundId")
   task.spawn(function()
    if player.Parent~=Players or round:GetAttribute("RoundId")~=id then return end
    local ok,err=pcall(function() player:LoadCharacterAsync() end)
    if not ok then
     warn("Asrama round spawn failed: "..tostring(err))
     Round.Transition(player,"Eliminated",id)
    end
   end)
  end
 end
 finishIfEmpty()
 return true
end

function Round.RequestRestart(player,id)
 if player.Parent~=Players or player.Presence~=Enum.PlayerPresence.Connected or typeof(id)~="number" then return false end
 if round:GetAttribute("Phase")~="Results" then return false end
 return Round.Start(id)
end

function Round.Init()
 if connected then return end
 connected=true
 -- Humanoid can restore torso CanCollide; this keeps spectator bodies nonblocking.
 if not workspace:IsCollisionGroupRegistered(spectatorGroup) then workspace:RegisterCollisionGroup(spectatorGroup) end
 for _,group in workspace:GetRegisteredCollisionGroups() do workspace:CollisionGroupSetCollidable(spectatorGroup,group.name,false) end
 Locker.Init()
 round:SetAttribute("MaxCatches",CaptureConfig.MaxCatches)
 -- Only this startup owns initialization and full-attempt resets.
 require(script.Parent.GateKeyService).Init()
 require(script.Parent.PrepCodeService).Init()
 Gate.Init()
 round:SetAttribute("RoundId",0)
 round:SetAttribute("Phase","Waiting")
 round.Members:ClearAllChildren()
 local function watch(player)
  player.CharacterAdded:Connect(function(character) task.spawn(prepareCharacter,player,character) end)
  local function ready()
   if player.Presence~=Enum.PlayerPresence.Connected then return end
   if round:GetAttribute("Phase")=="Waiting" then Round.Start(round:GetAttribute("RoundId"))
   elseif not Eligibility.record(player) and player.Character then
    local root=player.Character:FindFirstChild("HumanoidRootPart")
    if root then root.Anchored=true end
   end
  end
  player:GetPropertyChangedSignal("Presence"):Connect(ready)
  ready()
 end
 Players.PlayerAdded:Connect(watch)
 Players.PlayerRemoving:Connect(function(player)
  Gate.Release(player)
  Locker.Release(player,true)
  local record=Eligibility.record(player)
  if record and pending(record) then record:SetAttribute("Status","Disconnected") end
  finishIfEmpty()
  task.defer(function()
   if #Players:GetPlayers()==0 then round:SetAttribute("Phase","Waiting") end
  end)
 end)
 round.Restart.OnServerEvent:Connect(Round.RequestRestart)
 for _,player in Players:GetPlayers() do watch(player) end
 local sample=0
 RunService.Heartbeat:Connect(function(dt)
  sample+=dt
  if sample<.05 then return end
  sample=0
  for _,player in Players:GetPlayers() do
   if Eligibility.active(player) then Round.CheckCrossing(player) end
   if not Eligibility.active(player) then
    Gate.Release(player)
    local character=player.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    if root then root.Anchored=true end
    if character then
     character:SetAttribute("FlashlightOn",false)
     local light=character:FindFirstChild("TeamBeam",true)
     if light then light.Enabled=false end
    end
   end
  end
 end)
end
return Round
