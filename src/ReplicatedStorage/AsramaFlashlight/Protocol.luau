local Protocol={}
function Protocol.decode(enabled,direction)
 if typeof(enabled)~="boolean" then return nil end
 if not enabled then return false end
 if typeof(direction)~="Vector3" then return nil end
 for _,n in {direction.X,direction.Y,direction.Z} do
  if n~=n or math.abs(n)>1.1 then return nil end
 end
 local length=direction.Magnitude
 if length<0.9 or length>1.1 then return nil end
 return true,direction.Unit
end
return Protocol

