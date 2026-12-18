-- Client, disposable Play. Measures engine attenuation without changing volume/mute.
local listener=assert(workspace.CurrentCamera:FindFirstChildOfClass("AudioListener"))
local anchor=Instance.new("Attachment");anchor.Parent=workspace.Terrain
anchor.Position=workspace.CurrentCamera.CFrame.Position+Vector3.new(0,0,-6)
local emitter=Instance.new("AudioEmitter");emitter.Parent=anchor
emitter.DistanceAttenuationMode=Enum.DistanceAttenuationMode.InverseTapered
emitter.DistanceAttenuationBounds=NumberRange.new(7,65)
task.wait(.3)
local near=listener:GetAudibilityFor(emitter)
anchor.Position+=Vector3.new(200,0,0);task.wait(.3)
local far=listener:GetAudibilityFor(emitter)
anchor:Destroy()
assert(near>0 and far==0,"Finite spatial attenuation")
return "PASS: nearby audibility="..near..", distant audibility="..far
