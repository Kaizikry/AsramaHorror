local Players=game:GetService("Players")
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local Config=require(script.Parent.CaptureConfig)
local Round=require(script.Parent.RoundService)
local Eligibility=require(script.Parent.RoundEligibility)
local Vision=require(script.Parent.WanVision)
local Locker=require(script.Parent.LockerService)
local Capture={}

-- Server-only entry point. No client remote can award a capture or choose its victim.
local function capture(player,roundId,locker)
 if roundId~=round:GetAttribute("RoundId") or not Eligibility.participating(player) then return false end
 local record=Eligibility.record(player)
 local time=workspace:GetServerTimeNow()
 if (record:GetAttribute("ProtectedUntil") or 0)>time then return false end
 local count=record:GetAttribute("Catches") or 0
 if count>=Config.MaxCatches then return false end
 local wan=workspace:FindFirstChild("GB_Wan")
 local character=player.Character
 local root=character and character:FindFirstChild("HumanoidRootPart")
 local human=character and character:FindFirstChildOfClass("Humanoid")
 if not wan or not root or not human or human.Health<=0 then return false end
 if locker then
  if not Locker.Catchable(player,locker) then return false end
  Locker.Release(player,true)
 else
  if not Eligibility.active(player) or wan:GetAttribute("State")~="Chase" or wan:GetAttribute("TargetUserId")~=player.UserId then return false end
  local distance=(wan.PrimaryPart.Position-root.Position).Magnitude
  if distance~=distance or distance>Config.CatchDistance or not Vision.canSee(player) then return false end
 end
 -- Claim synchronously before scheduling any work: duplicate contacts see Recovering/Eliminated.
 count+=1
 local generation=(record:GetAttribute("RecoveryGeneration") or 0)+1
 record:SetAttribute("Catches",count)
 record:SetAttribute("RecoveryGeneration",generation)
 record:SetAttribute("ProtectedUntil",0)
 record:SetAttribute("RecoveryError",nil)
 if count>=Config.MaxCatches then
  record:SetAttribute("RecoveryReason",nil);record:SetAttribute("RecoveryUntil",0)
  Round.Transition(player,"Eliminated",roundId)
  -- Remove a frozen eliminated body from the gate/route without respawning it into play.
  character:PivotTo(workspace.SpawnLocation.CFrame*CFrame.new((player.UserId%3-1)*2,4,0))
  root.AssemblyLinearVelocity=Vector3.zero
  return true
 end
 record:SetAttribute("RecoveryReason","Capture")
 record:SetAttribute("RecoveryUntil",time+Config.RecoverySeconds)
 Round.Transition(player,"Recovering",roundId)
 task.delay(Config.RecoverySeconds,function()
  if player.Parent~=Players or round:GetAttribute("RoundId")~=roundId or round:GetAttribute("Phase")~="Playing" then return end
  if Eligibility.record(player)~=record or record:GetAttribute("Status")~="Recovering" or record:GetAttribute("RecoveryGeneration")~=generation then return end
  -- A normal CharacterAdded already owns recovery if Reset Character replaced this body.
  if player.Character~=character then return end
  local ok,err=pcall(function() player:LoadCharacterAsync() end)
  if not ok and Eligibility.record(player)==record and record:GetAttribute("Status")=="Recovering" then
   record:SetAttribute("RecoveryError","Character loading failed. Use Reset Character to retry.")
   warn("Asrama capture recovery: "..tostring(err))
  end
 end)
 return true
end
function Capture.TryCapture(player,roundId) return capture(player,roundId,nil) end
-- Only a witnessed, reached, still-matching locker entry can bypass normal body sight.
function Capture.TryCaptureLocker(player,locker,roundId)
 if typeof(locker)~="Instance" then return false end
 return capture(player,roundId,locker)
end
return Capture
