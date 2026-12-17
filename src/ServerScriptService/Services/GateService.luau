local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local state=game:GetService("ReplicatedStorage"):WaitForChild("AsramaObjectives")
local round=game:GetService("ServerStorage"):WaitForChild("AsramaRoundState")
local Interaction=require(script.Parent.ObjectiveInteraction)
local Prep=require(script.Parent.PrepCodeService)
local Key=require(script.Parent.GateKeyService)
local approach=workspace:WaitForChild("GB_GateApproach")
local gate=approach.Gate_Placeholder
local keyAnchor=approach.KeyInteract
local padAnchor=approach.KeypadInteract
local remote=state:WaitForChild("GateRequest")
local roundView=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local Gate={}
local connected=false
local lastRequest={}
local timer=0

local function tell(player,kind,message)
 remote:FireClient(player,kind,message,roundView:GetAttribute("RoundId"))
end
local function update()
 local key=state:GetAttribute("GateKeyApplied")==true
 local code=state:GetAttribute("GateCodeAccepted")==true
 local unlocked=key and code
 state:SetAttribute("GateUnlocked",unlocked)
 gate.CanCollide=not unlocked
 gate.Transparency=unlocked and 1 or 0
 gate.GateStatus.Enabled=not unlocked
 gate.GateStatus.Status.Text="LOCKED\nKey: "..(key and "applied" or "needed").."  |  Code: "..(code and "accepted" or "needed")
 keyAnchor.ApplyKeyPrompt.Enabled=not key
 padAnchor.KeypadPrompt.Enabled=not code
 approach.Gate_Lintel.Sign_Front.TextLabel.Text=unlocked and "GATE UNLOCKED" or "PINTU BELAKANG"
end
function Gate.Release(player)
 local operator=state:GetAttribute("KeypadOperator") or 0
 if operator==0 or (player and player.UserId~=operator) then return false end
 state:SetAttribute("KeypadOperator",0)
 local owner=Players:GetPlayerByUserId(operator)
 if owner then tell(owner,"Close","") end
 return true
end
function Gate.Reset()
 Gate.Release()
 table.clear(lastRequest)
 round:SetAttribute("KeypadRetryAt",0)
 state:SetAttribute("KeypadOperator",0)
 state:SetAttribute("GateKeyApplied",false)
 state:SetAttribute("GateCodeAccepted",false)
 update()
end
-- The future round controller calls this once before admitting active players.
function Gate.ResetAttempt()
 Gate.Reset()
 Key.Reset()
 Prep.Reset()
end
function Gate.ApplyKey(player)
 if not Interaction.canUse(player,keyAnchor,8) then return false end
 if state:GetAttribute("GateKeyApplied") then return false end
 if not state:GetAttribute("HasGateKey") then
  tell(player,"Notice","Find the shared key in Bilik Warden first.")
  return false
 end
 state:SetAttribute("GateKeyApplied",true)
 update()
 tell(player,"Notice",state:GetAttribute("GateUnlocked") and "Gate unlocked for the team." or "Key applied. Enter the gate code next.")
 return true
end
function Gate.OpenKeypad(player)
 if state:GetAttribute("GateCodeAccepted") or not Interaction.canUse(player,padAnchor,8) then return false end
 local operator=state:GetAttribute("KeypadOperator") or 0
 if operator==player.UserId then return true end
 if operator~=0 and operator~=player.UserId then
  tell(player,"Notice","A teammate is using the keypad.")
  return false
 end
 state:SetAttribute("KeypadOperator",player.UserId)
 tell(player,"Open","Enter code. Move away to cancel.")
 return true
end
function Gate.Submit(player,code)
 if state:GetAttribute("KeypadOperator")~=player.UserId then return false end
 if not Interaction.canUse(player,padAnchor,8) then Gate.Release(player);return false end
 if typeof(code)~="string" or not string.match(code,"^%d%d%d%d$") then
  tell(player,"Feedback","Enter exactly four digits.");return false
 end
 if os.clock()<(round:GetAttribute("KeypadRetryAt") or 0) then
  tell(player,"Feedback","Please wait briefly before retrying.");return false
 end
 if code~=Prep.GetCode() then
  round:SetAttribute("KeypadRetryAt",os.clock()+1.5)
  tell(player,"Wrong","Wrong code. Retry in 1.5 seconds.");return false
 end
 state:SetAttribute("GateCodeAccepted",true)
 update()
 Gate.Release(player)
 tell(player,"Notice",state:GetAttribute("GateUnlocked") and "Gate unlocked for the team." or "Code accepted. Apply the shared key to the lock.")
 return true
end
function Gate.Init()
 if connected then return end
 connected=true
 Gate.Reset()
 keyAnchor.ApplyKeyPrompt.Triggered:Connect(Gate.ApplyKey)
 padAnchor.KeypadPrompt.Triggered:Connect(Gate.OpenKeypad)
 remote.OnServerEvent:Connect(function(player,action,code,roundId)
  if roundId~=roundView:GetAttribute("RoundId") then return end
  -- Cancel bypasses rate limiting so an operator can always release promptly.
  if action=="Close" then Gate.Release(player);return end
  if action~="Submit" then return end
  local now=os.clock()
  if now-(lastRequest[player] or 0)<.15 then return end
  lastRequest[player]=now
  Gate.Submit(player,code)
 end)
 local function watch(player)
  player.CharacterRemoving:Connect(function() Gate.Release(player) end)
 end
 Players.PlayerAdded:Connect(watch)
 for _,player in Players:GetPlayers() do watch(player) end
 Players.PlayerRemoving:Connect(function(player)
  Gate.Release(player);lastRequest[player]=nil
 end)
 RunService.Heartbeat:Connect(function(dt)
  timer+=dt
  if timer<.1 then return end
  timer=0
  local id=state:GetAttribute("KeypadOperator") or 0
  if id==0 then return end
  local player=Players:GetPlayerByUserId(id)
  if not player or not Interaction.canUse(player,padAnchor,8) then Gate.Release() end
 end)
end
return Gate
