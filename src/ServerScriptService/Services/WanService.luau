local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local Pathfinding=game:GetService("PathfindingService")
local round=game:GetService("ReplicatedStorage"):WaitForChild("AsramaRound")
local state=game:GetService("ServerStorage"):WaitForChild("AsramaWanState")
local wan=workspace:WaitForChild("GB_Wan")
local route=workspace:WaitForChild("GB_WanPatrol")
local Config=require(script.Parent.WanConfig)
local Vision=require(script.Parent.WanVision)
local Eligibility=require(script.Parent.RoundEligibility)
local Capture=require(script.Parent.CaptureService)
local CaptureConfig=require(script.Parent.CaptureConfig)
local Locker=require(script.Parent.LockerService)
local Wan={}
local connected=false
local searchOffsets={Vector3.new(5,0,0),Vector3.new(0,0,5),Vector3.new(-5,0,0),Vector3.new(0,0,-5)}

local function now() return workspace:GetServerTimeNow() end
local function sightRecord(player)
 local name=tostring(player.UserId)
 local record=state.Sight:FindFirstChild(name)
 if not record then record=Instance.new("Folder");record.Name=name;record:SetAttribute("Progress",0);record.Parent=state.Sight end
 return record
end
local function invalidate()
 state:SetAttribute("PathEpoch",(state:GetAttribute("PathEpoch") or 0)+1)
 state:SetAttribute("PathBusy",false)
 state:SetAttribute("WaypointIndex",1)
 state:SetAttribute("Avoiding",false)
 state.Waypoints:ClearAllChildren()
 state:SetAttribute("Goal",nil)
end
local function mode(value)
 if wan:GetAttribute("State")==value then return end
 wan:SetAttribute("State",value)
 state:SetAttribute("ModeStartedAt",now())
 state:SetAttribute("LastPlanAt",0)
 invalidate()
end
local function clearFeedback()
 for _,p in Players:GetPlayers() do
  p:SetAttribute("WanSpotting",0);p:SetAttribute("WanChased",false);p:SetAttribute("WanClose",false)
 end
end
function Wan.Reset()
 invalidate();state.Sight:ClearAllChildren();clearFeedback()
 wan:PivotTo(wan:GetAttribute("Home"))
 wan:SetAttribute("State",round:GetAttribute("Phase")=="Playing" and "Patrol" or "Idle")
 wan:SetAttribute("TargetUserId",0)
 state:SetAttribute("RoundId",round:GetAttribute("RoundId"))
 state:SetAttribute("PatrolIndex",2);state:SetAttribute("SearchIndex",0)
 state:SetAttribute("LastSeen",nil);state:SetAttribute("SearchOrigin",nil)
 state:SetAttribute("ResumeState","Patrol")
 state:SetAttribute("SearchUntil",0);state:SetAttribute("LastPlanAt",0)
 state:SetAttribute("LastPathStatus","")
 state:SetAttribute("CheckedLocker",nil)
end

-- Computations may yield; every result is guarded by attempt and path generation.
local function plan(goal,candidate)
 local time=now()
 if state:GetAttribute("Avoiding") or state:GetAttribute("PathBusy") or time-(state:GetAttribute("LastPlanAt") or 0)<Config.RepathSeconds then return end
 state:SetAttribute("LastPlanAt",time);state:SetAttribute("PathBusy",true)
 local epoch=state:GetAttribute("PathEpoch")
 local roundId=round:GetAttribute("RoundId")
 local start=wan.PrimaryPart.Position
 task.spawn(function()
  local path=Pathfinding:CreatePath({AgentRadius=Config.AgentRadius,AgentHeight=Config.AgentHeight,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=3})
  local ok=pcall(function() path:ComputeAsync(start,goal) end)
  if state:GetAttribute("PathEpoch")~=epoch or round:GetAttribute("RoundId")~=roundId or round:GetAttribute("Phase")~="Playing" then path:Destroy();return end
  state:SetAttribute("PathBusy",false)
  local success=ok and path.Status==Enum.PathStatus.Success
  state:SetAttribute("LastPathStatus",success and "Success" or "NoPath")
  if not success then
   if candidate and candidate.Parent==Players then sightRecord(candidate):SetAttribute("UnreachableUntil",time+1) end
   path:Destroy();return
  end
  if candidate then
   if not Vision.canSee(candidate) then path:Destroy();return end
   mode("Chase");wan:SetAttribute("TargetUserId",candidate.UserId)
   state:SetAttribute("LastSeen",candidate.Character.HumanoidRootPart.Position)
   state:SetAttribute("SearchUntil",0)
  end
  state.Waypoints:ClearAllChildren()
  for i,waypoint in path:GetWaypoints() do
   local v=Instance.new("Vector3Value");v.Name=tostring(i);v.Value=waypoint.Position+Vector3.new(0,Config.RootHeight,0);v.Parent=state.Waypoints
  end
  state:SetAttribute("WaypointIndex",2)
  state:SetAttribute("Goal",goal)
  path:Destroy()
 end)
end
local function arrived(goal)
 return (Vector3.new(goal.X,0,goal.Z)-Vector3.new(wan.PrimaryPart.Position.X,0,wan.PrimaryPart.Position.Z)).Magnitude<=Config.ArrivalDistance
end
local function travel(goal)
 local old=state:GetAttribute("Goal")
 if not old or (old-goal).Magnitude>3 or #state.Waypoints:GetChildren()==0 then plan(goal) end
end
local function beginSearch()
 mode("Search")
 state:SetAttribute("SearchOrigin",state:GetAttribute("LastSeen"))
 state:SetAttribute("SearchUntil",now()+Config.SearchSeconds)
 state:SetAttribute("SearchIndex",0)
end

function Wan.StepSight(dt)
 if round:GetAttribute("Phase")~="Playing" then return end
 local time=now()
 local targetId=wan:GetAttribute("TargetUserId") or 0
 local target=Players:GetPlayerByUserId(targetId)
 if targetId~=0 and (not target or not Eligibility.active(target)) then
  wan:SetAttribute("TargetUserId",0);target=nil
  if wan:GetAttribute("State")=="Chase" then mode("Investigate") end
 end
 local visibleTarget=target and Vision.canSee(target)
 local candidate,candidateAt,candidateDistance,noticing,noticingProgress,noticingDistance
 for _,p in Players:GetPlayers() do
  local record=sightRecord(p)
  local visible=Vision.canSee(p)
  local progress=visible and math.min(1,(record:GetAttribute("Progress") or 0)+dt/Config.SpotSeconds) or 0
  record:SetAttribute("Progress",progress)
  if progress<1 then record:SetAttribute("SpottedAt",nil)
  elseif not record:GetAttribute("SpottedAt") then record:SetAttribute("SpottedAt",time) end
  p:SetAttribute("WanSpotting",progress)
  p:SetAttribute("WanClose",false)
  if visible then
   local distance=(p.Character.HumanoidRootPart.Position-wan.PrimaryPart.Position).Magnitude
   if not noticing or progress>noticingProgress or (progress==noticingProgress and distance<noticingDistance) then
    noticing=p;noticingProgress=progress;noticingDistance=distance
   end
  end
  if visible and progress>=1 and (record:GetAttribute("UnreachableUntil") or 0)<=time then
   local spottedAt=record:GetAttribute("SpottedAt")
   local distance=(p.Character.HumanoidRootPart.Position-wan.PrimaryPart.Position).Magnitude
   if not candidate or spottedAt<candidateAt or (spottedAt==candidateAt and distance<candidateDistance) then
    candidate=p;candidateAt=spottedAt;candidateDistance=distance
   end
  end
 end
 if not visibleTarget and noticing then
  local current=wan:GetAttribute("State")
  if current~="Spotting" then
   state:SetAttribute("ResumeState",current=="Chase" and "Investigate" or current)
   mode("Spotting")
  end
  local position=wan.PrimaryPart.Position
  local aim=noticing.Character.HumanoidRootPart.Position
  local delta=Vector3.new(aim.X-position.X,0,aim.Z-position.Z)
  if delta.Magnitude>.01 then wan:PivotTo(CFrame.lookAt(position,position+delta)) end
 elseif wan:GetAttribute("State")=="Spotting" and not visibleTarget then
  mode(state:GetAttribute("ResumeState") or "Patrol")
 end
 if visibleTarget then
  -- Retain visible target; reacquisition of this target needs no new warning.
  if wan:GetAttribute("State")~="Chase" then mode("Chase") end
  local position=target.Character.HumanoidRootPart.Position
  state:SetAttribute("LastSeen",position)
  if (position-wan.PrimaryPart.Position).Magnitude<=CaptureConfig.CatchDistance then
   target:SetAttribute("WanClose",true)
   if Capture.TryCapture(target,round:GetAttribute("RoundId")) then
    wan:SetAttribute("TargetUserId",0)
    target:SetAttribute("WanChased",false);target:SetAttribute("WanSpotting",0);target:SetAttribute("WanClose",false)
    local record=state.Sight:FindFirstChild(tostring(target.UserId))
    if record then record:SetAttribute("Progress",0);record:SetAttribute("SpottedAt",nil) end
    state:SetAttribute("LastSeen",nil);state:SetAttribute("SearchOrigin",nil);state:SetAttribute("SearchUntil",0)
    if round:GetAttribute("Phase")=="Playing" then state:SetAttribute("PatrolIndex",1);mode("Patrol") end
    return
   end
  end
 elseif candidate then
  plan(candidate.Character.HumanoidRootPart.Position,candidate)
 elseif wan:GetAttribute("State")=="Chase" then
  mode("Investigate")
 end
 local current=wan:GetAttribute("State")
 for _,p in Players:GetPlayers() do p:SetAttribute("WanChased",current=="Chase" and p.UserId==wan:GetAttribute("TargetUserId")) end
 -- Remember an observed entry, never poll a hidden body's position or inspect random lockers.
 if not visibleTarget and not candidate and not noticing then
  local locker=Locker.NextWitness()
  if locker then
   mode("CheckLocker")
   if state:GetAttribute("CheckedLocker")~=locker.Name then
    invalidate();state:SetAttribute("CheckedLocker",locker.Name);state:SetAttribute("ModeStartedAt",time)
   end
   local goal=locker:GetAttribute("ExitCFrame").Position
   if Locker.AtCheck(locker) then
    local occupant=Players:GetPlayerByUserId(locker:GetAttribute("Occupant") or 0)
    local caught=occupant and Capture.TryCaptureLocker(occupant,locker,round:GetAttribute("RoundId"))
    Locker.ClearWitness(locker);state:SetAttribute("CheckedLocker",nil)
    wan:SetAttribute("TargetUserId",0)
    if caught then
     state:SetAttribute("LastSeen",nil);state:SetAttribute("PatrolIndex",1);mode("Patrol")
    else state:SetAttribute("LastSeen",goal);beginSearch() end
   elseif time-(state:GetAttribute("ModeStartedAt") or time)>Config.InvestigateSeconds then
    Locker.ClearWitness(locker);state:SetAttribute("CheckedLocker",nil)
    state:SetAttribute("LastSeen",goal);beginSearch()
   else travel(goal) end
   return
  elseif current=="CheckLocker" then state:SetAttribute("CheckedLocker",nil);beginSearch();return end
 end
 if current=="Patrol" then
  local index=state:GetAttribute("PatrolIndex") or 1
  local point=route:FindFirstChild(tostring(index))
  if not point then state:SetAttribute("PatrolIndex",1);return end
  if arrived(point.Value) then index=index%#route:GetChildren()+1;state:SetAttribute("PatrolIndex",index);point=route[tostring(index)] end
  travel(point.Value)
 elseif current=="Chase" or current=="Investigate" then
  local last=state:GetAttribute("LastSeen")
  if not last then wan:SetAttribute("TargetUserId",0);mode("Patrol");return end
  if current=="Investigate" and (arrived(last) or time-(state:GetAttribute("ModeStartedAt") or time)>Config.InvestigateSeconds) then beginSearch()
  elseif not target or not target:GetAttribute("WanClose") then travel(last) end
 elseif current=="Search" then
  if time>=(state:GetAttribute("SearchUntil") or 0) then
   wan:SetAttribute("TargetUserId",0);mode("Patrol");return
  end
  local origin=state:GetAttribute("SearchOrigin")
  if not origin then mode("Patrol");return end
  local old=state:GetAttribute("Goal")
  if not old or arrived(old) or (state:GetAttribute("LastPathStatus")=="NoPath" and not state:GetAttribute("PathBusy")) then
   local index=(state:GetAttribute("SearchIndex") or 0)%#searchOffsets+1
   state:SetAttribute("SearchIndex",index)
   travel(origin+searchOffsets[index])
  end
 end
end

local function move(dt)
 local current=wan:GetAttribute("State")
 if current=="Idle" or current=="Spotting" then return end
 local index=state:GetAttribute("WaypointIndex") or 1
 local waypoint=state.Waypoints:FindFirstChild(tostring(index))
 if not waypoint then
  if current=="Search" then wan:PivotTo(wan:GetPivot()*CFrame.Angles(0,dt*.8,0)) end
  return
 end
 local target=Players:GetPlayerByUserId(wan:GetAttribute("TargetUserId") or 0)
 if current=="Chase" and target and target:GetAttribute("WanClose") then return end
 local position=wan.PrimaryPart.Position
 local delta=Vector3.new(waypoint.Value.X-position.X,0,waypoint.Value.Z-position.Z)
 if delta.Magnitude<.65 then
  if state:GetAttribute("Avoiding") then invalidate() else state:SetAttribute("WaypointIndex",index+1) end
  return
 end
 local speed=Config.PatrolSpeed
 if current=="Chase" then speed=Config.ChaseSpeed
 elseif current=="Search" then speed=Config.SearchSpeed end
 local step=delta.Unit*math.min(delta.Magnitude,speed*math.min(dt,.1))
 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude
 local excluded={wan};for _,p in Players:GetPlayers() do if p.Character then table.insert(excluded,p.Character) end end
 params.FilterDescendantsInstances=excluded;params.RespectCanCollide=true
 if workspace:Blockcast(CFrame.new(position),Vector3.new(3,5.5,2.5),step,params) then
  -- Navmesh corner smoothing can graze cover: take a checked side step, then replan.
  local side=Vector3.new(-delta.Unit.Z,0,delta.Unit.X)*3
  for _,offset in {side,-side} do
   local floor=workspace:Raycast(position+offset,Vector3.new(0,-5,0),params)
   if floor and floor.Normal.Y>.9 and not workspace:Blockcast(CFrame.new(position),Vector3.new(3,5.5,2.5),offset,params) then
    invalidate();state:SetAttribute("Avoiding",true)
    local v=Instance.new("Vector3Value");v.Name="1";v.Value=position+offset;v.Parent=state.Waypoints
    return
   end
  end
  state.Waypoints:ClearAllChildren();return
 end
 wan:PivotTo(CFrame.lookAt(position+step,position+step+delta.Unit))
end
function Wan.Init()
 if connected then return end
 connected=true;Wan.Reset()
 round:GetAttributeChangedSignal("RoundId"):Connect(Wan.Reset)
 round:GetAttributeChangedSignal("Phase"):Connect(function()
  if round:GetAttribute("Phase")~="Playing" then Wan.Reset()
  elseif wan:GetAttribute("State")=="Idle" then mode("Patrol") end
 end)
 Players.PlayerRemoving:Connect(function(p) local r=state.Sight:FindFirstChild(tostring(p.UserId));if r then r:Destroy() end end)
 local accumulator=0
 RunService.Heartbeat:Connect(function(dt)
  if round:GetAttribute("Phase")~="Playing" then return end
  move(dt);accumulator+=dt
  if accumulator>=.1 then local elapsed=math.min(accumulator,.25);accumulator=0;Wan.StepSight(elapsed) end
 end)
end
return Wan
