-- Play server integration; moves the real player to test scenes, then restores Dorm 8.
local p=assert(game.Players:GetPlayers()[1]);assert(p.Character and p.Character:GetAttribute("MovementReady"),"Wait for movement readiness")
local Services=game.ServerScriptService.Services
local Wan=require(Services.WanService)
local Vision=require(Services.WanVision)
local wan=workspace.GB_Wan
local state=game.ServerStorage.AsramaWanState
local wasAnchored=p.Character.HumanoidRootPart.Anchored
p.Character.HumanoidRootPart.Anchored=true
local function move(position)
 p.Character:PivotTo(CFrame.new(position));p.Character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
end
local function waitFor(predicate,seconds,message)
 local deadline=os.clock()+seconds
 repeat if predicate() then return end;task.wait(.05) until os.clock()>deadline
 error(message.."; state="..tostring(wan:GetAttribute("State"))..", target="..tostring(wan:GetAttribute("TargetUserId"))..", visible="..tostring(Vision.canSee(p)))
end
local ok,err=pcall(function()
 move(Vector3.new(40,4,52));Wan.Reset()
 task.wait(.45)
 assert((p:GetAttribute("WanSpotting") or 0)>0,"Readable warning begins")
 assert(wan:GetAttribute("State")~="Chase","No instant fresh chase")
 waitFor(function() return wan:GetAttribute("State")=="Chase" end,4,"Visible player was not acquired")
 assert(wan:GetAttribute("TargetUserId")==p.UserId)
 waitFor(function()return p:GetAttribute("WanClose")==true end,4,"Wan did not approach")
 assert(p.Character.Humanoid.Health>0,"No capture penalty in this checkpoint")
 assert((state.Sight[tostring(p.UserId)]:GetAttribute("ClosePasses") or 0)>=1,"Close encounter logged")
 move(Vector3.new(-19,4,26));assert(not Vision.canSee(p),"Fixture must be hidden")
 waitFor(function()return wan:GetAttribute("State")~="Chase"end,1,"Chase did not lose sight")
 local last=state:GetAttribute("LastSeen")
 assert(last and (last-Vector3.new(40,4,52)).Magnitude<3)
 move(Vector3.new(-19,4,12));task.wait(.4)
 assert(state:GetAttribute("LastSeen")==last,"Hidden movement must not update last-seen position")
 waitFor(function()return wan:GetAttribute("State")=="Search"end,13,"No local search after investigation")
 local origin=state:GetAttribute("SearchOrigin")
 assert(origin==last,"Search is anchored to observation")
 -- Put the same target back in front; reacquisition bypasses a fresh warning.
 local root=wan.PrimaryPart
 move(root.Position+root.CFrame.LookVector*8)
 assert(Vision.canSee(p),"Reacquisition fixture must be visible")
 state.Sight[tostring(p.UserId)]:SetAttribute("Progress",0)
 waitFor(function()return wan:GetAttribute("State")=="Chase"end,.7,"Prior target should be reacquired immediately")
 move(Vector3.new(-19,4,12))
 waitFor(function()return wan:GetAttribute("State")=="Search"end,14,"No second search")
 waitFor(function()return wan:GetAttribute("State")=="Patrol"end,12,"Search did not expire")
 wan:SetAttribute("TargetUserId",987654321)
 wan:SetAttribute("State","Chase")
 Wan.StepSight(.1)
 assert(wan:GetAttribute("TargetUserId")==0,"Departed/orphaned target is released")
end)
move(Vector3.new(0,4,-34));Wan.Reset()
p.Character.HumanoidRootPart.Anchored=wasAnchored
assert(ok,err)
return "PASS: warning, pursuit, close log, loss of sight, frozen last seen, search, immediate reacquisition and patrol return"
