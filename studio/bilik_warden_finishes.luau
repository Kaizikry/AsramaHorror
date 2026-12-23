-- Studio Edit pass. Match the two institutional rooms, then dress the warden's key station.
local room = workspace.GB_BilikWarden
if room:FindFirstChild("WardenFinishes") then return "Warden finishes already installed" end
local prep = workspace.GB_BilikPrep
local source = prep.PrepFinishes
local pickup = workspace.GB_WardenKey
local lamp = workspace.GB_NightLighting.LGT_Warden_Interior
local light = lamp.LightOrigin.WarmLandmark
local finishes = Instance.new("Model")
finishes.Name = "WardenFinishes"
local rgb, v = Color3.fromRGB, Vector3.new

-- The two rooms have mirrored footprints. Copy only the architectural skins.
for _, part in source:GetChildren() do
    if part.Name == "Ceiling" or part.Name:find("Wall") then
        local skin = part:Clone()
        local p = part.Position
        skin.Position = v(room.Floor.Position.X + prep.Floor.Position.X - p.X, p.Y, p.Z)
        skin.Parent = finishes
    end
end
for _, part in room:GetChildren() do
    local match = prep:FindFirstChild(part.Name)
    if part:IsA("BasePart") and match and match:IsA("BasePart") then
        part.Material, part.Color = match.Material, match.Color
    end
end

pickup.Desk_Top.Material, pickup.Desk_Top.Color = Enum.Material.Wood, rgb(104,78,55)
for _, leg in pickup:GetChildren() do
    if leg.Name == "Desk_Leg" then
        leg.Material, leg.Color = Enum.Material.Metal, rgb(69,76,69)
    end
end
pickup.HookBoard.Material, pickup.HookBoard.Color = Enum.Material.SmoothPlastic, rgb(42,61,60)
pickup.Hook.Material, pickup.Hook.Color = Enum.Material.Metal, rgb(155,157,144)
pickup.LabelPlate.Material, pickup.LabelPlate.Color = Enum.Material.Metal, rgb(48,55,54)

-- Reuse the wall lamp over the hook. The key remains a removable metal silhouette.
lamp.Size = v(.38,.22,1.85)
lamp.Position = v(90.54,9.24,29)
lamp.Color = rgb(215,204,170)
light.Color, light.Brightness, light.Range = rgb(255,235,199), .68, 17
local hood = Instance.new("Part")
hood.Name, hood.Size, hood.Position = "KeyLightHood", v(.72,.27,2.16), v(90.62,9.48,29)
hood.Anchored, hood.CanCollide, hood.CanTouch, hood.CanQuery = true, false, false, false
hood.Material, hood.Color = Enum.Material.Metal, prep.Door_B_Lintel.Color
hood.Parent = finishes
finishes.Parent = room
return "Installed Bilik Warden finishes"
