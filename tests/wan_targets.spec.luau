-- Play server, two actual active clients. Uses server positioning to isolate targeting.
local Players=game.Players
local players=Players:GetPlayers();assert(#players==2,"Use two real clients")
table.sort(players,function(a,b)return a.UserId>b.UserId end)
local a,b=players[1],players[2]
local S=game.ServerScriptService.Services
local Wan=require(S.WanService)
local round=game.ReplicatedStorage.AsramaRound
for _,p in players do assert(require(S.RoundEligibility).active(p),"Both must be active") end
local wan=workspace.GB_Wan
local state=game.ServerStorage.AsramaWanState
local function move(p,pos) p.Character:PivotTo(CFrame.new(pos));p.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero end
local function untilTrue(callback,seconds,message)
 local stop=os.clock()+seconds
 repeat if callback()then return end;task.wait(.05)until os.clock()>stop
 error(message)
end
local ok,err=pcall(function()
 move(a,Vector3.new(45,4,52));move(b,Vector3.new(40,4,52));Wan.Reset()
 untilTrue(function()return wan:GetAttribute("State")=="Chase"end,5,"No pursuit")
 assert(wan:GetAttribute("TargetUserId")==a.UserId,"Simultaneous full spotting chooses nearest reachable")
 local root=wan.PrimaryPart
 move(b,root.Position+root.CFrame.LookVector*2.5);task.wait(.3)
 assert(wan:GetAttribute("TargetUserId")==a.UserId,"Visible target is retained despite closer teammate")
 state.Sight[tostring(b.UserId)]:SetAttribute("Progress",0)
 state.Sight[tostring(b.UserId)]:SetAttribute("SpottedAt",nil)
 move(a,Vector3.new(-19,4,26))
 task.wait(.35)
 assert(wan:GetAttribute("TargetUserId")~=b.UserId,"New target receives its warning")
 untilTrue(function()return wan:GetAttribute("TargetUserId")==b.UserId and wan:GetAttribute("State")=="Chase"end,4,"No switch after fresh warning")
 assert(require(S.RoundService).Transition(b,"Escaped",round:GetAttribute("RoundId")))
 task.wait(.3)
 assert(wan:GetAttribute("TargetUserId")~=b.UserId and not b:GetAttribute("WanChased"),"Escaped target must be released")
end)
move(a,Vector3.new(0,4,-34));Wan.Reset()
assert(ok,err)
return "PASS: real two-player tie/nearest, visible retention, new target warning, switch and escaped exclusion"
