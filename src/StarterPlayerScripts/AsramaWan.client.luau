local player=game:GetService("Players").LocalPlayer
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local gui=Instance.new("ScreenGui");gui.Name="AsramaWan";gui.ResetOnSpawn=false;gui.DisplayOrder=12;gui.Parent=player:WaitForChild("PlayerGui")
local warning=Instance.new("TextLabel");warning.Name="Warning"
warning.BackgroundColor3=Color3.fromRGB(55,35,20)
warning.TextColor3=Color3.new(1,1,1);warning.TextWrapped=true;warning.TextSize=20;warning.Font=Enum.Font.SourceSansBold;warning.Parent=gui
local limit=Instance.new("UISizeConstraint");limit.MinSize=Vector2.new(220,24);limit.MaxSize=Vector2.new(400,64);limit.Parent=warning
local update
local protectedDisplayed=false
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
 local active=round:GetAttribute("Phase")=="Playing" and member and member:GetAttribute("Status")=="Active" and not member:GetAttribute("LockerId")
 local progress=player:GetAttribute("WanSpotting") or 0
 local chased=player:GetAttribute("WanChased")==true
 local count=member and member:GetAttribute("Catches") or 0
 local maximum=round:GetAttribute("MaxCatches") or 3
 local protection=member and math.max(0,math.ceil((member:GetAttribute("ProtectedUntil") or 0)-workspace:GetServerTimeNow())) or 0
 protectedDisplayed=protection>0
 warning.Visible=active and true or false
 warning.BackgroundColor3=chased and Color3.fromRGB(100,30,28) or (protection>0 and Color3.fromRGB(35,70,50) or (progress>0 and Color3.fromRGB(55,35,20) or Color3.fromRGB(25,30,35)))
 local title=chased and "WAN IS CHASING YOU" or (progress>0 and "WAN IS NOTICING YOU" or "WARNING LETTERS")
 local details=count.."/"..maximum..(protection>0 and (" · Protected "..protection.."s") or (count==maximum-1 and " · FINAL CHANCE" or ""))
 warning.Text=title.."\n"..details
 if gui.AbsoluteSize.X<560 then warning.Text=(chased or progress>0) and (count.."/"..maximum.." · "..title) or ("Warnings "..details) end
 bar.Size=UDim2.new(chased and 1 or progress,0,0,4)
end
for _,attribute in {"WanSpotting","WanChased","WanClose"} do player:GetAttributeChangedSignal(attribute):Connect(update) end
round:GetAttributeChangedSignal("Phase"):Connect(update)
round:GetAttributeChangedSignal("RoundId"):Connect(update)
local function watch(member)
 for _,name in {"Status","Catches","ProtectedUntil","LockerId"} do member:GetAttributeChangedSignal(name):Connect(update) end
 update()
end
round.Members.ChildAdded:Connect(watch)
for _,member in round.Members:GetChildren() do watch(member) end
local elapsed=0
game:GetService("RunService").Heartbeat:Connect(function(dt)
 elapsed+=dt
 if elapsed>=.2 then elapsed=0;if protectedDisplayed then update() end end
end)
update()
