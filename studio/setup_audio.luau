-- Run once in Edit, then install Config and AsramaAudio from src.
assert(not game:GetService("RunService"):IsRunning(),"Install audio in Edit")
local storage=game:GetService("ReplicatedStorage")
local folder=storage:FindFirstChild("AsramaAudio")
if not folder then folder=Instance.new("Folder");folder.Name="AsramaAudio";folder.Parent=storage end
assert(folder:IsA("Folder"),"AsramaAudio must be a Folder")
-- Camera listener follows ordinary, locker and spectator cameras without taking control.
game:GetService("SoundService").DefaultListenerLocation=Enum.ListenerLocation.Camera
print("Audio folder ready; install Config ModuleScript and AsramaAudio LocalScript")
