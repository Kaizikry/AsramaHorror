local player=game:GetService("Players").LocalPlayer
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local gui=Instance.new("ScreenGui");gui.Name="AsramaWan";gui.ResetOnSpawn=false;gui.DisplayOrder=12;gui.Parent=player:WaitForChild("PlayerGui")
local warning=Instance.new("TextLabel");warning.Name="Warning"
warning.BackgroundColor3=Color3.fromRGB(55,35,20)
warning.TextColor3=Color3.new(1,1,1);warning.TextWrapped=true;warning.TextSize=20;warning.Font=Enum.Font.SourceSansBold;warning.Parent=gui
local limit=Instance.new("UISizeConstraint");limit.MinSize=Vector2.new(220,24);limit.MaxSize=Vector2.new(400,64);limit.Parent=warning
local update
local function layout()
 if gui.AbsoluteSize.X<560 then
  warning.AnchorPoint=Vector2.new(.5,0);warning.Position=UDim2.new(.5,0,0,422);warning.Size=UDim2.new(1,-32,0,24);warning.TextSize=17
 elseif gui.AbsoluteSize.Y<400 then
  warning.AnchorPoint=Vector2.new(1,0);warning.Position=UDim2.new(1,-16,0,8);warning.Size=UDim2.fromOffset(220,44);warning.TextSize=18
 else
  warning.AnchorPoint=Vector2.new(1,0);warning.Position=UDim2.new(1,-16,0,56);warning.Size=UDim2.fromOffset(220,64);warning.TextSize=20
 end
 if update then update() end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);layout()
local bar=Instance.new("Frame");bar.Name="Progress";bar.BorderSizePixel=0;bar.BackgroundColor3=Color3.fromRGB(235,183,77)
bar.Position=UDim2.new(0,0,1,-4);bar.Size=UDim2.new(0,0,0,4);bar.Parent=warning
update=function()
 local member=round.Members:FindFirstChild(tostring(player.UserId))
 local active=round:GetAttribute("Phase")=="Playing" and member and member:GetAttribute("Status")=="Active"
 local progress=player:GetAttribute("WanSpotting") or 0
 local chased=player:GetAttribute("WanChased")==true
 warning.Visible=active and (chased or progress>0) or false
 warning.BackgroundColor3=chased and Color3.fromRGB(100,30,28) or Color3.fromRGB(55,35,20)
 warning.Text=player:GetAttribute("WanClose") and "WAN IS CLOSE" or (chased and "WAN IS CHASING YOU — break sight" or "WAN IS NOTICING YOU — find cover")
 if gui.AbsoluteSize.X<560 then warning.Text=player:GetAttribute("WanClose") and "WAN IS CLOSE" or (chased and "WAN IS CHASING YOU" or "WAN IS NOTICING YOU") end
 bar.Size=UDim2.new(chased and 1 or progress,0,0,4)
end
for _,attribute in {"WanSpotting","WanChased","WanClose"} do player:GetAttributeChangedSignal(attribute):Connect(update) end
round:GetAttributeChangedSignal("Phase"):Connect(update)
round:GetAttributeChangedSignal("RoundId"):Connect(update)
round.Members.ChildAdded:Connect(function(member) member:GetAttributeChangedSignal("Status"):Connect(update);update() end)
for _,member in round.Members:GetChildren() do member:GetAttributeChangedSignal("Status"):Connect(update) end
update()
