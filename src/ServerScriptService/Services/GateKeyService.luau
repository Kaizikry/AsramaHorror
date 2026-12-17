local Players=game:GetService("Players")
local state=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local pickup=workspace:WaitForChild("GB_WardenKey")
local anchor=pickup:WaitForChild("Interact")
local prompt=anchor:WaitForChild("CollectPrompt")
local label=pickup.LabelPlate.Sign.Status
local GateKey={}
local lastRequest={}
local connected=false

local function show(collected)
 state:SetAttribute("HasGateKey",collected)
 prompt.Enabled=not collected
 for _,part in pickup.KeyVisual:GetChildren() do part.Transparency=collected and 1 or 0 end
 label.Text=collected and "KEY COLLECTED / TEAM ACCESS" or "KUNCI PINTU / GATE KEY"
end

-- Called at server startup; the future round controller can reuse this reset.
function GateKey.Reset()
 table.clear(lastRequest)
 show(false)
end

function GateKey.TryCollect(player)
 if state:GetAttribute("HasGateKey")==true or not prompt.Enabled then return false end
 if player.Parent~=Players then return false end
 local now=os.clock()
 if lastRequest[player] and now-lastRequest[player]<.2 then return false end
 lastRequest[player]=now
 local character=player.Character
 local humanoid=character and character:FindFirstChildOfClass("Humanoid")
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local head=character and character:FindFirstChild("Head")
 if not humanoid or humanoid.Health<=0 or not root or not head or not character:IsDescendantOf(workspace) then return false end
 -- Fixed server limit includes one stud of latency tolerance over the visible prompt.
 local distance=(root.Position-anchor.Position).Magnitude
 if distance~=distance or distance>8 then return false end
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character}
 params.RespectCanCollide=true
 if workspace:Raycast(head.Position,anchor.Position-head.Position,params) then return false end
 -- No yield between checking and claiming: simultaneous requests grant one shared pickup.
 show(true)
 return true
end

function GateKey.Init()
 if connected then return end
 connected=true
 GateKey.Reset()
 prompt.Triggered:Connect(GateKey.TryCollect)
 Players.PlayerRemoving:Connect(function(player) lastRequest[player]=nil end)
end

return GateKey
