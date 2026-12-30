local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local round=RS:WaitForChild("AsramaRound")
local remote=RS:WaitForChild("AsramaLockers"):WaitForChild("Exit")
local gui=Instance.new("ScreenGui");gui.Name="AsramaLocker";gui.ResetOnSpawn=false;gui.DisplayOrder=18;gui.Enabled=false;gui.Parent=player:WaitForChild("PlayerGui")
local shade=Instance.new("ScreenGui");shade.Name="AsramaLockerMask";shade.ResetOnSpawn=false;shade.DisplayOrder=17
shade.IgnoreGuiInset=true;shade.ScreenInsets=Enum.ScreenInsets.None;shade.ClipToDeviceSafeArea=false;shade.Enabled=false;shade.Parent=gui.Parent
local function mask(name,position,size)
 local f=Instance.new("Frame");f.Name=name;f.Position=position;f.Size=size;f.BorderSizePixel=0;f.BackgroundColor3=Color3.fromRGB(8,12,14);f.Active=true;f.Parent=shade
end
mask("Top",UDim2.new(),UDim2.fromScale(1,.32))
mask("Bottom",UDim2.fromScale(0,.58),UDim2.fromScale(1,.42))
mask("Left",UDim2.fromScale(0,.32),UDim2.fromScale(.15,.26))
mask("Right",UDim2.fromScale(.85,.32),UDim2.fromScale(.15,.26))
local label=Instance.new("TextLabel");label.Name="Status";label.AnchorPoint=Vector2.new(.5,0)
label.Position=UDim2.fromScale(.5,.62);label.Size=UDim2.new(1,-24,0,52)
label.BackgroundTransparency=1;label.TextColor3=Color3.new(1,1,1);label.TextSize=19;label.TextWrapped=true;label.Font=Enum.Font.SourceSans;label.Parent=gui
local exit=Instance.new("TextButton");exit.Name="Exit";exit.AnchorPoint=Vector2.new(.5,1)
exit.Position=UDim2.new(.5,0,1,-16);exit.Size=UDim2.fromOffset(220,44)
exit.BackgroundColor3=Color3.fromRGB(48,72,76);exit.TextColor3=Color3.new(1,1,1);exit.TextSize=21
exit.Font=Enum.Font.SourceSansBold;exit.Modal=true;exit.Parent=gui
local context=Instance.new("InputContext");context.Name="AsramaLockerInput";context.Priority=2500;context.Sink=true;context.Enabled=false;context.Parent=RS
local block=Instance.new("InputAction");block.Name="BlockMovement";block.Type=Enum.InputActionType.Bool;block.Parent=context
for _,key in {Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Up,Enum.KeyCode.Down,Enum.KeyCode.Left,Enum.KeyCode.Right,Enum.KeyCode.LeftShift,Enum.KeyCode.LeftControl,Enum.KeyCode.Space,Enum.KeyCode.F,Enum.KeyCode.ButtonB,Enum.KeyCode.ButtonR1} do
 local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=block
end
local look=Instance.new("InputAction");look.Name="BlockLook";look.Type=Enum.InputActionType.Direction2D;look.Parent=context
for _,key in {Enum.KeyCode.Thumbstick1,Enum.KeyCode.Thumbstick2,Enum.KeyCode.MouseDelta,Enum.KeyCode.TouchDelta} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=look end
local action=Instance.new("InputAction");action.Name="ExitLocker";action.Type=Enum.InputActionType.Bool;action.Parent=context
for _,key in {Enum.KeyCode.E,Enum.KeyCode.ButtonX} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=action end
local touch=Instance.new("InputBinding");touch.UIButton=exit;touch.Parent=action
action.Pressed:Connect(function()
 if not GuiService.MenuIsOpen and not UIS:GetFocusedTextBox() then remote:FireServer(round:GetAttribute("RoundId")) end
end)
local wasHidden=false
RunService:BindToRenderStep("AsramaLockerView",Enum.RenderPriority.Camera.Value+4,function()
 local record=round.Members:FindFirstChild(tostring(player.UserId))
 local name=record and record:GetAttribute("LockerId")
 local hidden=round:GetAttribute("Phase")=="Playing" and record and record:GetAttribute("Status")=="Active" and name~=nil
 gui.Enabled=hidden and true or false;context.Enabled=gui.Enabled and not GuiService.MenuIsOpen and not UIS:GetFocusedTextBox()
 local camera=workspace.CurrentCamera
 if not hidden then shade.Enabled=false end
 if hidden and camera then
  local locker=workspace:FindFirstChild("GB_LockerPlaceholders")
  locker=locker and locker:FindFirstChild(name)
  shade.Enabled=not (locker and locker:GetAttribute("PhysicalSlats"))
  if locker then camera.CameraType=Enum.CameraType.Scriptable;camera.CFrame=locker:GetAttribute("ViewCFrame");camera.Focus=camera.CFrame*CFrame.new(0,0,-8) end
  UIS.MouseBehavior=Enum.MouseBehavior.Default
  local known=locker and locker:GetAttribute("WitnessedUserId")==player.UserId and locker:GetAttribute("WitnessedEntry")==locker:GetAttribute("EntrySerial")
  label.Text=record:GetAttribute("LockerNotice") or ("HIDING\n"..(known and "Wan saw you enter. Leave before he checks." or "Stay hidden or leave when you are ready."))
  exit.Text=UIS.PreferredInput==Enum.PreferredInput.Touch and "LEAVE LOCKER" or (UIS.PreferredInput==Enum.PreferredInput.Gamepad and "X · LEAVE LOCKER" or "E · LEAVE LOCKER")
 elseif wasHidden and camera and player:GetAttribute("AsramaPlaying")==true then
  camera.CameraType=Enum.CameraType.Custom
  local human=player.Character and player.Character:FindFirstChildOfClass("Humanoid");if human then camera.CameraSubject=human end
 end
 wasHidden=hidden and true or false
end)
