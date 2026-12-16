local loop = workspace:FindFirstChild("GB_CorridorLoop")
local legacy = workspace:FindFirstChild("M0_TestRoom")
local spawn = workspace:FindFirstChild("SpawnLocation")
local north = loop and loop:FindFirstChild("GB_Wall_OuterNorth")
assert(loop and legacy and spawn and north, "Expected existing map pieces are missing.")
assert(not workspace:FindFirstChild("GB_Dorm8") and not workspace:FindFirstChild("GB_GateApproach"), "Branches already exist.")
assert(north.Size == Vector3.new(74,12,1) and north.Position == Vector3.new(30,7,58.5) and #north:GetChildren()==0, "North wall changed.")
assert(spawn.Size == Vector3.new(12,1,12) and spawn.Position == Vector3.new(0,0.5,0), "Spawn changed.")
local storage = game:GetService("ServerStorage")
assert(not storage:FindFirstChild("GreyboxArchive"), "Inspect the existing archive before changing it.")
for _, item in legacy:GetDescendants() do
 assert(not item:IsA("LuaSourceContainer"), "Legacy room has code; inspect it before archiving.")
end
local lavender = Color3.fromRGB(190,182,207)
local green = Color3.fromRGB(168,191,171)
local gray = Color3.fromRGB(163,162,165)
local function part(parent,name,sx,sy,sz,x,y,z,color)
 local p=Instance.new("Part")
 p.Name=name
 p.Size=Vector3.new(sx,sy,sz)
 p.Position=Vector3.new(x,y,z)
 p.Anchored=true
 p.CanCollide=true
 p.Material=Enum.Material.SmoothPlastic
 p.Color=color
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=parent
 return p
end
local function sign(p,title,faces)
 for _, face in faces do
  local gui=Instance.new("SurfaceGui")
  gui.Name="Sign_"..face.Name
  gui.Face=face
  gui.CanvasSize=Vector2.new(600,220)
  gui.AlwaysOnTop=false
  gui.LightInfluence=0
  local text=Instance.new("TextLabel")
  text.Size=UDim2.fromScale(1,1)
  text.BackgroundColor3=Color3.fromRGB(35,40,45)
  text.TextColor3=Color3.new(1,1,1)
  text.Text=title
  text.TextScaled=true
  text.Font=Enum.Font.SourceSansBold
  text.Parent=gui
  gui.Parent=p
 end
end
local dorm=Instance.new("Model")
dorm.Name="GB_Dorm8"
for _, s in {
 {"Floor",32,1,32,0,0.5,-30},
 {"ConnectorFloor",12,1,8,0,0.5,-10},
 {"Wall_West",1,12,32,-16.5,7,-30},
 {"Wall_East",1,12,32,16.5,7,-30},
 {"Wall_South",34,12,1,0,7,-46.5},
 {"Door_JambWest",13,12,1,-10.5,7,-13.5},
 {"Door_JambEast",13,12,1,10.5,7,-13.5},
 {"ConnectorWall_West",1,12,8,-6.5,7,-10},
 {"ConnectorWall_East",1,12,8,6.5,7,-10},
} do part(dorm,s[1],s[2],s[3],s[4],s[5],s[6],s[7],lavender) end
local dormHeader=part(dorm,"Door_Lintel",8,4,1,0,11,-13.5,lavender)
sign(dormHeader,"DORM 8",{Enum.NormalId.Front,Enum.NormalId.Back})
local gate=Instance.new("Model")
gate.Name="GB_GateApproach"
for _, s in {
 {"EntranceThreshold",8,1,1,60,0.5,58.5},
 {"EntranceJamb_East",3,12,1,65.5,7,58.5},
 {"ConnectorFloor",12,1,16,60,0.5,67},
 {"ConnectorWall_West",1,12,16,53.5,7,67},
 {"ConnectorWall_East",1,12,16,66.5,7,67},
 {"RecessFloor",28,1,18,68,0.5,84},
 {"RecessWall_West",1,12,18,53.5,7,84},
 {"RecessWall_East",1,12,18,82.5,7,84},
 {"RecessWall_South",17,12,1,74.5,7,74.5},
 {"RecessWall_North",16,12,1,62,7,93.5},
 {"SightBreak",1,12,8,67.5,7,82},
} do part(gate,s[1],s[2],s[3],s[4],s[5],s[6],s[7],green) end
local approachHeader=part(gate,"Entrance_Lintel",8,4,1,60,11,58.5,green)
sign(approachHeader,"PINTU BELAKANG",{Enum.NormalId.Front,Enum.NormalId.Back})
part(gate,"Gate_Placeholder",12,10,1,76,6,93.5,Color3.fromRGB(90,100,95))
local gateHeader=part(gate,"Gate_Lintel",12,2,1,76,12,93.5,green)
sign(gateHeader,"PINTU BELAKANG",{Enum.NormalId.Front})
local keypad=part(gate,"Keypad_Placeholder",0.4,2,2,81.8,4.5,90,Color3.fromRGB(50,55,60))
sign(keypad,"KEYPAD",{Enum.NormalId.Left})
local archive=Instance.new("Folder")
archive.Name="GreyboxArchive"
archive.Parent=storage
legacy.Parent=archive
-- Replace the original spawn-pad floor before moving the spawn into the dorm.
part(loop,"GB_Floor_SouthwestJunction",12,1,12,0,0.5,0,gray)
north.Size=Vector3.new(63,12,1)
north.Position=Vector3.new(24.5,7,58.5)
dorm.Parent=workspace
gate.Parent=workspace
spawn.Position=Vector3.new(0,0.5,-34)
spawn.Size=Vector3.new(8,1,8)
spawn.Transparency=1
spawn.CanCollide=false
spawn.CanQuery=false
spawn.Anchored=true
spawn.Neutral=true
spawn.Enabled=true
for _, child in spawn:GetChildren() do
 if child:IsA("Decal") or child:IsA("Texture") then child.Transparency=1 end
end
return "Added Dorm 8 and recessed gate approach; legacy test room archived and spawn moved inside Dorm 8."


