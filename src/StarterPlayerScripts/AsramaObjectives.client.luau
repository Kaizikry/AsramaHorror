local Players=game:GetService("Players")
local state=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local gui=Instance.new("ScreenGui")
gui.Name="AsramaObjectives";gui.ResetOnSpawn=false;gui.DisplayOrder=4
gui.Parent=Players.LocalPlayer:WaitForChild("PlayerGui")
local status=Instance.new("TextLabel")
status.Name="GateKeyStatus";status.Position=UDim2.fromOffset(16,16)
status.Size=UDim2.fromOffset(220,48)
status.BackgroundColor3=Color3.fromRGB(25,30,35);status.BackgroundTransparency=.2
status.TextColor3=Color3.new(1,1,1);status.TextSize=18;status.TextWrapped=true
status.Font=Enum.Font.SourceSansBold;status.Parent=gui
local journal=Instance.new("Frame")
journal.Name="SharedJournal";journal.Position=UDim2.fromOffset(16,72)
journal.Size=UDim2.fromOffset(220,62)
journal.BackgroundColor3=status.BackgroundColor3;journal.BackgroundTransparency=.2;journal.BorderSizePixel=0
journal.Parent=gui
local title=Instance.new("TextLabel")
title.Name="Title";title.Size=UDim2.new(1,0,0,23);title.BackgroundTransparency=1
title.Text="SHARED CODE JOURNAL";title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.SourceSansBold;title.TextSize=16;title.Parent=journal
local entry=Instance.new("TextLabel")
entry.Name="Code";entry.Position=UDim2.fromOffset(0,23);entry.Size=UDim2.new(1,0,0,36)
entry.BackgroundTransparency=1;entry.TextColor3=Color3.new(1,1,1)
entry.Font=Enum.Font.SourceSansBold;entry.Parent=journal
local gateStatus=status:Clone()
gateStatus.Name="GateProgress";gateStatus.Position=UDim2.fromOffset(16,140)
gateStatus.Size=UDim2.fromOffset(220,44);gateStatus.TextSize=17;gateStatus.Parent=gui
local function refresh()
 local found=state:GetAttribute("HasGateKey")==true
 status.Text=found and "Gate key: shared with team" or "Gate key: find in Bilik Warden"
 status.TextColor3=found and Color3.fromRGB(170,235,185) or Color3.new(1,1,1)
 local code=state:GetAttribute("JournalCode") or ""
 local recorded=string.match(code,"^%d%d%d%d$")~=nil
 entry.Text=recorded and ("Gate code: "..code) or "Read the note in Bilik Prep"
 entry.TextSize=recorded and 24 or 17
 entry.TextColor3=recorded and Color3.fromRGB(170,235,185) or Color3.new(1,1,1)
 local key=state:GetAttribute("GateKeyApplied")==true
 local accepted=state:GetAttribute("GateCodeAccepted")==true
 gateStatus.Text=state:GetAttribute("GateUnlocked") and "Gate unlocked for the team" or ("Gate lock: "..(key and "key applied" or "apply shared key").."\nKeypad: "..(accepted and "code accepted" or "enter code"))
end
state:GetAttributeChangedSignal("HasGateKey"):Connect(refresh)
state:GetAttributeChangedSignal("JournalCode"):Connect(refresh)
for _,attribute in {"GateKeyApplied","GateCodeAccepted","GateUnlocked"} do
 state:GetAttributeChangedSignal(attribute):Connect(refresh)
end
refresh()
