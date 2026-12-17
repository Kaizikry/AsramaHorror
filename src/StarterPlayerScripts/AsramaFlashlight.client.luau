local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UserInputService=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local storage=ReplicatedStorage:WaitForChild("AsramaFlashlight")
local Config=require(storage.Config)
local remote=storage:WaitForChild("SetState")
local character,humanoid
local ready=false
local enabled=Config.StartsOn
local elapsed=0
local connections={}

local source=Instance.new("Part")
source.Name="AsramaLocalFlashlight"
source.Size=Vector3.new(0.2,0.2,0.2)
source.Transparency=1
source.Anchored=true
source.CanCollide=false
source.CanTouch=false
source.CanQuery=false
source.CastShadow=false
source.Parent=workspace
local light=Instance.new("SpotLight")
light.Name="PlayerBeam"
light.Face=Enum.NormalId.Front
light.Brightness=Config.Brightness
light.Range=Config.Range
light.Angle=Config.Angle
light.Color=Config.Color
light.Shadows=Config.Shadows
light.Enabled=false
light.Parent=source

local gui=Instance.new("ScreenGui")
gui.Name="AsramaFlashlight"
gui.ResetOnSpawn=false
gui.DisplayOrder=5
gui.Parent=player:WaitForChild("PlayerGui")
local button=Instance.new("TextButton")
button.Name="FlashlightButton"
button.AnchorPoint=Vector2.new(1,1)
button.Position=UDim2.new(1,-136,1,-150)
button.Size=UDim2.fromOffset(100,64)
button.BackgroundColor3=Color3.fromRGB(45,60,75)
button.TextColor3=Color3.new(1,1,1)
button.Font=Enum.Font.SourceSansBold
button.TextSize=18
button.Parent=gui
local hint=Instance.new("TextLabel")
hint.Name="Hint"
hint.AnchorPoint=Vector2.new(1,0)
hint.Position=UDim2.new(1,-24,0,16)
hint.Size=UDim2.fromOffset(220,26)
hint.BackgroundTransparency=1
hint.TextColor3=Color3.new(1,1,1)
hint.TextStrokeTransparency=0.4
hint.Font=Enum.Font.SourceSans
hint.TextSize=18
hint.Parent=gui

local context=Instance.new("InputContext")
context.Name="AsramaFlashlightInput"
context.Priority=1100
context.Sink=true
context.Enabled=true
context.Parent=ReplicatedStorage
local action=Instance.new("InputAction")
action.Name="ToggleFlashlight"
action.Type=Enum.InputActionType.Bool
action.Parent=context
for _,key in {Enum.KeyCode.F,Enum.KeyCode.ButtonR1} do
 local binding=Instance.new("InputBinding")
 binding.Name=key.Name
 binding.KeyCode=key
 binding.Parent=action
end
local touch=Instance.new("InputBinding")
touch.Name="TouchButton"
touch.UIButton=button
touch.Parent=action

local function alive()
 return player:GetAttribute("AsramaPlaying")==true and character and character.Parent and humanoid and humanoid.Health>0
end
local function refresh()
 local preferred=UserInputService.PreferredInput
 local state=enabled and "ON" or "OFF"
 button.Visible=preferred==Enum.PreferredInput.Touch
 hint.Visible=not button.Visible
 button.Text="LIGHT "..state
 hint.Text=(preferred==Enum.PreferredInput.Gamepad and "R1" or "F")..": Flashlight "..state
end
local function send()
 local camera=workspace.CurrentCamera
 if ready and camera then remote:FireServer(enabled,enabled and camera.CFrame.LookVector or nil) end
end
local function setEnabled(value)
 enabled=value
 light.Enabled=enabled and alive() or false
 elapsed=0
 refresh()
 send()
end
action.Pressed:Connect(function()
 if alive() and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox() then setEnabled(not enabled) end
end)
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refresh)
GuiService.MenuOpened:Connect(function() context.Enabled=false end)
GuiService.MenuClosed:Connect(function() context.Enabled=UserInputService:GetFocusedTextBox()==nil end)
UserInputService.TextBoxFocused:Connect(function() context.Enabled=false end)
UserInputService.TextBoxFocusReleased:Connect(function() context.Enabled=not GuiService.MenuIsOpen end)

local function bindCharacter(newCharacter)
 for _,connection in connections do connection:Disconnect() end
 table.clear(connections)
 character=newCharacter
 humanoid=nil
 ready=false
 enabled=Config.StartsOn
 light.Enabled=false
 refresh()
 local newHumanoid=newCharacter:WaitForChild("Humanoid",10)
 local head=newCharacter:WaitForChild("Head",10)
 if player.Character~=newCharacter or not newHumanoid or not head then return end
 humanoid=newHumanoid
 table.insert(connections,humanoid.Died:Connect(function() setEnabled(false) end))
 local attachment=head:WaitForChild("AsramaFlashlightAim",10)
 if player.Character~=newCharacter or not attachment then return end
 local teamBeam=attachment:WaitForChild("TeamBeam",5)
 if not teamBeam then return end
 -- The owner uses the smooth camera beam; teammates see the replicated head beam.
 teamBeam.Brightness=0
 ready=true
 setEnabled(enabled and humanoid.Health>0)
end

RunService:BindToRenderStep("AsramaFlashlightFollow",Enum.RenderPriority.Camera.Value+1,function(dt)
 local camera=workspace.CurrentCamera
 if camera then source.CFrame=camera.CFrame*CFrame.new(0,-0.1,-0.5) end
 light.Enabled=enabled and alive() or false
 if ready and enabled and alive() then
  elapsed+=dt
  if elapsed>=Config.AimInterval then elapsed=0;send() end
 end
end)
player.CharacterAdded:Connect(bindCharacter)
if player.Character then task.spawn(bindCharacter,player.Character) end
refresh()

