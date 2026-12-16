assert(not workspace:FindFirstChild("GB_CorridorLoop"), "Loop extension already exists; inspect before rebuilding.")
local floor = workspace:FindFirstChild("GB_CorridorFloor_01")
assert(floor and floor.Size == Vector3.new(12, 1, 40) and floor.Position == Vector3.new(0, 0.5, 26), "Original corridor changed.")
local spawn = workspace:FindFirstChild("SpawnLocation")
assert(spawn and spawn.Size == Vector3.new(12, 1, 12) and spawn.Position == Vector3.new(0, 0.5, 0), "Spawn junction changed.")
local specs = {
 {"GB_Floor_North", 72,1,12, 30,0.5,52},
 {"GB_Floor_East", 12,1,40, 60,0.5,26},
 -- The existing spawn pad forms the southwest floor junction.
 {"GB_Floor_South", 60,1,12, 36,0.5,0},
 {"GB_Wall_OuterWest_NorthCorner", 1,12,12, -6.5,7,52},
 {"GB_Wall_OuterWest_SouthCorner", 1,12,12, -6.5,7,0},
 {"GB_Wall_OuterNorth", 74,12,1, 30,7,58.5},
 {"GB_Wall_OuterEast", 1,12,64, 66.5,7,26},
 -- Leave the spawn's south entrance open for the later dorm connection.
 {"GB_Wall_OuterSouth", 61,12,1, 36.5,7,-6.5},
 {"GB_Wall_CourtyardNorth", 48,12,1, 30,7,45.5},
 {"GB_Wall_CourtyardEast", 1,12,40, 53.5,7,26},
 {"GB_Wall_CourtyardSouth", 48,12,1, 30,7,6.5},
 {"GB_Courtyard_NoAccess", 46,1,38, 30,0.5,26},
}
local extension = Instance.new("Model")
extension.Name = "GB_CorridorLoop"
for _, spec in specs do
 local part = Instance.new("Part")
 part.Name = spec[1]
 part.Size = Vector3.new(spec[2], spec[3], spec[4])
 part.Position = Vector3.new(spec[5], spec[6], spec[7])
 part.Anchored = true
 part.CanCollide = true
 part.Material = Enum.Material.SmoothPlastic
 part.Color = spec[3] == 12 and Color3.fromRGB(195,195,195) or Color3.fromRGB(163,162,165)
 if part.Name == "GB_Courtyard_NoAccess" then part.Color = Color3.fromRGB(110,130,115) end
 part.TopSurface = Enum.SurfaceType.Smooth
 part.BottomSurface = Enum.SurfaceType.Smooth
 part.Parent = extension
end
extension.Parent = workspace
return "Added 12 labeled parts; existing corridor and spawn form the west side and southwest junction."
