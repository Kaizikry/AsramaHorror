-- Studio Edit pass. Wan's Root, eye position and existing patrol spotlight remain the gameplay references.
local wan = workspace.GB_Wan
if wan:FindFirstChild("WardenUniform") then return "Uniform already installed" end
local root, torch, cap = wan.PrimaryPart, wan.Torch, wan.Cap
assert(root == wan.Root and torch.WanBeam.Face == Enum.NormalId.Front)
local base = root.CFrame
local uniform = Instance.new("Model")
uniform.Name = "WardenUniform"
local rgb, v, cf = Color3.fromRGB, Vector3.new, CFrame.new
local cloth, metal = Enum.Material.Fabric, Enum.Material.Metal
local olive, twill = rgb(92,105,77), rgb(65,77,58)
local navy, leather = rgb(40,49,53), rgb(63,48,38)
local brass, skin = rgb(186,156,94), wan.Head.Color
local function detail(name,size,pose,color,material,shape)
    local p = Instance.new("Part")
    p.Name, p.Size, p.CFrame = name, size, base * pose
    p.Shape = shape or Enum.PartType.Block
    p.Color, p.Material = color, material
    p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
    p.Parent = uniform
    return p
end

wan.Body.Color, wan.Body.Material = olive, cloth
wan.Body.Size = v(2.25,2.58,1.22)
cap.Size, cap.Color, cap.Material = v(1.52,.27,1.45), navy, cloth
detail("CapCrown",v(1.78,.42,1.62),cf(0,2.99,-.03),twill,cloth,Enum.PartType.Ball)
detail("Peak",v(1.47,.13,.88),cf(0,2.71,-.69)*CFrame.Angles(math.rad(-6),0,0),navy,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
detail("CapBadge",v(.28,.25,.05),cf(0,2.87,-.74),brass,metal)
detail("Nose",v(.28,.32,.28),cf(0,2.04,-.61),skin,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
detail("Moustache",v(.50,.10,.08),cf(0,1.86,-.63),leather,Enum.Material.SmoothPlastic)
detail("Belt",v(2.29,.26,1.25),cf(0,-.85,0),leather,Enum.Material.SmoothPlastic)
detail("Buckle",v(.42,.23,.08),cf(0,-.85,-.65),brass,metal)
for _, side in {-1,1} do
    local prefix = side == 1 and "Right" or "Left"
    local arm,leg = wan[prefix.."Arm"],wan[prefix.."Leg"]
    arm.Color, arm.Material = olive, cloth
    leg.Color, leg.Material = navy, cloth
    detail(prefix.."Shoulder",v(.91,.42,1.05),cf(side*1.16,1.13,0),olive,cloth,Enum.PartType.Ball)
    detail(prefix.."Epaulette",v(.57,.09,.52),cf(side*.9,1.43,-.04),twill,cloth)
    detail(prefix.."PocketFlap",v(.62,.20,.07),cf(side*.57,.53,-.63),twill,cloth)
    detail(prefix.."Collar",v(.43,.35,.10),cf(side*.26,1.24,-.61)*CFrame.Angles(0,0,side*math.rad(-25)),twill,cloth)
end
wan.LeftArm.Size = v(.62,1.70,.72)
wan.LeftArm.CFrame = base*cf(-1.44,.35,.05)*CFrame.Angles(math.rad(-7),0,math.rad(-5))
detail("LeftHand",v(.49,.69,.53),cf(-1.53,-.76,.19),skin,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
-- Raised elbow and forward forearm give the torch side a different outline in profile.
wan.RightArm.Size = v(.66,1.53,.77)
wan.RightArm.CFrame = base*cf(1.48,.53,0)*CFrame.Angles(math.rad(8),0,math.rad(13))
detail("RightForearm",v(.58,.57,1.02),cf(1.65,-.16,-.41),olive,cloth)
detail("TorchHand",v(.55,.59,.51),cf(1.65,-.14,-.97),skin,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
local torchPose = cf(1.65,.12,-1.06)
torch.Size, torch.CFrame = v(.44,.44,1.24), base*torchPose
torch.Color, torch.Material = navy, metal
local cross = CFrame.Angles(0,math.rad(90),0)
detail("TorchBezel",v(.36,.64,.64),torchPose*cf(0,0,-.53)*cross,navy,metal,Enum.PartType.Cylinder)
detail("TorchLens",v(.035,.47,.47),torchPose*cf(0,0,-.72)*cross,rgb(255,222,160),Enum.Material.Neon,Enum.PartType.Cylinder)
uniform.Parent = wan
return "Wan silhouette and patrol torch installed"
