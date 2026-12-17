-- Open the keypad during Play, then run in Client.
local gui=game.Players.LocalPlayer.PlayerGui.AsramaGate
assert(gui.Keypad.Visible,"Open the keypad first")
assert(game:GetService("UserInputService").MouseBehavior==Enum.MouseBehavior.Default,"First-person keypad must release the mouse")
assert(game.ReplicatedStorage.AsramaSprintInput.Enabled,"Keypad must not freeze movement")
return "Keypad releases first-person cursor and leaves movement active."
