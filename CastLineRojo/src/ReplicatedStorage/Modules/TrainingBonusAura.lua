local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FishingSpotUtil = require(script.Parent.FishingSpotUtil)

local Aura = {}
local ARCANE_SCALE = 0.55

function Aura.Mount(character, root, humanoid)
	local vfx = ReplicatedStorage:FindFirstChild("VFX")
	local characterEffects = vfx and vfx:FindFirstChild("Character")
	local template = characterEffects and characterEffects:FindFirstChild("TrainingBonusAura")
	if not template or not template:IsA("Model") then
		return nil
	end

	local aura = template:Clone()
	local part = aura:FindFirstChild("HumanoidRootPart")
	local beam = part and part:FindFirstChildWhichIsA("Beam", true)
	if not part or not part:IsA("BasePart") or not beam or not beam.Attachment0 then
		aura:Destroy()
		return nil
	end

	local characterScale = character:GetScale()
	aura:ScaleTo(template:GetScale() * characterScale * ARCANE_SCALE)
	-- Arcane Pulse's beams share a local height. Place that plane just above the feet.
	local footHeight = FishingSpotUtil.GetFootHeight(root, humanoid)
	local floorOffset = CFrame.new(0, -footHeight - beam.Attachment0.Position.Y + 0.1 * characterScale, 0)
	part.Anchored, part.Massless = false, true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CFrame = root.CFrame * floorOffset
	local weld = Instance.new("Weld")
	weld.Part0, weld.Part1, weld.C0 = root, part, floorOffset
	weld.Parent = part

	-- Keep the aura's scale independent of the avatar's brief elastic pulse.
	aura.Parent = workspace
	return aura
end

return Aura
