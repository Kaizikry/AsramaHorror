local Players=game:GetService("Players")
local storage=game:GetService("ReplicatedStorage"):WaitForChild("AsramaFlashlight")
local Config=require(storage.Config)
local Protocol=require(storage.Protocol)
local remote=storage.SetState
local Eligibility=require(script.Parent.Services.RoundEligibility)
local records={}

local function clear(player,character)
 local record=records[player]
 if record and (not character or record.character==character) then
  record.death:Disconnect()
  records[player]=nil
 end
end

local function characterAdded(player,character)
 local head=character:WaitForChild("Head",10)
 local humanoid=character:WaitForChild("Humanoid",10)
 if player.Character~=character or not head or not humanoid then return end
 clear(player)
 local attachment=Instance.new("Attachment")
 attachment.Name="AsramaFlashlightAim"
 attachment.CFrame=CFrame.new(0,-0.1,-0.5)
 local light=Instance.new("SpotLight")
 light.Name="TeamBeam"
 light.Face=Enum.NormalId.Front
 light.Brightness=Config.Brightness
 light.Range=Config.Range
 light.Angle=Config.Angle
 light.Color=Config.Color
 light.Shadows=Config.Shadows
 light.Enabled=Config.StartsOn and humanoid.Health>0
 light.Parent=attachment
 local record={character=character,head=head,humanoid=humanoid,attachment=attachment,light=light,lastAim=0}
 record.death=humanoid.Died:Connect(function()
  light.Enabled=false
  character:SetAttribute("FlashlightOn",false)
 end)
 records[player]=record
 character:SetAttribute("FlashlightOn",light.Enabled)
 attachment.Parent=head
end

local function playerAdded(player)
 player.CharacterAdded:Connect(function(character) characterAdded(player,character) end)
 player.CharacterRemoving:Connect(function(character) clear(player,character) end)
 if player.Character then task.spawn(characterAdded,player,player.Character) end
end
Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(function(player) clear(player) end)
for _,player in Players:GetPlayers() do playerAdded(player) end

remote.OnServerEvent:Connect(function(player,wanted,aim)
 local enabled,direction=Protocol.decode(wanted,aim)
 if enabled==nil then return end
 local record=records[player]
 if not record or player.Character~=record.character then return end
 if enabled and not Eligibility.active(player) then return end
 if enabled then
  if record.humanoid.Health<=0 then return end
  local now=os.clock()
  if now-record.lastAim<Config.AimInterval*0.8 then return end
  record.lastAim=now
  local origin=record.head.Position+direction*0.5-Vector3.new(0,0.1,0)
  local up=math.abs(direction.Y)>0.98 and Vector3.zAxis or Vector3.yAxis
  record.attachment.WorldCFrame=CFrame.lookAt(origin,origin+direction,up)
 end
 -- Stops are never dropped by the aim rate limit.
 record.light.Enabled=enabled
 record.character:SetAttribute("FlashlightOn",enabled)
end)

