-- Client, ready Active player, Roblox menu closed. May run with the guide open.
task.wait(.1)
local p=game.Players.LocalPlayer
local g=assert(p.PlayerGui:FindFirstChild("AsramaGuidance"))
local o=assert(p.PlayerGui:FindFirstChild("AsramaObjectives"))
local r=game.ReplicatedStorage.AsramaRound.Members[tostring(p.UserId)]
assert(r and r:GetAttribute("Status")=="Active" and not r:GetAttribute("LockerId"))
assert(g.ResetOnSpawn==false and g.Introduction.Skip.AbsoluteSize.Y>=44 and g.Help.AbsoluteSize.Y>=44)
local camera=workspace.CurrentCamera
assert(camera.CameraType==Enum.CameraType.Custom,"Guide must preserve the gameplay camera")
assert(p.Character.HumanoidRootPart.Anchored==false and p:GetAttribute("AsramaPlaying"),"Guide must not freeze participation")
assert(game.ReplicatedStorage.AsramaSprintInput.Enabled,"Movement input stays available")
for _,context in {game.ReplicatedStorage.AsramaGuidanceInput,game.ReplicatedStorage.AsramaGuidanceReading} do
 for _,binding in context:GetDescendants() do
  if binding:IsA("InputBinding") then
   for _,key in {Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.E,Enum.KeyCode.F,Enum.KeyCode.LeftShift,Enum.KeyCode.LeftControl} do
    assert(binding.KeyCode~=key,"Guide must not consume gameplay keys")
   end
  end
 end
end
for _,text in {o.GateKeyStatus,o.SharedJournal.Title,o.SharedJournal.Code,o.GateProgress} do assert(text.TextFits,text.Name.." text clipped") end
if g.Introduction.Visible then
 local panel=g.Introduction;local pos,size=panel.AbsolutePosition,panel.AbsoluteSize
 assert(pos.X>=0 and pos.Y>=0 and pos.X+size.X<=camera.ViewportSize.X and pos.Y+size.Y<=camera.ViewportSize.Y,"Guide fits viewport")
 assert(panel.Title.TextFits and panel.Skip.TextFits and panel.Reading.Instructions.TextFits,"Guide text fits or scrolls")
end
local state=game.ReplicatedStorage.AsramaObjectives
if state:GetAttribute("JournalCode")=="" then
 local expected=state:GetAttribute("GateCodeAccepted") and "Accepted at gate" or "Read the note in Bilik Prep"
 assert(o.SharedJournal.Code.Text==expected,"No undiscovered code in journal or redundant completed-code task")
end
if state:GetAttribute("GateUnlocked") then assert(o:GetAttribute("NextAction")=="Exit" and o.GateProgress.Text:find("Each player"),"Personal crossing guidance") end
return "PASS: guide/skip hit size, readable HUD, camera/movement preservation and no undiscovered journal code"
