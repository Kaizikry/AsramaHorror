-- One-time greybox lighting setup; run in Edit mode, not as a runtime Script.
local Lighting=game:GetService("Lighting")
assert(workspace:FindFirstChild("GB_Dorm8") and workspace:FindFirstChild("GB_GateApproach"),"Build the greybox branches first.")
assert(not workspace:FindFirstChild("GB_NightLighting"),"Night lamps already exist; inspect before reapplying.")
local atmosphere=Lighting:FindFirstChildOfClass("Atmosphere")
local bloom=Lighting:FindFirstChildOfClass("BloomEffect")
assert(atmosphere and bloom,"Inspect the expected existing lighting effects first.")

Lighting.ClockTime=0
Lighting.Brightness=0.8
Lighting.Ambient=Color3.fromRGB(32,35,45)
Lighting.OutdoorAmbient=Color3.fromRGB(40,45,58)
Lighting.ExposureCompensation=0
Lighting.EnvironmentDiffuseScale=0.25
Lighting.EnvironmentSpecularScale=0.35
Lighting.GlobalShadows=true
atmosphere.Density=0.2
atmosphere.Offset=0.25
atmosphere.Color=Color3.fromRGB(160,175,195)
atmosphere.Decay=Color3.fromRGB(70,80,100)
atmosphere.Haze=0.4
atmosphere.Glare=0
bloom.Enabled=true
bloom.Intensity=0.1
bloom.Size=12
bloom.Threshold=2
local rays=Lighting:FindFirstChildOfClass("SunRaysEffect")
if rays then rays.Enabled=false end
local focus=Lighting:FindFirstChildOfClass("DepthOfFieldEffect")
if focus then focus.Enabled=false end

local model=Instance.new("Model")
model.Name="GB_NightLighting"
-- Small wall-mounted placeholders; they do not alter collision or sight raycasts.
local function lamp(name,position,size,brightness,range)
 local fixture=Instance.new("Part")
 fixture.Name="LGT_"..name
 fixture.Size=size
 fixture.Position=position
 fixture.Anchored=true
 fixture.CanCollide=false
 fixture.CanTouch=false
 fixture.CanQuery=false
 fixture.CastShadow=false
 fixture.Material=Enum.Material.Neon
 fixture.Color=Color3.fromRGB(225,193,142)
 local origin=Instance.new("Attachment")
 origin.Name="LightOrigin"
 origin.Parent=fixture
 local light=Instance.new("PointLight")
 light.Name="WarmLandmark"
 light.Color=Color3.fromRGB(255,218,165)
 light.Brightness=brightness
 light.Range=range
 light.Shadows=true
 light.Parent=origin
 fixture.Parent=model
end
for _,spec in {
 {"Prep_A",Vector3.new(-5.7,9.5,4.8),Vector3.new(0.25,0.7,0.45),0.45,18},
 {"Prep_B",Vector3.new(-5.7,9.5,47.2),Vector3.new(0.25,0.7,0.45),0.45,18},
 {"Warden_A",Vector3.new(65.7,9.5,4.8),Vector3.new(0.25,0.7,0.45),0.45,18},
 {"Warden_B",Vector3.new(65.7,9.5,47.2),Vector3.new(0.25,0.7,0.45),0.45,18},
 {"Corridor_South",Vector3.new(30,9.5,-5.7),Vector3.new(0.7,0.45,0.25),0.35,18},
 {"Corridor_North",Vector3.new(30,9.5,57.7),Vector3.new(0.7,0.45,0.25),0.35,18},
 {"Prep_Interior",Vector3.new(-30.7,9.5,26),Vector3.new(0.25,0.7,0.45),0.45,22},
 {"Warden_Interior",Vector3.new(90.7,9.5,26),Vector3.new(0.25,0.7,0.45),0.45,22},
 {"Dorm8",Vector3.new(15.7,9.5,-30),Vector3.new(0.25,0.7,0.45),0.5,23},
 {"Gate",Vector3.new(81.7,9.5,88),Vector3.new(0.25,0.7,0.45),0.45,20},
} do lamp(spec[1],spec[2],spec[3],spec[4],spec[5]) end
model.Parent=workspace
assert(#model:GetChildren()==10)
for _,p in model:GetChildren() do assert(p.Anchored and not p.CanCollide and not p.CanQuery) end
return "Night base and ten noncolliding, shadow-casting landmark lamps installed."

