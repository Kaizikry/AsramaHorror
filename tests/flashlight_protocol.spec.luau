local Protocol=require(game.ReplicatedStorage.AsramaFlashlight.Protocol)
assert(Protocol.decode(false)==false,"Stop request rejected")
assert(Protocol.decode("on",Vector3.zAxis)==nil,"Non-boolean state accepted")
assert(Protocol.decode(true,nil)==nil,"Missing aim accepted")
assert(Protocol.decode(true,Vector3.zero)==nil,"Zero aim accepted")
assert(Protocol.decode(true,Vector3.new(10,0,0))==nil,"Unbounded aim accepted")
assert(Protocol.decode(true,Vector3.new(0/0,0,0))==nil,"NaN aim accepted")
assert(Protocol.decode(true,Vector3.new(math.huge,0,0))==nil,"Infinite aim accepted")
local on,direction=Protocol.decode(true,Vector3.new(0,0,-1.05))
assert(on and math.abs(direction.Magnitude-1)<0.0001,"Valid aim not normalized")
for _,dir in {Vector3.yAxis,-Vector3.yAxis,Vector3.xAxis} do assert(Protocol.decode(true,dir)==true,"Vertical or side aim rejected") end
return "Passed: on/off, malformed state/aim, zero/large/NaN/infinite vectors, normalization and vertical aim."

