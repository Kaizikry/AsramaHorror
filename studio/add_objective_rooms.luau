local loop = workspace:FindFirstChild("GB_CorridorLoop")
assert(loop, "Corridor loop is missing.")
assert(not workspace:FindFirstChild("GB_BilikPrep") and not workspace:FindFirstChild("GB_BilikWarden"), "Rooms already exist; inspect before rebuilding.")
local westSouth = loop:FindFirstChild("GB_Wall_OuterWest_SouthCorner")
local westNorth = loop:FindFirstChild("GB_Wall_OuterWest_NorthCorner")
local east = loop:FindFirstChild("GB_Wall_OuterEast")
for _, check in {
 {westSouth, Vector3.new(1,12,12), Vector3.new(-6.5,7,0)},
 {westNorth, Vector3.new(1,12,12), Vector3.new(-6.5,7,52)},
 {east, Vector3.new(1,12,64), Vector3.new(66.5,7,26)},
} do
 local part = check[1]
 assert(part and part:IsA("Part") and part.Size == check[2] and part.Position == check[3] and #part:GetChildren() == 0, "An entrance wall changed; inspect first.")
end
local function part(parent, name, size, position, color)
 local p = Instance.new("Part")
 p.Name, p.Size, p.Position = name, size, position
 p.Anchored, p.CanCollide = true, true
 p.Material = Enum.Material.SmoothPlastic
 p.Color = color
 p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
 p.Parent = parent
 return p
end
local function label(header, title)
 for _, face in {Enum.NormalId.Left, Enum.NormalId.Right} do
  local gui = Instance.new("SurfaceGui")
  gui.Name = "RoomSign_" .. face.Name
  gui.Face = face
  gui.CanvasSize = Vector2.new(600,220)
  gui.AlwaysOnTop = false
  gui.LightInfluence = 0
  local text = Instance.new("TextLabel")
  text.Size = UDim2.fromScale(1,1)
  text.BackgroundColor3 = Color3.fromRGB(35,40,45)
  text.TextColor3 = Color3.fromRGB(255,255,255)
  text.Text = title
  text.TextScaled = true
  text.Font = Enum.Font.SourceSansBold
  text.Parent = gui
  gui.Parent = header
 end
end
local rooms = {}
for _, config in {
 {"GB_BilikPrep", "BILIK PREP", -19, -31.5, -6.5, Color3.fromRGB(170,198,210)},
 {"GB_BilikWarden", "BILIK WARDEN", 79, 91.5, 66.5, Color3.fromRGB(210,192,158)},
} do
 local model = Instance.new("Model")
 model.Name = config[1]
 local cx, outerX, doorX, color = config[3], config[4], config[5], config[6]
 part(model,"Floor",Vector3.new(24,1,64),Vector3.new(cx,0.5,26),color)
 part(model,"Wall_Outer",Vector3.new(1,12,64),Vector3.new(outerX,7,26),color)
 part(model,"Wall_South",Vector3.new(26,12,1),Vector3.new(cx,7,-6.5),color)
 part(model,"Wall_North",Vector3.new(26,12,1),Vector3.new(cx,7,58.5),color)
 for i, z in {0,52} do
  local id = i == 1 and "A" or "B"
  part(model,"Door_"..id.."_Threshold",Vector3.new(1,1,8),Vector3.new(doorX,0.5,z),color)
  part(model,"Door_"..id.."_JambSouth",Vector3.new(1,12,2),Vector3.new(doorX,7,z-5),color)
  part(model,"Door_"..id.."_JambNorth",Vector3.new(1,12,2),Vector3.new(doorX,7,z+5),color)
  local head = part(model,"Door_"..id.."_Lintel",Vector3.new(1,4,8),Vector3.new(doorX,11,z),color)
  label(head,config[2].."\nPintu "..id)
 end
 table.insert(rooms,model)
end
-- Replace only the inspected solid walls where the four openings are needed.
westSouth:Destroy()
westNorth:Destroy()
east.Size = Vector3.new(1,12,40)
for _, model in rooms do model.Parent = workspace end
return "Created Bilik Prep and Bilik Warden: each 24x64 studs, two 8-wide by 8-high labeled entrances and level thresholds."
