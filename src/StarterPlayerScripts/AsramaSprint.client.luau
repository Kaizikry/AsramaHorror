local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local UserInputService=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local RunService=game:GetService("RunService")
local AvatarAbilities
local player=Players.LocalPlayer
local movement=ReplicatedStorage:WaitForChild("AsramaMovement")
local Config=require(movement.Config)
local Headroom=require(movement.Headroom)
local remote=movement:WaitForChild("SprintRequest")
local crouchRemote=movement:WaitForChild("CrouchRequest")
local connections={}
local requested=false
local character
local controller
local crouchState
local standBinding
local crouchTouchBinding
local humanoid
local cameraOffset=Vector3.zero
local movementReady=false
local loadingMessage="Movement loading..."

local gui=Instance.new("ScreenGui")
gui.Name="AsramaStamina"
gui.ResetOnSpawn=false
gui.DisplayOrder=5
gui:SetAttribute("MovementStatus","WaitingForCharacter")
gui.Parent=player:WaitForChild("PlayerGui")
local bar=Instance.new("Frame")
bar.Name="Bar"
bar.AnchorPoint=Vector2.new(0.5,1)
bar.Position=UDim2.new(0.5,0,1,-82)
bar.Size=UDim2.new(0.35,0,0,22)
bar.BackgroundColor3=Color3.fromRGB(35,40,45)
bar.BorderSizePixel=0
bar.Parent=gui
local sizeLimit=Instance.new("UISizeConstraint")
sizeLimit.MinSize=Vector2.new(170,22)
sizeLimit.MaxSize=Vector2.new(260,22)
sizeLimit.Parent=bar
local fill=Instance.new("Frame")
fill.Name="Fill"
fill.Size=UDim2.fromScale(1,1)
fill.BackgroundColor3=Color3.fromRGB(86,166,124)
fill.BorderSizePixel=0
fill.Parent=bar
local amount=Instance.new("TextLabel")
amount.Name="Amount"
amount.Size=UDim2.fromScale(1,1)
amount.BackgroundTransparency=1
amount.TextColor3=Color3.new(1,1,1)
amount.Font=Enum.Font.SourceSansBold
amount.TextSize=17
amount.ZIndex=2
amount.Text="MOVEMENT LOADING"
amount.Parent=bar
local hint=Instance.new("TextLabel")
hint.Name="Hint"
hint.Position=UDim2.fromOffset(0,-24)
hint.Size=UDim2.new(1,0,0,22)
hint.BackgroundTransparency=1
hint.TextColor3=Color3.new(1,1,1)
hint.TextStrokeTransparency=0.4
hint.TextSize=16
hint.Font=Enum.Font.SourceSans
hint.Parent=bar
local button=Instance.new("TextButton")
button.Name="SprintButton"
button.AnchorPoint=Vector2.new(1,1)
button.Position=UDim2.new(1,-24,1,-150)
button.Size=UDim2.fromOffset(100,64)
button.BackgroundColor3=Color3.fromRGB(45,65,60)
button.TextColor3=Color3.new(1,1,1)
button.Font=Enum.Font.SourceSansBold
button.TextSize=20
button.Text="SPRINT"
button.Parent=gui
local crouchButton=button:Clone()
crouchButton.Name="CrouchButton"
crouchButton.Position=UDim2.new(1,-24,1,-74)
crouchButton.Text="CROUCH"
crouchButton.Parent=gui
local function setControlHint()
 if not movementReady then hint.Text=loadingMessage;return end
 local preferred=UserInputService.PreferredInput
 if preferred==Enum.PreferredInput.Touch then hint.Text="Tap Sprint / Crouch"
 elseif preferred==Enum.PreferredInput.Gamepad then hint.Text="L1: sprint / B: crouch"
 else hint.Text="Shift: sprint / Ctrl: crouch" end
end

local context=Instance.new("InputContext")
context.Name="AsramaSprintInput"
context.Priority=1000
context.Sink=true
context.Enabled=true
context.Parent=ReplicatedStorage
local hold=Instance.new("InputAction")
hold.Name="SprintHold"
hold.Type=Enum.InputActionType.Bool
hold.Parent=context
for _, key in {Enum.KeyCode.LeftShift,Enum.KeyCode.ButtonL1} do
 local binding=Instance.new("InputBinding")
 binding.Name=key.Name
 binding.KeyCode=key
 binding.Parent=hold
end
local toggle=Instance.new("InputAction")
toggle.Name="SprintToggle"
toggle.Type=Enum.InputActionType.Bool
toggle.Parent=context
local touchBinding=Instance.new("InputBinding")
touchBinding.Name="TouchButton"
touchBinding.UIButton=button
touchBinding.Parent=toggle

local setRequested
setRequested=function(value)
 if value and not movementReady then return end
 if value and (GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() or not character or character:GetAttribute("SprintExhausted")) then return end
 if value and crouchState and crouchState:GetAttribute("Active") and not Headroom.canStand(character) then
  hint.Text="Low ceiling - stay crouched"
  return
 end
 if requested==value then return end
 requested=value
 button.Text=requested and "SPRINT ON" or "SPRINT"
 if value and crouchState and crouchState:GetAttribute("Active") then
  local currentCharacter=character
  task.spawn(function()
   -- Pulse the public Input Action slot used by the CCL crouch toggle.
   if not standBinding or not Headroom.canStand(character) then setRequested(false);return end
   if crouchState:GetAttribute("CrouchingToggleIntent") then
    standBinding:Fire(true)
    task.wait(0.08)
    standBinding:Fire(false)
   end
   local deadline=os.clock()+1
   while requested and character==currentCharacter and crouchState:GetAttribute("Active") and os.clock()<deadline do task.wait() end
   if requested and character==currentCharacter and not crouchState:GetAttribute("Active") then remote:FireServer(true)
   else setRequested(false) end
  end)
  return
 end
 remote:FireServer(value)
end

local function update()
 if not character then return end
 if not movementReady then amount.Text="MOVEMENT LOADING";return end
 local stamina=character:GetAttribute("Stamina") or Config.MaxStamina
 local exhausted=character:GetAttribute("SprintExhausted")==true
 fill.Size=UDim2.fromScale(math.clamp(stamina/Config.MaxStamina,0,1),1)
 fill.BackgroundColor3=exhausted and Color3.fromRGB(190,135,70) or Color3.fromRGB(86,166,124)
 amount.Text=exhausted and ("RECOVERING  "..math.floor(stamina).."%") or ("STAMINA  "..math.floor(stamina).."%")
 if crouchState and crouchState:GetAttribute("Active") then amount.Text="CROUCHED  |  "..math.floor(stamina).."%" end
 crouchButton.Text=crouchState and crouchState:GetAttribute("Active") and "STAND" or "CROUCH"
 if hint.Text=="Low ceiling - stay crouched" and not (crouchState and crouchState:GetAttribute("Active")) then setControlHint() end
 if exhausted then setRequested(false) end
 -- The client mirrors the server's chosen speed into its local CCL controller.
 if controller then controller.BaseMoveSpeed=character:GetAttribute("MoveSpeed") or Config.WalkSpeed end
end

local function bindCharacter(newCharacter)
 setRequested(false)
 for _, connection in connections do connection:Disconnect() end
 table.clear(connections)
 character=newCharacter
 movementReady=false
 loadingMessage="Movement loading..."
 setControlHint()
 gui:SetAttribute("MovementStatus","WaitingForController")
 controller=nil
 crouchState=nil
 if standBinding then standBinding:Destroy();standBinding=nil end
 if crouchTouchBinding then crouchTouchBinding:Destroy();crouchTouchBinding=nil end
 humanoid=newCharacter:WaitForChild("Humanoid",10)
 cameraOffset=humanoid and humanoid.CameraOffset or Vector3.zero
 for _, attribute in {"Stamina","SprintExhausted","MoveSpeed"} do
  table.insert(connections,newCharacter:GetAttributeChangedSignal(attribute):Connect(update))
 end
 update()
 task.delay(12,function()
  if character==newCharacter and not movementReady then
   loadingMessage="Movement unavailable - restart Play"
   setControlHint()
   gui:SetAttribute("MovementStatus","ControllerStartupStalled")
   warn("Asrama movement: Roblox CCL startup has not completed; HUD remains available. Restart Play if it stays unavailable.")
  end
 end)
 -- The engine package can stall loading. Never put it ahead of HUD/input setup.
 local ok,library=pcall(function() return require("@rbx/AvatarAbilities") end)
 if not ok then
  if character==newCharacter then loadingMessage="Movement unavailable - restart Play";setControlHint();gui:SetAttribute("MovementStatus","LibraryError") end
  warn("Asrama movement: "..tostring(library));return
 end
 AvatarAbilities=library
 if player.Character~=newCharacter then return end
 local newController=newCharacter:WaitForChild("ControllerManager")
 if player.Character~=newCharacter then return end
 controller=newController
 local crouch=AvatarAbilities.getAbilityConfigurationForCharacter(newCharacter,"Crouching")
 while not crouch and newCharacter.Parent and player.Character==newCharacter do
  task.wait()
  crouch=AvatarAbilities.getAbilityConfigurationForCharacter(newCharacter,"Crouching")
 end
 if player.Character~=newCharacter or not crouch then return end
 crouchState=crouch:WaitForChild("SyncedState")
 if not crouchState then return end
 local action
 -- shortcut: CCL calls public input slot 3 AbilityAction3; revisit if Roblox renames its slots.
 for _, item in game:GetDescendants() do
  if item:IsA("InputAction") and item.Name=="AbilityAction3" then
   if action then warn("Multiple CCL crouch slots; sprint-to-stand unavailable");action=nil;break end
   action=item
  end
 end
 if action then
  standBinding=Instance.new("InputBinding")
  standBinding.Name="AsramaSprintToStand"
  standBinding.Type=Enum.InputBindingType.Scriptable
  standBinding.Parent=action
  crouchTouchBinding=Instance.new("InputBinding")
  crouchTouchBinding.Name="AsramaCrouchTouch"
  crouchTouchBinding.UIButton=crouchButton
  crouchTouchBinding.Parent=action
 end
 local function stanceChanged()
  local active=crouchState:GetAttribute("Active")==true
  if active then setRequested(false) end
  crouchRemote:FireServer(active)
  update()
 end
 table.insert(connections,crouchState:GetAttributeChangedSignal("Active"):Connect(stanceChanged))
 while newCharacter:GetAttribute("MovementReady")~=true and player.Character==newCharacter and newCharacter.Parent do task.wait() end
 if player.Character~=newCharacter then return end
 movementReady=true
 gui:SetAttribute("MovementStatus","Ready")
 setControlHint()
 stanceChanged()
 update()
end

hold.Pressed:Connect(function() setRequested(true) end)
hold.Released:Connect(function() setRequested(false) end)
toggle.Pressed:Connect(function() setRequested(not requested) end)
UserInputService.WindowFocusReleased:Connect(function() setRequested(false) end)
GuiService.MenuOpened:Connect(function() setRequested(false); context.Enabled=false end)
GuiService.MenuClosed:Connect(function() context.Enabled=UserInputService:GetFocusedTextBox()==nil end)
UserInputService.TextBoxFocused:Connect(function() setRequested(false); context.Enabled=false end)
UserInputService.TextBoxFocusReleased:Connect(function() context.Enabled=not GuiService.MenuIsOpen end)

local function preferredInputChanged()
 local preferred=UserInputService.PreferredInput
 button.Visible=preferred==Enum.PreferredInput.Touch
 crouchButton.Visible=preferred==Enum.PreferredInput.Touch
 setControlHint()
end
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(preferredInputChanged)
preferredInputChanged()
RunService.RenderStepped:Connect(function(dt)
 if not humanoid or not humanoid.Parent then return end
 local active=crouchState and crouchState:GetAttribute("Active") and humanoid.Health>0
 local target=cameraOffset+Vector3.new(0,active and Config.CrouchCameraOffset or 0,0)
 humanoid.CameraOffset=humanoid.CameraOffset:Lerp(target,1-math.exp(-dt/Config.StanceCameraTransition))
end)
player.CharacterAdded:Connect(function(newCharacter) task.spawn(bindCharacter,newCharacter) end)
if player.Character then task.spawn(bindCharacter,player.Character) end
task.delay(12,function()
 if not character then
  loadingMessage="Character unavailable - restart Play"
  setControlHint();gui:SetAttribute("MovementStatus","CharacterStartupStalled")
  warn("Asrama movement: Roblox has not spawned the character; restart Play if it stays unavailable.")
 end
end)

