local Players=game:GetService("Players")
local state=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local gui=Instance.new("ScreenGui")
gui.Name="AsramaObjectives";gui.ResetOnSpawn=false;gui.DisplayOrder=4
gui.Parent=Players.LocalPlayer:WaitForChild("PlayerGui")
local status=Instance.new("TextLabel")
status.Name="GateKeyStatus";status.Position=UDim2.fromOffset(16,16)
status.Size=UDim2.fromOffset(260,48)
status.BackgroundColor3=Color3.fromRGB(25,30,35);status.BackgroundTransparency=.2
status.TextColor3=Color3.new(1,1,1);status.TextSize=18;status.TextWrapped=true
status.Font=Enum.Font.SourceSansBold;status.Parent=gui
local function refresh()
 local found=state:GetAttribute("HasGateKey")==true
 status.Text=found and "Gate key: shared with team" or "Gate key: find in Bilik Warden"
 status.TextColor3=found and Color3.fromRGB(170,235,185) or Color3.new(1,1,1)
end
state:GetAttributeChangedSignal("HasGateKey"):Connect(refresh)
refresh()
