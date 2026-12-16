local Headroom=require(game.ReplicatedStorage.AsramaMovement.Headroom)
local fixture=Instance.new("Model")
fixture.Name="TemporaryHeadroomVerification"
local character=Instance.new("Model")
character.Parent=fixture
local function part(parent,name,size,position)
 local p=Instance.new("Part")
 p.Name,p.Size,p.Position=name,size,position
 p.Anchored=true
 p.Parent=parent
 return p
end
part(character,"HumanoidRootPart",Vector3.new(2,2,1),Vector3.new(400,3,0))
part(character,"Head",Vector3.new(2,1,1),Vector3.new(400,4.5,0))
character:SetAttribute("StandingHeight",5)
fixture.Parent=workspace
local ok,message=pcall(function()
 assert(math.abs(Headroom.measure(character)-5)<0.01,"Incorrect standing height measurement")
 assert(Headroom.canStand(character),"Open space or own body incorrectly blocks standing")
 local roof=part(fixture,"Roof",Vector3.new(8,0.5,8),Vector3.new(400,3.75,0))
 assert(not Headroom.canStand(character),"Low solid ceiling allowed standing")
 roof.CanCollide=false
 assert(Headroom.canStand(character),"Noncolliding decoration blocked standing")
 character.HumanoidRootPart:Destroy()
 assert(not Headroom.canStand(character),"Missing body allowed standing")
end)
fixture:Destroy()
assert(ok,message)
return "Passed: height measurement, open space, own-body exclusion, low ceiling, noncolliding decoration and missing body."

