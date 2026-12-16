local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local movement=ReplicatedStorage:WaitForChild("AsramaMovement")
local Config=require(movement.Config)
local StaminaState=require(movement.StaminaState)
local remote=movement.SprintRequest
local states={}

local function characterAdded(player,character)
 local deadline=os.clock()+10
 local controller=character:FindFirstChildOfClass("ControllerManager")
 while not controller and character.Parent and os.clock()<deadline do
  task.wait()
  controller=character:FindFirstChildOfClass("ControllerManager")
 end
 if player.Character~=character then return end
 if not controller then warn("Asrama sprint requires Character Controller Library in Avatar Settings > Movement"); return end
 local humanoid=character:FindFirstChildOfClass("Humanoid")
 if not humanoid then return end
 states[player]={character=character,controller=controller,humanoid=humanoid,state=StaminaState.new(),requested=false,lastRequest=0,publishTimer=0}
 controller.BaseMoveSpeed=Config.WalkSpeed
 character:SetAttribute("Stamina",Config.MaxStamina)
 character:SetAttribute("Sprinting",false)
 character:SetAttribute("SprintExhausted",false)
 character:SetAttribute("MoveSpeed",Config.WalkSpeed)
end

local function playerAdded(player)
 player.CharacterAdded:Connect(function(character) characterAdded(player,character) end)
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
 if wanted then
  local now=os.clock()
  if now-record.lastRequest<0.08 or record.humanoid.Health<=0 then return end
  record.lastRequest=now
 end
 record.requested=wanted
end)

RunService.Heartbeat:Connect(function(dt)
 for _, record in states do
  local character=record.character
  local root=character:FindFirstChild("HumanoidRootPart")
  if not root or not character.Parent then continue end
  local alive=record.humanoid.Health>0
  if not alive then record.requested=false end
  local velocity=root.AssemblyLinearVelocity
  local moving=Vector3.new(velocity.X,0,velocity.Z).Magnitude>0.5
  StaminaState.step(record.state,dt,record.requested and alive,moving)
  local state=record.state
  local speed=state.Sprinting and Config.SprintSpeed or Config.WalkSpeed
  if record.controller.BaseMoveSpeed~=speed then record.controller.BaseMoveSpeed=speed end
  character:SetAttribute("MoveSpeed",speed)
  character:SetAttribute("Sprinting",state.Sprinting)
  character:SetAttribute("SprintExhausted",state.Exhausted)
  record.publishTimer+=dt
  if record.publishTimer>=0.1 then
   record.publishTimer=0
   character:SetAttribute("Stamina",state.Stamina)
  end
 end
end)
