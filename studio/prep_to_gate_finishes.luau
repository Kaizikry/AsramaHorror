-- Studio Edit pass for the Pintu B route to the back gate.
local loop = workspace.GB_CorridorLoop
local gate = workspace.GB_GateApproach
local lamps = workspace.GB_NightLighting
local prep = workspace.GB_BilikPrep
assert(prep:FindFirstChild("PrepFinishes"), "Install the Bilik Prep finishes first")
if gate:FindFirstChild("RouteFinishes") then return "Route finishes already installed" end

local finishes = Instance.new("Model")
finishes.Name = "RouteFinishes"
local rgb, v = Color3.fromRGB, Vector3.new
local plaster, concrete = prep.Wall_Outer.Color, prep.Floor.Color
local enamel, metal = prep.PrepFinishes.OuterLowerWall.Color, prep.Door_B_Lintel.Color
local function skin(part, material, color)
    part.Material, part.Color = material, color
end
local function trim(name, size, position, material, color)
    local p = Instance.new("Part")
    p.Name, p.Size, p.Position = name, size, position
    p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
    p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
    skin(p, material, color)
    p.Parent = finishes
    return p
end

for _, floor in {loop.GB_Floor_North, gate.EntranceThreshold, gate.ConnectorFloor, gate.RecessFloor} do
    skin(floor, Enum.Material.Concrete, concrete)
end
for _, wall in {loop.GB_Wall_OuterNorth, loop.GB_Wall_CourtyardNorth, gate.ConnectorWall_West,
    gate.ConnectorWall_East, gate.RecessWall_West, gate.RecessWall_East, gate.RecessWall_North,
    gate.RecessWall_South, gate.SightBreak} do
    skin(wall, Enum.Material.Plaster, plaster)
end
for _, frame in {gate.Entrance_Lintel, gate.EntranceJamb_East, gate.Gate_Lintel, gate.Keypad_Placeholder} do
    skin(frame, Enum.Material.Metal, metal)
end
skin(gate.Gate_Placeholder, Enum.Material.DiamondPlate, rgb(82,94,91))

-- The painted sections follow the solid walls, stopping at the existing openings.
for _, section in {
    {"NorthOuter",v(63,3.2,.06),v(24.5,2.6,57.97)},
    {"NorthInner",v(48,3.2,.06),v(30,2.6,46.03)},
    {"ConnectorWest",v(.06,3.2,16),v(54.03,2.6,67)},
    {"ConnectorEast",v(.06,3.2,16),v(65.97,2.6,67)},
    {"RecessWest",v(.06,3.2,18),v(54.03,2.6,84)},
    {"RecessEast",v(.06,3.2,18),v(81.97,2.6,84)},
    {"RecessSouth",v(17,3.2,.06),v(74.5,2.6,75.03)},
    {"RecessNorth",v(16,3.2,.06),v(62,2.6,92.97)}
} do
    trim(section[1], section[2], section[3], Enum.Material.SmoothPlastic, enamel)
end

-- Reuse the original lights at the corridor midpoint and the keypad.
local hall, taskLamp = lamps.LGT_Corridor_North, lamps.LGT_Gate
hall.Color = rgb(177,196,185)
hall.LightOrigin.WarmLandmark.Color = rgb(205,223,212)
trim("HallBackplate",v(1.65,.86,.12),v(30,9.5,57.90),Enum.Material.Metal,metal)
trim("KeypadBackplate",v(.12,1.15,.95),v(81.89,9.5,88),Enum.Material.Metal,metal)
taskLamp.LightOrigin.WarmLandmark.Brightness = .65
trim("TurnLightHood",v(2,.38,.66),v(65.3,9.8,57.72),Enum.Material.Metal,metal)
local lens = trim("TurnLightLens",v(1.72,.12,.48),v(65.3,9.55,57.64),Enum.Material.Neon,rgb(208,184,143))
local light = Instance.new("SurfaceLight")
light.Name, light.Face = "TurnLight", Enum.NormalId.Bottom
light.Color, light.Range, light.Brightness, light.Angle = rgb(250,217,168), 14, .7, 120
light.Parent = lens
finishes.Parent = gate
return "Installed Pintu B north corridor and gate approach finishes"
