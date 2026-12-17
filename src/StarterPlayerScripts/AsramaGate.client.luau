local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local GuiService=game:GetService("GuiService")
local UserInputService=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local state=ReplicatedStorage:WaitForChild("AsramaObjectives")
local remote=state:WaitForChild("GateRequest")
local gui=Instance.new("ScreenGui")
gui.Name="AsramaGate";gui.ResetOnSpawn=false;gui.DisplayOrder=8
gui.Parent=player:WaitForChild("PlayerGui")
local panel=Instance.new("Frame")
panel.Name="Keypad";panel.Size=UDim2.fromOffset(220,268)
panel.AnchorPoint=Vector2.new(.5,.5);panel.Position=UDim2.fromScale(.5,.5)
panel.BackgroundColor3=Color3.fromRGB(25,30,35);panel.BorderSizePixel=0
panel.Visible=false;panel.Parent=gui
local function label(name,text,y,height)
 local l=Instance.new("TextLabel")
 l.Name=name;l.Text=text;l.Position=UDim2.fromOffset(10,y);l.Size=UDim2.new(1,-20,0,height)
 l.BackgroundTransparency=1;l.TextColor3=Color3.new(1,1,1);l.Font=Enum.Font.SourceSansBold
 l.TextSize=18;l.TextWrapped=true;l.Parent=panel
 return l
end
local title=label("Title","GATE KEYPAD",4,22)
title.Size=UDim2.fromOffset(150,22);title.TextSize=16
local display=label("Digits","_ _ _ _",26,26);display.TextSize=26
local feedback=label("Feedback","",52,26);feedback.TextSize=15
local function makeButton(name,text,x,y,w,h)
 local b=Instance.new("TextButton")
 b.Name=name;b.Text=text;b.Position=UDim2.fromOffset(x,y);b.Size=UDim2.fromOffset(w,h)
 b.BackgroundColor3=Color3.fromRGB(55,70,70);b.TextColor3=Color3.new(1,1,1)
 b.Font=Enum.Font.SourceSansBold;b.TextSize=24;b.Parent=panel
 return b
end
local closeButton=makeButton("Close","X",170,2,44,44)
closeButton.Modal=true
local notice=Instance.new("TextLabel")
notice.Name="Notice";notice.AnchorPoint=Vector2.new(.5,0)
notice.Position=UDim2.new(.5,0,0,8);notice.Size=UDim2.new(.65,0,0,48)
notice.BackgroundColor3=Color3.fromRGB(25,30,35);notice.TextColor3=Color3.new(1,1,1)
notice.Font=Enum.Font.SourceSansBold;notice.TextSize=20;notice.TextWrapped=true
notice.Visible=false;notice.Parent=gui
local context=Instance.new("InputContext")
context.Name="AsramaKeypadInput";context.Priority=2000;context.Sink=true;context.Enabled=false
context.Parent=ReplicatedStorage
local round=ReplicatedStorage:WaitForChild("AsramaRound")
local sessionId=round:GetAttribute("RoundId")
local digits=""
local retryAt=0
local noticeVersion=0
local previousMouseIcon
local originalBar
local function placeMovementBar()
 local movement=player.PlayerGui:FindFirstChild("AsramaStamina")
 if not movement then return end
 local bar=movement.Bar
 if not originalBar then originalBar={anchor=bar.AnchorPoint,position=bar.Position,size=bar.Size} end
 if panel.Visible and gui.AbsoluteSize.X>=560 and gui.AbsoluteSize.Y<400 then
  bar.AnchorPoint=Vector2.zero;bar.Position=UDim2.fromOffset(16,210);bar.Size=UDim2.fromOffset(220,22)
 elseif panel.Visible and gui.AbsoluteSize.X<560 and gui.AbsoluteSize.Y>=560 then
  bar.AnchorPoint=Vector2.new(0,1);bar.Position=UDim2.new(0,16,1,-20);bar.Size=UDim2.fromOffset(170,22)
 else
  bar.AnchorPoint=originalBar.anchor;bar.Position=originalBar.position;bar.Size=originalBar.size
 end
 local objectives=player.PlayerGui:FindFirstChild("AsramaObjectives")
 if objectives and objectives:FindFirstChild("GateProgress") then
  objectives.GateProgress.Visible=not (panel.Visible and gui.AbsoluteSize.X<560 and gui.AbsoluteSize.Y>=560)
 end
end
local function layout()
 local size=gui.AbsoluteSize
 panel.Position=(size.X<560 and size.Y>=560) and UDim2.new(.5,0,0,286) or UDim2.fromScale(.5,.5)
 placeMovementBar()
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
layout()
local function render()
 display.Text=digits..string.rep("_",4-#digits)
end
local function close(send)
 if not panel.Visible then return end
 panel.Visible=false;context.Enabled=false
 if previousMouseIcon~=nil then UserInputService.MouseIconEnabled=previousMouseIcon end
 placeMovementBar()
 if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(panel) then
  GuiService.SelectedObject=nil
 end
 if send then remote:FireServer("Close",nil,sessionId) end
end
local function input(value)
 if not panel.Visible or GuiService.MenuIsOpen or UserInputService:GetFocusedTextBox() then return end
 if value=="Close" then close(true);return end
 if value=="Back" then digits=string.sub(digits,1,-2);render();return end
 if value=="Enter" then
  if #digits~=4 then feedback.Text="Enter four digits.";return end
  if os.clock()<retryAt then feedback.Text="Wait briefly, then try again.";return end
  remote:FireServer("Submit",digits,sessionId)
 elseif #digits<4 then
  digits..=value;render()
 end
end
local firstButton
for index,value in {"1","2","3","4","5","6","7","8","9","Back","0","Enter"} do
 local b=makeButton(value,value=="Back" and "DEL" or (value=="Enter" and "OK" or value),12+((index-1)%3)*68,80+math.floor((index-1)/3)*46,60,44)
 if not firstButton then firstButton=b end
 b.Activated:Connect(function() input(value) end)
end
closeButton.Activated:Connect(function() close(true) end)
local function action(name,keys,value)
 local a=Instance.new("InputAction");a.Name=name;a.Type=Enum.InputActionType.Bool;a.Parent=context
 for _,key in keys do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=a end
 a.Pressed:Connect(function() input(value) end)
end
for n,names in { [0]={"Zero","KeypadZero"},{"One","KeypadOne"},{"Two","KeypadTwo"},{"Three","KeypadThree"},{"Four","KeypadFour"},{"Five","KeypadFive"},{"Six","KeypadSix"},{"Seven","KeypadSeven"},{"Eight","KeypadEight"},{"Nine","KeypadNine"}} do
 action("Digit"..n,{Enum.KeyCode[names[1]],Enum.KeyCode[names[2]]},tostring(n))
end
action("Back",{Enum.KeyCode.Backspace},"Back")
action("Enter",{Enum.KeyCode.Return,Enum.KeyCode.KeypadEnter},"Enter")
action("Close",{Enum.KeyCode.Q,Enum.KeyCode.ButtonB},"Close")
local look=Instance.new("InputAction")
look.Name="KeypadPointer";look.Type=Enum.InputActionType.Direction2D;look.Parent=context
for _,key in {Enum.KeyCode.MouseDelta,Enum.KeyCode.Thumbstick2} do
 local binding=Instance.new("InputBinding");binding.KeyCode=key;binding.Parent=look
end
-- CCL's first-person camera re-locks the pointer even with a visible Modal button.
RunService:BindToRenderStep("AsramaKeypadPointer",Enum.RenderPriority.Camera.Value+1,function()
 if panel.Visible then UserInputService.MouseBehavior=Enum.MouseBehavior.Default;UserInputService.MouseIconEnabled=true end
end)
remote.OnClientEvent:Connect(function(kind,message,roundId)
 if roundId~=round:GetAttribute("RoundId") then return end
 if kind=="Open" then
  sessionId=roundId
  digits="";retryAt=0;render();feedback.Text=message
  previousMouseIcon=UserInputService.MouseIconEnabled
  panel.Visible=true;context.Enabled=true
  layout()
  if UserInputService.PreferredInput==Enum.PreferredInput.Gamepad then GuiService.SelectedObject=firstButton end
 elseif kind=="Close" then close(false)
 elseif kind=="Wrong" then digits="";render();retryAt=os.clock()+1.5;feedback.Text=message
 elseif kind=="Feedback" then feedback.Text=message
 elseif kind=="Notice" then
  noticeVersion+=1;local version=noticeVersion
  notice.Text=message;notice.Visible=true
  task.delay(3,function() if noticeVersion==version then notice.Visible=false end end)
 end
end)
round:GetAttributeChangedSignal("RoundId"):Connect(function() close(false);notice.Visible=false end)
round:GetAttributeChangedSignal("Phase"):Connect(function() if round:GetAttribute("Phase")~="Playing" then close(false) end end)
player.CharacterRemoving:Connect(function() close(true) end)
GuiService.MenuOpened:Connect(function() close(true) end)
RunService.Heartbeat:Connect(function()
 if not panel.Visible then return end
 local character=player.Character
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local humanoid=character and character:FindFirstChildOfClass("Humanoid")
 local approach=workspace:FindFirstChild("GB_GateApproach")
 local pad=approach and approach:FindFirstChild("KeypadInteract")
 if not root or not humanoid or not pad or humanoid.Health<=0 or (root.Position-pad.Position).Magnitude>8 then close(true) end
end)
