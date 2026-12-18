local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local player=Players.LocalPlayer
local round=RS:WaitForChild("AsramaRound")
local gui=Instance.new("ScreenGui")
gui.Name="AsramaRound";gui.ResetOnSpawn=false;gui.DisplayOrder=20;gui.Parent=player:WaitForChild("PlayerGui")
local panel=Instance.new("Frame")
panel.Name="Results";panel.AnchorPoint=Vector2.new(.5,.5);panel.Position=UDim2.fromScale(.5,.5)
panel.Size=UDim2.new(1,-24,0,250);panel.BackgroundColor3=Color3.fromRGB(22,30,32);panel.Parent=gui
local limit=Instance.new("UISizeConstraint");limit.MaxSize=Vector2.new(420,250);limit.Parent=panel
local roster=Instance.new("ScrollingFrame")
roster.Name="Roster";roster.Position=UDim2.fromOffset(12,8);roster.Size=UDim2.new(1,-24,1,-72)
roster.BackgroundTransparency=1;roster.BorderSizePixel=0;roster.ScrollBarThickness=4
roster.CanvasSize=UDim2.new();roster.AutomaticCanvasSize=Enum.AutomaticSize.Y;roster.Parent=panel
local text=Instance.new("TextLabel")
text.Name="Summary";text.Size=UDim2.new(1,-8,0,0);text.AutomaticSize=Enum.AutomaticSize.Y
text.BackgroundTransparency=1;text.TextColor3=Color3.new(1,1,1);text.Font=Enum.Font.SourceSans
text.TextSize=20;text.TextWrapped=true;text.TextYAlignment=Enum.TextYAlignment.Top;text.Parent=roster
local restart=Instance.new("TextButton")
restart.Name="Restart";restart.Position=UDim2.new(0,12,1,-56);restart.Size=UDim2.new(1,-24,0,44)
restart.Text="NEW ROUND";restart.TextSize=22;restart.Font=Enum.Font.SourceSansBold
restart.TextColor3=Color3.new(1,1,1);restart.BackgroundColor3=Color3.fromRGB(48,90,74);restart.Modal=true;restart.Parent=panel
local watching=Instance.new("TextLabel")
watching.Name="Watching";watching.Position=UDim2.new(.5,-150,0,12);watching.Size=UDim2.fromOffset(300,64)
watching.BackgroundColor3=panel.BackgroundColor3;watching.TextColor3=Color3.new(1,1,1)
watching.TextWrapped=true;watching.TextSize=20;watching.Font=Enum.Font.SourceSans;watching.Parent=gui
local context=Instance.new("InputContext")
context.Name="AsramaSpectatorInput";context.Priority=3000;context.Sink=true;context.Enabled=false;context.Parent=RS
local block=Instance.new("InputAction");block.Name="BlockGameplay";block.Type=Enum.InputActionType.Bool;block.Parent=context
for _,key in {Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Up,Enum.KeyCode.Down,Enum.KeyCode.Left,Enum.KeyCode.Right,Enum.KeyCode.Space,Enum.KeyCode.LeftShift,Enum.KeyCode.LeftControl,Enum.KeyCode.F,Enum.KeyCode.E,Enum.KeyCode.ButtonB,Enum.KeyCode.ButtonX,Enum.KeyCode.ButtonL1,Enum.KeyCode.ButtonR1} do
 local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=block
end
local look=Instance.new("InputAction");look.Name="BlockAxes";look.Type=Enum.InputActionType.Direction2D;look.Parent=context
for _,key in {Enum.KeyCode.Thumbstick1,Enum.KeyCode.Thumbstick2,Enum.KeyCode.MouseDelta} do local b=Instance.new("InputBinding");b.KeyCode=key;b.Parent=look end
local function member(p) return round.Members:FindFirstChild(tostring(p.UserId)) end
local function active(p)
 local r=member(p)
 return round:GetAttribute("Phase")=="Playing" and r and r:GetAttribute("Status")=="Active"
end
local shownId=0
restart.Activated:Connect(function() round.Restart:FireServer(shownId) end)
local wasInactive=false
local savedIcon=true
RunService:BindToRenderStep("AsramaRoundView",Enum.RenderPriority.Camera.Value+3,function()
 local playing=active(player)==true
 local phase=round:GetAttribute("Phase")
 local inactive=not playing
 local own=member(player)
 local hiding=own and own:GetAttribute("LockerId")~=nil
 player:SetAttribute("AsramaPlaying",playing and not hiding)
 context.Enabled=inactive
 local status=own and own:GetAttribute("Status") or "Spectating"
 local results=phase=="Results"
 panel.Visible=results or (inactive and status~="Escaped" and status~="Eliminated" and status~="Spectating" and status~="Disconnected")
 restart.Visible=results
 watching.Visible=inactive and not panel.Visible
 if inactive and not wasInactive then savedIcon=UIS.MouseIconEnabled end
 local camera=workspace.CurrentCamera
 if inactive and camera then
  camera.CameraType=Enum.CameraType.Scriptable
  local target
  for _,p in Players:GetPlayers() do
   if active(p) and not member(p):GetAttribute("LockerId") and p.Character and p.Character:FindFirstChild("Head") then target=p;break end
  end
  if target then
   local head=target.Character.Head
   camera.CFrame=CFrame.lookAt(head.Position+Vector3.new(0,4,8),head.Position)
  else camera.CFrame=CFrame.lookAt(Vector3.new(76,14,106),Vector3.new(76,4,87)) end
  local returning=status=="Disconnected"
  watching.Text=(returning and "Rejoined" or status).." — watching "..(target and target.DisplayName or "the gate")..(returning and "\nYou can play next round." or "\nWaiting for the remaining players.")
  UIS.MouseBehavior=Enum.MouseBehavior.Default;UIS.MouseIconEnabled=true
 elseif wasInactive and camera then
  camera.CameraType=Enum.CameraType.Custom
  local human=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
  if human then camera.CameraSubject=human end
  UIS.MouseIconEnabled=savedIcon
  if GuiService.SelectedObject==restart then GuiService.SelectedObject=nil end
 end
 for _,name in {"AsramaStamina","AsramaFlashlight","AsramaObjectives"} do
  local hud=player.PlayerGui:FindFirstChild(name)
  if hud then hud.Enabled=playing and not hiding end
 end
 if panel.Visible then
  shownId=round:GetAttribute("RoundId")
  local lines={results and ((round:GetAttribute("TeamSuccess") and "TEAM ESCAPE" or "NO ESCAPES").." — "..(round:GetAttribute("EscapedCount") or 0).." escaped") or "Preparing the round…"}
  local maximum=round:GetAttribute("MaxCatches") or 3
  if not results and status=="Recovering" and own:GetAttribute("RecoveryReason")=="Capture" then
   lines={"WARNING LETTER "..(own:GetAttribute("Catches") or 0).." / "..maximum,"Wan caught you.","Returning to Dorm 8…",own:GetAttribute("RecoveryError") or "Your team keeps its key and code."}
  end
  if results then
   table.insert(lines,"Your result: "..status.."  •  "..math.floor(round:GetAttribute("Elapsed") or 0).."s")
   for _,r in round.Members:GetChildren() do table.insert(lines,r:GetAttribute("PlayerName")..": "..r:GetAttribute("Status").." ("..(r:GetAttribute("Catches") or 0).."/"..maximum.." warnings)") end
  end
  text.Text=table.concat(lines,"\n")
  if results and UIS.PreferredInput==Enum.PreferredInput.Gamepad and GuiService.SelectedObject==nil then GuiService.SelectedObject=restart end
 end
 wasInactive=inactive
end)
