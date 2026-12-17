-- Run in Client during Play, with the Roblox menu and text entry closed.
local p=game.Players.LocalPlayer
local hud=assert(p.PlayerGui:WaitForChild("AsramaStamina",15),"Movement HUD did not start.")
assert(hud.Enabled and hud.Bar.Visible and hud.Bar.Fill.Visible,"Stamina bar must remain visible.")
local viewport=workspace.CurrentCamera.ViewportSize
local pos,size=hud.Bar.AbsolutePosition,hud.Bar.AbsoluteSize
assert(pos.X>=0 and pos.Y>=0 and pos.X+size.X<=viewport.X and pos.Y+size.Y<=viewport.Y,"Stamina bar must fit the viewport.")
assert(game.ReplicatedStorage.AsramaSprintInput.Enabled,"Sprint input must be active during gameplay.")
local c=p.Character or p.CharacterAdded:Wait()
assert(typeof(c:GetAttribute("Stamina"))=="number","Server stamina must be available.")
return "Movement HUD is present, visible, on-screen and connected to active sprint input."
