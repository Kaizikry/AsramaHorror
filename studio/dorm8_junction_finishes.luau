-- Studio Edit pass for the starting room and southwest junction.
local dorm = workspace.GB_Dorm8
if dorm:FindFirstChild("DormFinishes") then return "Dorm finishes already installed" end
local prep = workspace.GB_BilikPrep
local loop = workspace.GB_CorridorLoop
local header = dorm.Door_Lintel
local inside = header.Sign_Front.TextLabel
local outside = header.Sign_Back.TextLabel
local lamp = workspace.GB_NightLighting.LGT_Dorm8
local light = lamp.LightOrigin.WarmLandmark
local v, rgb = Vector3.new, Color3.fromRGB
local enamel = prep.PrepFinishes.OuterLowerWall.Color
local metal = prep.Door_B_Lintel.Color
local model = Instance.new("Model")
model.Name = "DormFinishes"
local function panel(name, size, position, material, color)
    local p = Instance.new("Part")
    p.Name, p.Size, p.Position = name, size, position
    p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
    p.Material, p.Color = material, color
    p.Parent = model
    return p
end
local function lettering(part, face, text, height)
    local gui = Instance.new("SurfaceGui")
    gui.Name, gui.Face, gui.CanvasSize = "Lettering", face, Vector2.new(800,height)
    gui.LightInfluence = .4
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(.96,.88)
    label.Position = UDim2.fromScale(.02,.06)
    label.BackgroundTransparency = 1
    label.TextColor3, label.Font = rgb(238,233,207), Enum.Font.SourceSansBold
    label.TextScaled, label.Text = true, text
    label.Parent, gui.Parent = gui, part
end
for _, p in dorm:GetChildren() do
    if p:IsA("BasePart") then
        if p.Name:find("Floor") then
            p.Material, p.Color = prep.Floor.Material, prep.Floor.Color
        else
            p.Material, p.Color = prep.Wall_Outer.Material, prep.Wall_Outer.Color
        end
    end
end
header.Material, header.Color = Enum.Material.Metal, metal
loop.GB_Floor_SouthwestJunction.Material = prep.Floor.Material
loop.GB_Floor_SouthwestJunction.Color = prep.Floor.Color
panel("Ceiling",v(32,.2,32),v(0,13.1,-30),Enum.Material.Plaster,prep.PrepFinishes.Ceiling.Color)
for _, x in {-15.97,15.97} do
    panel("SideDado",v(.06,3.2,32),v(x,2.6,-30),Enum.Material.SmoothPlastic,enamel)
end
panel("RearDado",v(32,3.2,.06),v(0,2.6,-45.97),Enum.Material.SmoothPlastic,enamel)
for _, x in {-10.5,10.5} do
    panel("DoorDado",v(13,3.2,.06),v(x,2.6,-14.03),Enum.Material.SmoothPlastic,enamel)
end
for _, x in {-5.97,5.97} do
    panel("ConnectorDado",v(.06,3.2,8),v(x,2.6,-10),Enum.Material.SmoothPlastic,enamel)
end
-- The large enamel room number identifies the spawn wall on returning from a catch.
local number = panel("DormNumber",v(7,3.2,.12),v(0,4.4,-45.88),Enum.Material.Metal,enamel)
lettering(number,Enum.NormalId.Back,"DORM 8\nEXIT BEHIND YOU",420)
inside.Text, outside.Text = "DORM 8  /  KELUAR\nEXIT TO CORRIDOR", "DORM 8\nSTART / RECOVERY"
lamp.Size, lamp.Position = v(1.7,.20,.45), v(4.9,8.8,-14.32)
panel("ExitLampHood",v(2,.3,.72),v(4.9,9.04,-14.33),Enum.Material.Metal,metal)
light.Brightness, light.Range = .65, 21
-- Facing out of Dorm 8 (+Z), Warden is left (+X) and Prep right (-X).
local rail = panel("JunctionHeader",v(12.3,1.85,.20),v(0,9.4,-6.22),Enum.Material.Metal,enamel)
lettering(rail,Enum.NormalId.Front,"← BILIK WARDEN     BILIK PREP →\nGATE KEY                  CODE NOTE",136)
model.Parent = dorm
return "Dorm finishes installed"
