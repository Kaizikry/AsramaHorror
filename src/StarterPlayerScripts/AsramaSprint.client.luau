local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local UserInputService=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local movement=ReplicatedStorage:WaitForChild("AsramaMovement")
local Config=require(movement.Config)
local remote=movement:WaitForChild("SprintRequest")
local connections={}
local requested=false
local character
local controller

local gui=Instance.new("ScreenGui")
gui.Name="AsramaStamina"
gui.ResetOnSpawn=false
gui.DisplayOrder=5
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

local function setRequested(value)
 if value and (GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() or not character or character:GetAttribute("SprintExhausted")) then return end
 if requested==value then return end
 requested=value
 button.Text=requested and "SPRINT ON" or "SPRINT"
 remote:FireServer(value)
end

local function update()
 if not character then return end
 local stamina=character:GetAttribute("Stamina") or Config.MaxStamina
 local exhausted=character:GetAttribute("SprintExhausted")==true
 fill.Size=UDim2.fromScale(math.clamp(stamina/Config.MaxStamina,0,1),1)
 fill.BackgroundColor3=exhausted and Color3.fromRGB(190,135,70) or Color3.fromRGB(86,166,124)
 amount.Text=exhausted and ("RECOVERING  "..math.floor(stamina).."%") or ("STAMINA  "..math.floor(stamina).."%")
 if exhausted then setRequested(false) end
 -- The client mirrors the server's chosen speed into its local CCL controller.
 if controller then controller.BaseMoveSpeed=character:GetAttribute("MoveSpeed") or Config.WalkSpeed end
end

local function bindCharacter(newCharacter)
 setRequested(false)
 for _, connection in connections do connection:Disconnect() end
 table.clear(connections)
 character=newCharacter
 controller=nil
 for _, attribute in {"Stamina","SprintExhausted","MoveSpeed"} do
  table.insert(connections,newCharacter:GetAttributeChangedSignal(attribute):Connect(update))
 end
 update()
 local newController=newCharacter:WaitForChild("ControllerManager",10)
 if player.Character~=newCharacter then return end
 controller=newController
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
 setRequested(false)
 local preferred=UserInputService.PreferredInput
 button.Visible=preferred==Enum.PreferredInput.Touch
 if preferred==Enum.PreferredInput.Touch then hint.Text="Tap Sprint to toggle"
 elseif preferred==Enum.PreferredInput.Gamepad then hint.Text="Hold L1 to sprint"
 else hint.Text="Hold Shift to sprint" end
end
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(preferredInputChanged)
preferredInputChanged()
player.CharacterAdded:Connect(bindCharacter)
if player.Character then task.spawn(bindCharacter,player.Character) end
