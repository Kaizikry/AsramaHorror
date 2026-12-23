-- Studio Edit pass: dress the return through Warden Pintu B into the finished gate junction.
local w = workspace.GB_BilikWarden
if w:FindFirstChild("WardenExitFinishes") then return "Warden exit already finished" end
local junction = workspace.GB_GateApproach.RouteFinishes
local lintel = w.Door_B_Lintel
local insideSign = lintel.RoomSign_Right
assert(insideSign.Face == Enum.NormalId.Right and lintel.CFrame.RightVector.X > .99)
local caption = assert(insideSign:FindFirstChildWhichIsA("TextLabel"))
local exit = Instance.new("Model")
exit.Name = "WardenExitFinishes"
local v, rgb = Vector3.new, Color3.fromRGB
local enamel = w.WardenFinishes.OuterLowerWall.Color
local function trim(name, size, position, material, color)
    local p = Instance.new("Part")
    p.Name, p.Size, p.Position = name, size, position
    p.Material, p.Color = material, color
    p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, false, false, false
    p.Parent = exit
    return p
end
-- A pale enamel reveal on the gate-side jamb is visible in the player's beam.
trim("GateSideReveal",v(.08,7.9,.35),v(67.045,4.95,56.2),Enum.Material.SmoothPlastic,rgb(180,178,147))
for _, jamb in {w.Door_B_JambNorth, w.Door_B_JambSouth} do
    trim(jamb.Name.."Dado",v(.06,3.2,1.6),v(67.031,2.6,jamb.Position.Z),Enum.Material.SmoothPlastic,enamel)
end
-- Use the interior face for the return destination. The corridor face identifies the room.
caption.Text = "PINTU BELAKANG\nBACK GATE"
caption.BackgroundColor3 = rgb(43,63,56)
local hood = trim("ExitLampHood",v(.66,.32,1.8),v(67.35,9.62,57),Enum.Material.Metal,lintel.Color)
local lens = trim("ExitLampLens",v(.48,.10,1.52),hood.Position-v(0,.22,0),Enum.Material.Neon,junction.TurnLightLens.Color)
local light = Instance.new("SurfaceLight")
light.Name, light.Face = "ExitLamp", Enum.NormalId.Bottom
light.Color = junction.TurnLightLens.TurnLight.Color
light.Brightness, light.Range, light.Angle = .55, 12, 115
light.Parent = lens
w.Door_B_Threshold.Material, w.Door_B_Threshold.Color = Enum.Material.Concrete, workspace.GB_CorridorLoop.GB_Floor_North.Color
exit.Parent = w
return "Finished Warden exit into north gate junction"
