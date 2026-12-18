local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local round=RS:WaitForChild("AsramaRound")
local gui=Instance.new("ScreenGui");gui.Name="AsramaGuidance";gui.ResetOnSpawn=false;gui.DisplayOrder=10;gui.Parent=player:WaitForChild("PlayerGui")
gui:SetAttribute("IntroSeen",false)
local function label(parent,name,text,size)
 local t=Instance.new("TextLabel");t.Name=name;t.Text=text;t.TextSize=size;t.TextWrapped=true
 t.BackgroundTransparency=1;t.TextColor3=Color3.new(1,1,1);t.Font=Enum.Font.SourceSans;t.Parent=parent;return t
end
local function button(parent,name,text)
 local b=Instance.new("TextButton");b.Name=name;b.Text=text;b.TextSize=19;b.Font=Enum.Font.SourceSansBold
 b.BackgroundColor3=Color3.fromRGB(42,68,67);b.TextColor3=Color3.new(1,1,1);b.Parent=parent;return b
end
local help=button(gui,"Help","H · GUIDE");help.Size=UDim2.fromOffset(112,44);help.Visible=false
local panel=Instance.new("Frame");panel.Name="Introduction";panel.AnchorPoint=Vector2.new(.5,.5);panel.Position=UDim2.fromScale(.5,.5)
panel.BackgroundColor3=Color3.fromRGB(22,30,32);panel.BorderSizePixel=0;panel.Visible=false;panel.Parent=gui
local title=label(panel,"Title","ASRAMA · ESCAPE THE SCHOOL",21);title.Font=Enum.Font.SourceSansBold
title.Position=UDim2.fromOffset(12,8);title.Size=UDim2.new(1,-24,0,30)
local scroll=Instance.new("ScrollingFrame");scroll.Name="Reading";scroll.Position=UDim2.fromOffset(14,42)
scroll.Size=UDim2.new(1,-28,1,-106);scroll.BackgroundTransparency=1;scroll.BorderSizePixel=0
scroll.ScrollBarThickness=4;scroll.CanvasSize=UDim2.new();scroll.Parent=panel
local body=label(scroll,"Instructions","",18);body.Size=UDim2.new(1,-10,0,0)
body.TextXAlignment=Enum.TextXAlignment.Left;body.TextYAlignment=Enum.TextYAlignment.Top
local skip=button(panel,"Skip","SKIP · Wan stays active");skip.Modal=true
skip.Position=UDim2.new(0,14,1,-58);skip.Size=UDim2.new(1,-28,0,44)
local context=Instance.new("InputContext");context.Name="AsramaGuidanceInput";context.Priority=1400;context.Sink=true;context.Enabled=false;context.Parent=RS
local toggle=Instance.new("InputAction");toggle.Name="Guide";toggle.Type=Enum.InputActionType.Bool;toggle.Parent=context
for _,key in {Enum.KeyCode.H,Enum.KeyCode.ButtonY} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=toggle end
local touch=Instance.new("InputBinding");touch.UIButton=help;touch.Parent=toggle
local reading=Instance.new("InputContext");reading.Name="AsramaGuidanceReading";reading.Priority=1500;reading.Sink=true;reading.Enabled=false;reading.Parent=RS
local close=Instance.new("InputAction");close.Name="Dismiss";close.Type=Enum.InputActionType.Bool;close.Parent=reading
for _,key in {Enum.KeyCode.Return,Enum.KeyCode.ButtonB} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=close end
local look=Instance.new("InputAction");look.Name="ReleasePointer";look.Type=Enum.InputActionType.Direction2D;look.Parent=reading
for _,key in {Enum.KeyCode.MouseDelta,Enum.KeyCode.Thumbstick2} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=look end
local previousIcon
local function show(value)
 if panel.Visible==value then return end
 panel.Visible=value;reading.Enabled=value
 if value then
  previousIcon=UIS.MouseIconEnabled;scroll.CanvasPosition=Vector2.zero
  if UIS.PreferredInput==Enum.PreferredInput.Gamepad then GuiService.SelectedObject=skip end
 else
  if previousIcon~=nil then UIS.MouseIconEnabled=previousIcon;previousIcon=nil end
  if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(panel) then GuiService.SelectedObject=nil end
 end
end
toggle.Pressed:Connect(function() if context.Enabled then show(not panel.Visible) end end)
close.Pressed:Connect(function() show(false) end)
skip.Activated:Connect(function() show(false) end)
local function layout()
 local width=math.min(400,gui.AbsoluteSize.X-24)
 panel.Size=UDim2.fromOffset(width,math.min(338,gui.AbsoluteSize.Y-32))
 local portrait=gui.AbsoluteSize.X<560
 help.AnchorPoint=portrait and Vector2.zero or Vector2.new(.5,1)
 help.Position=portrait and UDim2.fromOffset(16,190) or UDim2.new(.5,0,1,-16)
 local preferred=UIS.PreferredInput
 local controls
 if preferred==Enum.PreferredInput.Touch then help.Text="GUIDE";controls="Drag to look · Stick to move\nTap Sprint / Crouch / Light\nTap nearby prompts; Leave exits a locker."
 elseif preferred==Enum.PreferredInput.Gamepad then help.Text="Y · GUIDE";controls="Sticks: move / look · L1: sprint\nB: crouch · R1: light · X: interact / leave"
 else help.Text="H · GUIDE";controls="WASD: move · Shift: sprint · Ctrl: crouch\nF: light · E: interact / leave locker" end
 body.Text="Escape through the back gate.\n\nKEY: Bilik Warden · CODE: Bilik Prep\nEither room first. Discoveries are shared.\nAt the gate: apply key + enter journal code.\nEach player must cross to escape.\n\nBreak sight before hiding in a locker.\nSeen entry is checked. Third catch ends your attempt.\n\n"..controls.."\n\nWan stays active while you read."
 -- Measure the fixed built-in font independently of the clipped reading window.
 local height=game:GetService("TextService"):GetTextSize(body.Text,body.TextSize,body.Font,Vector2.new(math.max(1,width-38),10000)).Y+8
 body.Size=UDim2.new(1,-10,0,height);scroll.CanvasSize=UDim2.fromOffset(0,height)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
UIS:GetPropertyChangedSignal("PreferredInput"):Connect(layout);layout()
GuiService.MenuOpened:Connect(function() show(false) end)
player.CharacterRemoving:Connect(function()
 -- An initial auto-loaded body can be replaced by round startup before the guide is read.
 if panel.Visible and gui:GetAttribute("AutoIntro") then gui:SetAttribute("IntroSeen",false) end
 show(false)
end)
RunService:BindToRenderStep("AsramaGuidanceView",Enum.RenderPriority.Camera.Value+2,function()
 local record=round.Members:FindFirstChild(tostring(player.UserId))
 local character=player.Character
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local gateGui=player.PlayerGui:FindFirstChild("AsramaGate")
 local keypad=gateGui and gateGui.Keypad.Visible
 local threatened=(player:GetAttribute("WanSpotting") or 0)>0 or player:GetAttribute("WanChased")==true
 local allowed=player.Presence==Enum.PlayerPresence.Connected and round:GetAttribute("Phase")=="Playing" and record and record:GetAttribute("Status")=="Active"
  and not record:GetAttribute("LockerId") and character and character:GetAttribute("MovementReady")==true and not keypad and not threatened
  and not GuiService.MenuIsOpen and not UIS:GetFocusedTextBox()
 context.Enabled=allowed and true or false
 if not allowed then show(false) end
 local spawn=workspace:FindFirstChild("SpawnLocation")
 local inDorm=root and spawn and (root.Position-spawn.Position).Magnitude<18
 if allowed and not gui:GetAttribute("IntroSeen") and inDorm then gui:SetAttribute("IntroSeen",true);gui:SetAttribute("AutoIntro",true);show(true) end
 if panel.Visible and gui:GetAttribute("AutoIntro") and not inDorm then show(false) end
 if not panel.Visible then gui:SetAttribute("AutoIntro",false) end
 help.Visible=context.Enabled and not panel.Visible
 local wanHud=player.PlayerGui:FindFirstChild("AsramaWan")
 if wanHud then wanHud.Enabled=not panel.Visible end
 if panel.Visible then UIS.MouseBehavior=Enum.MouseBehavior.Default;UIS.MouseIconEnabled=true end
end)
