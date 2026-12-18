-- Client in a Studio phone preview, Active/MovementReady, not threatened or using keypad.
-- Current public VirtualInput API avoids first-person mouse capture and notch/inset offsets.
local p=game.Players.LocalPlayer
local g=assert(p.PlayerGui:FindFirstChild("AsramaGuidance"))
local input=game.UserInputService:CreateVirtualInput()
input.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
local function tap(button)
 local point=button.AbsolutePosition+button.AbsoluteSize/2
 input:SendTouch(1,Enum.UserInputState.Begin,point);task.wait(.08)
 input:SendTouch(1,Enum.UserInputState.End,point);task.wait(.25)
end
if g.Introduction.Visible then tap(g.Introduction.Skip) end
assert(g.Help.Visible and not g.Introduction.Visible,"Guide available after Skip")
tap(g.Help)
assert(g.Introduction.Visible,"Touch Guide opens")
assert(game.UserInputService.PreferredInput==Enum.PreferredInput.Touch)
assert(g.Introduction.Reading.Instructions.Text:find("Tap Sprint"),"Touch control copy")
local reading=g.Introduction.Reading
if reading.AbsoluteCanvasSize.Y>reading.AbsoluteSize.Y+5 then
 local start=reading.AbsolutePosition+Vector2.new(reading.AbsoluteSize.X*.5,reading.AbsoluteSize.Y*.8)
 input:SendTouch(2,Enum.UserInputState.Begin,start);task.wait(.1)
 for i=1,5 do input:SendTouch(2,Enum.UserInputState.Change,start-Vector2.new(0,i*20));task.wait(.05) end
 input:SendTouch(2,Enum.UserInputState.End,start-Vector2.new(0,100));task.wait(.2)
 assert(reading.CanvasPosition.Y>0,"Instructions scroll with touch")
end
tap(g.Introduction.Skip)
assert(not g.Introduction.Visible and not game.ReplicatedStorage.AsramaGuidanceReading.Enabled)
tap(g.Help);assert(g.Introduction.Visible,"Repeated touch reopen")
tap(g.Introduction.Skip)
assert(workspace.CurrentCamera.CameraType==Enum.CameraType.Custom and p:GetAttribute("AsramaPlaying"))
return "PASS: public VirtualInput touch opens, scrolls, skips and repeatedly reopens the guide without coordinate workarounds"
