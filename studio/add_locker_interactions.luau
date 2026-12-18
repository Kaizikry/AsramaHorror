-- Run once in Edit over the four inspected greybox placeholders.
local lockers=workspace:WaitForChild("GB_LockerPlaceholders")
assert(not game.ReplicatedStorage:FindFirstChild("AsramaLockers"),"Locker interactions already installed; inspect before rebuilding")
local normals={Right=Vector3.xAxis,Left=-Vector3.xAxis,Front=-Vector3.zAxis,Back=Vector3.zAxis}
for _,locker in lockers:GetChildren() do
 assert(locker:IsA("BasePart") and locker:FindFirstChild("LockerLabel"),"Unexpected locker placeholder")
 local normal=assert(normals[locker.LockerLabel.Face.Name])
 local depth=math.abs(normal.X)*locker.Size.X+math.abs(normal.Z)*locker.Size.Z
 local front=locker.Position+normal*(depth/2+.3)
 local exit=Vector3.new(locker.Position.X,4,locker.Position.Z)+normal*(depth/2+3)
 locker.Material=Enum.Material.Metal
 locker:SetAttribute("Occupant",0);locker:SetAttribute("EntrySerial",0)
 locker:SetAttribute("HideCFrame",CFrame.lookAt(Vector3.new(locker.Position.X,4,locker.Position.Z),Vector3.new(locker.Position.X,4,locker.Position.Z)+normal))
 -- shortcut: fixed exterior peephole camera over the solid blockout; replace with a hollow art asset later.
 locker:SetAttribute("ViewCFrame",CFrame.lookAt(front+Vector3.new(0,1.3,0),front+Vector3.new(0,1.3,0)+normal))
 locker:SetAttribute("ExitCFrame",CFrame.lookAt(exit,exit+normal))
 local anchor=Instance.new("Part");anchor.Name="Interact";anchor.Size=Vector3.one*.2
 anchor.CFrame=CFrame.new(front);anchor.Transparency=1;anchor.Anchored=true
 anchor.CanCollide=false;anchor.CanTouch=false;anchor.CanQuery=false;anchor.Parent=locker
 local prompt=Instance.new("ProximityPrompt");prompt.Name="HidePrompt";prompt.ActionText="Hide"
 prompt.ObjectText="Locker "..locker.Name:sub(8,9);prompt.KeyboardKeyCode=Enum.KeyCode.E
 prompt.GamepadKeyCode=Enum.KeyCode.ButtonX;prompt.MaxActivationDistance=6
 prompt.HoldDuration=0;prompt.RequiresLineOfSight=true;prompt.Parent=anchor
 local body=Instance.new("ObjectValue");body.Name="HiddenCharacter";body.Parent=locker
end
local folder=Instance.new("Folder");folder.Name="AsramaLockers";folder.Parent=game.ReplicatedStorage
local exit=Instance.new("RemoteEvent");exit.Name="Exit";exit.Parent=folder
return "Added interaction/view/exit markers to four existing lockers; no route geometry changed"
