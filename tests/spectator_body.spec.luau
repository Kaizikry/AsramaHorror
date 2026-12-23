-- Developer-only Play server probe with two real clients. Uses lifecycle fixtures.
local R=require(game.ServerScriptService.Services.RoundService)
local r=game.ReplicatedStorage.AsramaRound
local players=game.Players:GetPlayers();assert(#players==2,"Two actual clients required")
table.sort(players,function(a,b)return a.UserId>b.UserId end)
local a,b=players[1],players[2]
local function record(p)return r.Members[tostring(p.UserId)]end
local function fresh()
 if r:GetAttribute("Phase")=="Playing" then
  for _,p in players do R.Transition(p,"Eliminated",r:GetAttribute("RoundId")) end
 end
 assert(R.Start(r:GetAttribute("RoundId")))
 local deadline=os.clock()+30
 repeat
  task.wait(.1)
  local ready=0
  for _,p in players do
   local m=record(p)
   if m then
    m:SetAttribute("ProtectedUntil",workspace:GetServerTimeNow()+300)
    if m:GetAttribute("Status")=="Active" and p.Character:GetAttribute("MovementReady") then ready+=1 end
   end
  end
 until ready==2 or os.clock()>deadline
 for _,p in players do assert(record(p):GetAttribute("Status")=="Active" and p.Character:GetAttribute("MovementReady")) end
end
local function concealed(character)
 assert(character:GetAttribute("AsramaSpectatorBody")==true)
 for _,part in character:GetDescendants() do
  if part:IsA("BasePart") then
   assert(part.Transparency==1 and not part.CanTouch and not part.CanQuery and part.CollisionGroup=="AsramaSpectators",part:GetFullName())
   for _,group in workspace:GetRegisteredCollisionGroups() do
    assert(not workspace:CollisionGroupsAreCollidable(part.CollisionGroup,group.name),"Spectator collision filter")
   end
  elseif part:IsA("Decal") or part:IsA("Texture") then assert(part.Transparency==1)
  elseif part:IsA("Humanoid") then assert(part.DisplayDistanceType==Enum.HumanoidDisplayDistanceType.None) end
 end
 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Include;params.FilterDescendantsInstances={character}
 assert(not workspace:Raycast(character.Head.Position+Vector3.new(0,0,5),Vector3.new(0,0,-10),params),"Spectator cannot block a query")
end
fresh()
local id=r:GetAttribute("RoundId")
local survivor=b.Character
local headAlpha=survivor.Head.Transparency
assert(R.Transition(a,"Eliminated",id));concealed(a.Character)
assert(r:GetAttribute("Phase")=="Playing" and record(b):GetAttribute("Status")=="Active")
assert(b.Character==survivor and survivor.Head.Transparency==headAlpha and not survivor:GetAttribute("AsramaSpectatorBody"))
local late=Instance.new("Part");late.Name="LateSpectatorAccessory";late.Parent=a.Character
task.wait();assert(late.Transparency==1 and not late.CanCollide);late:Destroy()
-- Core Reset Character/late character load must not expose a terminal member again.
a:LoadCharacterAsync();task.wait(.5);concealed(a.Character)
assert(record(a):GetAttribute("Status")=="Eliminated")
assert(R.Transition(b,"Escaped",id));concealed(b.Character)
assert(r:GetAttribute("Phase")=="Results" and r:GetAttribute("EscapedCount")==1 and r:GetAttribute("TeamSuccess"))
fresh()
for _,p in players do
 assert(record(p):GetAttribute("Catches")==0)
 assert(not p.Character:GetAttribute("AsramaSpectatorBody") and p.Character.Head.Transparency==0)
 assert(p.Character.Humanoid.DisplayDistanceType~=Enum.HumanoidDisplayDistanceType.None)
end
return "PASS: terminal bodies/nameplates/collision hidden, survivor unchanged, late parts and terminal reload concealed, mixed bookkeeping retained, fresh visible bodies restored"
