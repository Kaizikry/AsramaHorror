-- Play Client: a stalled engine dependency must not erase the movement HUD.
local player=game.Players.LocalPlayer
local clone=player.PlayerScripts.AsramaSprint:Clone()
clone.Name="MovementDependencyTest"
local source=clone.Source
source=source:gsub('require%("@rbx/AvatarAbilities"%)','(function() script:SetAttribute("DependencyReached",true); task.wait(120) end)()')
source=source:gsub('"AsramaStamina"','"TestAsramaStamina"')
source=source:gsub('"AsramaSprintInput"','"TestAsramaSprintInput"')
clone.Source=source
clone.Parent=player.PlayerScripts
task.wait(.5)
local hud=player.PlayerGui:FindFirstChild("TestAsramaStamina")
local visible=hud and hud.Enabled and hud.Bar.Visible
clone:Destroy()
if hud then hud:Destroy() end
local context=game.ReplicatedStorage:FindFirstChild("TestAsramaSprintInput")
if context then context:Destroy() end
assert(visible,"A stalled AvatarAbilities require must not suppress the movement HUD")
return "Movement HUD survives a stalled AvatarAbilities dependency."
