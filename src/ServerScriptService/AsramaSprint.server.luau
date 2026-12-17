local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local movement=ReplicatedStorage:WaitForChild("AsramaMovement")
local Config=require(movement.Config)
local StaminaState=require(movement.StaminaState)
local Headroom=require(movement.Headroom)
local remote=movement.SprintRequest
local crouchRemote=movement.CrouchRequest
local Eligibility=require(script.Parent.Services.RoundEligibility)
local states={}

local function characterAdded(player,character)
 character:SetAttribute("MovementReady",false)
 -- Package loading must not block PlayerAdded/respawn/input listener registration.
 local ok,AvatarAbilities=pcall(function() return require("@rbx/AvatarAbilities") end)
 if not ok then warn("Asrama movement library failed: "..tostring(AvatarAbilities));return end
 if player.Character~=character then return end
 local controller=character:FindFirstChildOfClass("ControllerManager")
 while not controller and character.Parent and player.Character==character do
  task.wait()
  controller=character:FindFirstChildOfClass("ControllerManager")
 end
 if player.Character~=character then return end
 if not controller then warn("Asrama sprint requires Character Controller Library in Avatar Settings > Movement"); return end
 local humanoid=character:FindFirstChildOfClass("Humanoid")
 if not humanoid then return end
 local manager=AvatarAbilities.waitForAbilityManager(character)
 while not manager and character.Parent and player.Character==character do
  task.wait()
  manager=AvatarAbilities.waitForAbilityManager(character)
 end
 if player.Character~=character then return end
 if not manager then warn("Asrama movement ability manager did not initialize");return end
 local crouch=AvatarAbilities.getAbilityConfigurationForCharacter(character,"Crouching")
 while not crouch and character.Parent and player.Character==character do
  task.wait()
  crouch=AvatarAbilities.getAbilityConfigurationForCharacter(character,"Crouching")
 end
 if not crouch then warn("Asrama crouch requires the AvatarAbilities beta");return end
 crouch:SetAttribute("SpeedMultiplier",Config.CrouchSpeed/Config.WalkSpeed)
 crouch:SetAttribute("HeightOffsetPercentR15",Config.CrouchHeightOffsetPercent)
 -- Keep only the controls this prototype implements; removal also clears default hints.
 for _, name in {"Sprinting","Jumping","Grab","Hold","TriggerHeld","Throw","OrientHeld","PositionHeld"} do
  if manager:HasAbility(name) then manager:RemoveAbility(name) end
 end
 character:SetAttribute("StandingHeight",Headroom.measure(character))
 states[player]={character=character,controller=controller,humanoid=humanoid,state=StaminaState.new(),requested=false,lastRequest=0,publishTimer=0,crouched=false,crouchRequested=false,lastCrouchRequest=0}
 controller.BaseMoveSpeed=Config.WalkSpeed
 character:SetAttribute("Stamina",Config.MaxStamina)
 character:SetAttribute("Sprinting",false)
 character:SetAttribute("SprintExhausted",false)
 character:SetAttribute("MoveSpeed",Config.WalkSpeed)
 character:SetAttribute("Crouching",false)
 character:SetAttribute("MovementReady",true)
end

local function playerAdded(player)
 player.CharacterAdded:Connect(function(character) task.spawn(characterAdded,player,character) end)
 player.CharacterRemoving:Connect(function(character)
  if states[player] and states[player].character==character then states[player]=nil end
 end)
 if player.Character then task.spawn(characterAdded,player,player.Character) end
end
Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(function(player) states[player]=nil end)
for _, player in Players:GetPlayers() do playerAdded(player) end

remote.OnServerEvent:Connect(function(player,wanted)
 if typeof(wanted)~="boolean" then return end
 local record=states[player]
 if not record or record.character~=player.Character then return end
 -- Always accept stop requests, even during the start-request rate limit.
 if wanted and not Eligibility.active(player) then return end
 if wanted then
  local now=os.clock()
  if now-record.lastRequest<0.08 or record.humanoid.Health<=0 then return end
  record.lastRequest=now
 end
 record.requested=wanted
end)

crouchRemote.OnServerEvent:Connect(function(player,wanted)
 if typeof(wanted)~="boolean" then return end
 local record=states[player]
 if not record or record.character~=player.Character or record.humanoid.Health<=0 then return end
 if wanted and not Eligibility.active(player) then return end
 local now=os.clock()
 if wanted and now-record.lastCrouchRequest<0.08 then return end
 record.lastCrouchRequest=now
 record.crouchRequested=wanted
 record.crouched=wanted or (record.crouched and not Headroom.canStand(record.character))
 if wanted then record.requested=false end
end)

RunService.Heartbeat:Connect(function(dt)
 for player, record in states do
  local character=record.character
  local root=character:FindFirstChild("HumanoidRootPart")
  if not root or not character.Parent then continue end
  local alive=record.humanoid.Health>0 and Eligibility.active(player)
  if not alive then record.requested=false; record.crouchRequested=false;record.crouched=false end
  if record.crouched and not record.crouchRequested and Headroom.canStand(character) then record.crouched=false end
  local velocity=root.AssemblyLinearVelocity
  local moving=Vector3.new(velocity.X,0,velocity.Z).Magnitude>0.5
  StaminaState.step(record.state,dt,record.requested and alive and not record.crouched,moving)
  local state=record.state
  local speed=state.Sprinting and Config.SprintSpeed or Config.WalkSpeed
  if record.controller.BaseMoveSpeed~=speed then record.controller.BaseMoveSpeed=speed end
  character:SetAttribute("MoveSpeed",speed)
  character:SetAttribute("Sprinting",state.Sprinting)
  character:SetAttribute("SprintExhausted",state.Exhausted)
  character:SetAttribute("Crouching",record.crouched)
  record.publishTimer+=dt
  if record.publishTimer>=0.1 then
   record.publishTimer=0
   character:SetAttribute("Stamina",state.Stamina)
  end
 end
end)

