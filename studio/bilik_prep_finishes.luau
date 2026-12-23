-- Studio Edit pass. Decorative parts are excluded from collision and sight queries.
local room = workspace.GB_BilikPrep
local note = workspace.GB_PrepCodeNote
local existing = room:FindFirstChild("PrepFinishes")
if existing then return "Prep finishes already installed" end

local finishes = Instance.new("Model")
finishes.Name = "PrepFinishes"
local rgb = Color3.fromRGB
local v = Vector3.new
local function panel(name, size, position, material, color)
    local part = Instance.new("Part")
    part.Name, part.Size, part.Position = name, size, position
    part.Material, part.Color = material, color
    part.Anchored = true
    part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
    part.TopSurface, part.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
    part.Parent = finishes
    return part
end

local plaster = rgb(175, 173, 151)
local enamel = rgb(83, 111, 100)
local metal = rgb(61, 70, 68)
for _, part in room:GetChildren() do
    if part:IsA("BasePart") then
        if part.Name == "Floor" or part.Name:find("Threshold") then
            part.Material, part.Color = Enum.Material.Concrete, rgb(109, 113, 110)
        elseif part.Name:find("Door_") then
            part.Material, part.Color = Enum.Material.Metal, metal
        else
            part.Material, part.Color = Enum.Material.Plaster, plaster
        end
    end
end

panel("Ceiling", v(24,.2,64), v(-19,13.1,26), Enum.Material.Plaster, rgb(154,158,149))
panel("OuterLowerWall", v(.06,3.2,64), v(-30.97,2.6,26), Enum.Material.SmoothPlastic, enamel)
for _, z in {-5.97,57.97} do
    panel("EndLowerWall", v(24,3.2,.06), v(-19,2.6,z), Enum.Material.SmoothPlastic, enamel)
end
panel("CorridorWallLining", v(.06,12,40), v(-7.03,7,26), Enum.Material.Plaster, plaster)
panel("CorridorLowerWall", v(.06,3.2,40), v(-7.09,2.6,26), Enum.Material.SmoothPlastic, enamel)
note.Noticeboard.Material, note.Noticeboard.Color = Enum.Material.Wood, rgb(99,76,51)
note.Paper.Color = rgb(226,222,199)
-- A shallow shield and downward-facing diffuser keep the light near the board.
panel("BatteryLightHousing", v(.8,.42,2.5), v(-30.50,9.5,26), Enum.Material.Metal, metal)
local lens = panel("BatteryLightLens", v(.62,.10,2.16), v(-30.46,9.25,26), Enum.Material.Neon, rgb(207,182,136))
local light = Instance.new("SurfaceLight")
light.Name = "BoardLight"
light.Face = Enum.NormalId.Bottom
light.Color = rgb(255,220,169)
light.Brightness, light.Range, light.Angle = 0.85, 12, 120
light.Parent = lens
finishes.Parent = room
return "Installed Bilik Prep finishes and board light"
