-- One-time Edit text pass. No route, clue, gate logic or map geometry changes.
assert(not workspace:GetAttribute("GuidanceSignsInstalled"),"Guidance signs already updated; inspect before reapplying")
for _,room in {workspace.GB_BilikWarden,workspace.GB_BilikPrep} do
 for _,gui in room:GetDescendants() do
  if gui:IsA("SurfaceGui") then
   local text=gui:FindFirstChildWhichIsA("TextLabel")
   if text then text.Text=room.Name=="GB_BilikWarden" and "BILIK WARDEN\nGATE KEY" or "BILIK PREP\nGATE CODE NOTE" end
  end
 end
end
for _,gui in workspace.GB_Dorm8.Door_Lintel:GetChildren() do
 if gui:IsA("SurfaceGui") then gui.TextLabel.Text="DORM 8\nSTART / RECOVERY" end
end
for _,gui in workspace.GB_GateApproach.Entrance_Lintel:GetChildren() do
 if gui:IsA("SurfaceGui") then gui.TextLabel.Text="PINTU BELAKANG\nEXIT · KEY + CODE" end
end
workspace:SetAttribute("GuidanceSignsInstalled",true)
return "Updated existing room/exit labels; no through-wall markers or geometry added"
