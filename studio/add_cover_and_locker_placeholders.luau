assert(workspace:FindFirstChild("GB_Dorm8") and workspace:FindFirstChild("GB_GateApproach"), "Build the previous map checkpoints first.")
assert(not workspace:FindFirstChild("GB_CorridorCover") and not workspace:FindFirstChild("GB_LockerPlaceholders"), "Cover or lockers already exist; inspect before rebuilding.")
local function part(parent,name,size,pos,color)
 local p=Instance.new("Part")
 p.Name,p.Size,p.Position=name,size,pos
 p.Anchored,p.CanCollide=true,true
 p.Material=Enum.Material.SmoothPlastic
 p.Color=color
 p.TopSurface,p.BottomSurface=Enum.SurfaceType.Smooth,Enum.SurfaceType.Smooth
 p.Parent=parent
 return p
end
local cover=Instance.new("Model")
cover.Name="GB_CorridorCover"
for _, s in {
 {"Tall_West",5,9,2,-3.5,5.5,22},
 {"Tall_North",2,9,5,23,5.5,55.5},
 {"Tall_East",5,9,2,63.5,5.5,32},
 {"Tall_South",2,9,5,39,5.5,-3.5},
 {"Low_West",5,3.5,3,3.5,2.75,32},
 {"Low_South",3,3.5,5,23,2.75,3.5},
} do
 local low=s[1]:sub(1,3)=="Low"
 part(cover,s[1],Vector3.new(s[2],s[3],s[4]),Vector3.new(s[5],s[6],s[7]),low and Color3.fromRGB(185,155,110) or Color3.fromRGB(135,145,140))
end
local lockers=Instance.new("Model")
lockers.Name="GB_LockerPlaceholders"
for _, s in {
 {"Locker_01_West",3,7.5,4,-4.5,4.75,42,Enum.NormalId.Right},
 {"Locker_02_North",4,7.5,3,43,4.75,56.5,Enum.NormalId.Front},
 {"Locker_03_East",3,7.5,4,64.5,4.75,12,Enum.NormalId.Left},
 {"Locker_04_South",4,7.5,3,12,4.75,-4.5,Enum.NormalId.Back},
} do
 local p=part(lockers,s[1],Vector3.new(s[2],s[3],s[4]),Vector3.new(s[5],s[6],s[7]),Color3.fromRGB(100,125,145))
 local gui=Instance.new("SurfaceGui")
 gui.Name="LockerLabel"
 gui.Face=s[8]
 gui.CanvasSize=Vector2.new(400,700)
 gui.AlwaysOnTop=false
 gui.LightInfluence=0
 local text=Instance.new("TextLabel")
 text.Size=UDim2.fromScale(1,1)
 text.BackgroundColor3=Color3.fromRGB(70,90,105)
 text.TextColor3=Color3.new(1,1,1)
 text.Text="LOCKER\n"..s[1]:sub(8,9).."\n\n---\n---"
 text.TextScaled=true
 text.Font=Enum.Font.SourceSansBold
 text.Parent=gui
 gui.Parent=p
end
cover.Parent=workspace
lockers.Parent=workspace
return "Added four tall cover pieces, two low cover pieces and four numbered static locker placeholders."


