-- Run on the joining fixture client during Play. A server-created retained record
-- with this client's UserId exercises rejoin state; this is NOT a real reconnect.
local p=game.Players.LocalPlayer
local round=game.ReplicatedStorage.AsramaRound
local record=assert(round.Members:FindFirstChild(tostring(p.UserId)))
assert(record:GetAttribute("RejoinTestFixture"),"Use the isolated retained-record fixture")
assert(record:GetAttribute("Status")=="Disconnected" and round:GetAttribute("Phase")=="Playing")
local gui=p.PlayerGui.AsramaRound
assert(not gui.Results.Visible,"Returning player must not remain on Preparing the round")
assert(gui.Watching.Visible and string.find(gui.Watching.Text,"Rejoined"),"Explain next-round spectating")
assert(p:GetAttribute("AsramaPlaying")==false)
assert(workspace.CurrentCamera.CameraType==Enum.CameraType.Scriptable)
assert(not p.PlayerGui.AsramaStamina.Enabled)
assert(not workspace.AsramaLocalFlashlight.PlayerBeam.Enabled)
return "PASS: retained Disconnected record shows rejoin spectating, not a loading panel"
