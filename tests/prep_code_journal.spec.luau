-- Run in the Play server after the note and services are installed.
local module=game.ServerScriptService.Services:FindFirstChild("PrepCodeService")
assert(module,"Prep code recording is not installed yet.")
local codeService=require(module)
local keyService=require(game.ServerScriptService.Services.GateKeyService)
local p=assert(game.Players:GetPlayers()[1],"Start Play first.")
local c=p.Character or p.CharacterAdded:Wait()
local saved=c:GetPivot()
local wasAnchored=c.HumanoidRootPart.Anchored
c.HumanoidRootPart.Anchored=true
local state=game.ReplicatedStorage.AsramaObjectives
local note=workspace.GB_PrepCodeNote
local barrier
local function check()
 keyService.Reset()
 codeService.Reset()
 local code=codeService.GetCode()
 assert(typeof(code)=="string" and #code==4 and string.match(code,"^%d%d%d%d$"))
 assert(game.ServerStorage.AsramaRoundState:GetAttribute("GateCode")==code,"Server callbacks must share one stored code.")
 -- A controlled server fixture checks that leading zeros survive recording.
 code="0042"
 game.ServerStorage.AsramaRoundState:SetAttribute("GateCode",code)
 note.Paper.Note.Code.Text=code
 assert(note.Paper.Note.Code.Text==code,"Note must match server code.")
 assert(state:GetAttribute("JournalCode")=="","Journal must start undiscovered.")
 c:PivotTo(CFrame.new(0,4,-34));task.wait(.25)
 assert(not codeService.RecordForTeam(p),"A distant reader must be rejected.")
 c:PivotTo(CFrame.new(-26,4,26));task.wait(.25)
 barrier=Instance.new("Part");barrier.Name="PrepCodeTestBarrier"
 barrier.Size=Vector3.new(.5,10,8);barrier.Position=Vector3.new(-28,5,26)
 barrier.Anchored=true;barrier.Parent=workspace
 assert(not codeService.RecordForTeam(p),"Reading through a wall must be rejected.")
 barrier:Destroy();barrier=nil
 task.wait(.25)
 assert(codeService.RecordForTeam(p))
 assert(state:GetAttribute("JournalCode")==code,"Journal must preserve all four digits, including zeros.")
 assert(not state:GetAttribute("HasGateKey"),"Code-first order must not grant the key.")
 assert(not note.Interact.ReadPrompt.Enabled)
 assert(note.Paper.Transparency==0,"The note must remain on the board.")
 assert(not codeService.RecordForTeam(p),"Repeated record must be idempotent.")
 c:PivotTo(CFrame.new(86,4,29));task.wait(.25)
 assert(keyService.TryCollect(p),"Key remains collectable after recording code.")
 codeService.Reset()
 assert(state:GetAttribute("HasGateKey")==true,"Resetting code must not reset the key.")
 assert(state:GetAttribute("JournalCode")=="")
 c:PivotTo(CFrame.new(-26,4,26));task.wait(.25)
 assert(codeService.RecordForTeam(p),"Key-first order must record the code.")
 assert(state:GetAttribute("JournalCode")==note.Paper.Note.Code.Text)
 assert(state:GetAttribute("HasGateKey")==true)
end
local ok,err=pcall(check)
if barrier then barrier:Destroy() end
c:PivotTo(saved)
c.HumanoidRootPart.Anchored=wasAnchored
codeService.Reset();keyService.Reset()
assert(ok,err)
return "Prep code checks passed: note/journal agreement, distance, walls, repeat, both objective orders and independent reset."
