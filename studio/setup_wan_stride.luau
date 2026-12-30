-- Run in Edit after Wan's uniform is installed. Re-run after changing the resting pose.
local wan = workspace.GB_Wan
assert(wan.WardenUniform.TorchLens and wan.PrimaryPart == wan.Root)
for _, part in wan:GetDescendants() do
    if part:IsA("BasePart") and part ~= wan.Root then
        part:SetAttribute("StrideRest", wan.Root.CFrame:ToObjectSpace(part.CFrame))
    end
end
