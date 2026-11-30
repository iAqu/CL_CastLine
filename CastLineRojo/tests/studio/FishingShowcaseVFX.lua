-- Studio Client：真实鱼体、揭晓同帧触发、描边恢复、叠加与退出清理。
local storage = game:GetService("ReplicatedStorage")
local modules = storage.Modules
local Bite = require(modules.FishingBiteSequence)
local Cast = require(modules.FishingCastSequence)
local Info = require(modules.FishingSequenceInfo)
local Confetti = require(modules.UiConfettiUtil)
local VFX = require(modules.FishingShowcaseVFX)
local Presentation = require(modules.RarityPresentation)
local Config = require(modules.FishingConfig)
local Mutations = require(modules.MutationDataUtil)
local target = Vector3.new(0, 5000, 0)
local motion = require(modules.FishingLiftMotion)
local landing = motion.Timing(Config.Bite, false).landAt
local owners, guis = {}, {}
local report = { cases = 0, sizes = {}, integration = true, cleanup = true }
local camera = workspace.CurrentCamera
local originalCamera = camera.CFrame

local function create(modelName, rarity, isNew, mutationId, egg)
	local folder = Instance.new("Folder")
	folder.Name, folder.Parent = "FishingShowcaseVFXValidation", workspace
	local gui = game.StarterGui.FishingSequenceGui:Clone()
	gui.Name, gui.Enabled = "FishingShowcaseVFXValidation", true
	gui.Parent = game.Players.LocalPlayer.PlayerGui
	table.insert(guis, gui)
	local bait = Instance.new("Part")
	bait.Anchored, bait.Parent = true, folder
	local owner = setmetatable({
		gui = gui, folder = folder, bait = bait, forward = Vector3.zAxis, spin = 0,
		baitBaseSize = Vector3.one, continueLabel = {}, originals = {}, createdScales = {},
		_waterTarget = function() return target end,
		_presentBait = function() end,
		_waterFeedback = function() end,
		_playWaterVFX = function() end,
		_impulse = function() end,
	}, Cast)
	table.insert(owners, owner)
	owner.info = Info.new(gui, owner, 1, 0)
	local template = assert(storage.Models.Fish:FindFirstChild(modelName), "Missing fixture: " .. modelName)
	owner.bite = Bite.new(owner, 0, 0, Random.new(41), Random.new(42), template,
		{ DisplayName = modelName, Rarity = rarity, CpsPrice = 1, DefaultWeight = 1, ModelDefaultScale = 1 },
		if egg then "Egg" else nil)
	local bite = owner.bite
	bite.isNewDiscovery, bite.mutationId = isNew, mutationId
	bite.timeline:_enter("Lifting", 0, bite:GetLiftTiming().duration)
	return owner, bite
end
local function frame(owner, now)
	owner.bite:Update(now, true)
	owner.info:Update(now, owner.bite)
	owner.bite:Present(workspace.CurrentCamera.CFrame.Position)
end
local function near(a, b)
	assert(math.abs(a - b) < 0.001, tostring(a) .. " differs from " .. tostring(b))
end

local rayProfiles = {
	Common = { count = 8, speed = 18, size = 1.72, opacity = 0.70 },
	Epic = { count = 14, speed = 30, size = 1.96, opacity = 0.772 },
	Legendary = { count = 16, speed = 34, size = 2.04, opacity = 0.796 },
	Mythic = { count = 18, speed = 38, size = 2.12, opacity = 0.82 },
}

local ok, err = xpcall(function()
	for _, case in {
		{ "Common", false, nil, false },
		{ "Common", true, nil, true },
		{ "Epic", false, nil, false },
		{ "Legendary", false, nil, true },
		{ "Mythic", false, nil, true },
		{ "Exclusive", false, nil, true },
		{ "Event", false, nil, true },
		{ "Rare", false, "Rainbow", true },
		{ "Common", false, "Invalid", false },
	} do
		local owner, bite = create("GreenSeahorse", case[1], case[2], case[3])
		frame(owner, landing - 0.01)
		assert(not bite.showcaseVFX and not bite.showcasePending and not bite.showcaseBacklight,
			"Effect preceded fish-name reveal")
		frame(owner, landing + 0.01)
		local effect = assert(bite.showcaseVFX, "Reveal did not create colored outline")
		local backlight = assert(bite.showcaseBacklight, "Reveal did not create backlight")
		assert(backlight.billboard:GetAttribute("FishingBillboardExempt") == true,
			"Fishing controllers will keep the reveal backlight hidden as a scene billboard")
		local confettiCanvas = assert(Confetti.findCanvas(owner.gui), "Existing reveal celebration disappeared")
		assert(owner.gui.RevealInfo.Visible and #confettiCanvas:GetChildren() > 0, "Fish name and first confetti batch are out of sync")
		if storage.VFX.AnimalRoller:FindFirstChild(case[1]) then
			assert(bite.rarityShowcasePlayed, "The rarity burst missed the reveal frame")
		end
		assert(bite.highlight.OutlineColor == Presentation.GetColor(case[1]), "Wrong outline color")
		local rarityColor = Presentation.GetColor(case[1])
		local nameGradient = assert(owner.info.name:FindFirstChildOfClass("UIGradient"), "Missing fish name gradient")
		assert(nameGradient.Color == Presentation.GetTemplate(case[1]).Color
			and backlight.rays[1].ImageColor3 == rarityColor, "Backlight differs from fish name palette")
		local expectedRings = if table.find({ "Legendary", "Mythic", "Exclusive", "Event" }, case[1]) then 2 else 0
		assert(#backlight.rings == expectedRings, "Wrong ring eligibility")
		local profile = rayProfiles[case[1]]
		if profile then
			assert(#backlight.rays == profile.count and backlight.speed == profile.speed, "Wrong ray count or speed")
			near(backlight.sizeRatio, profile.size)
			near(backlight.opacity, profile.opacity)
		end
		for _, ring in backlight.rings do
			assert(ring.stroke.Color == rarityColor, "Ring differs from fish name palette")
		end
		assert(bite.highlight.FillTransparency == 1 and bite.highlight.DepthMode == Enum.HighlightDepthMode.Occluded,
			"Outline changed shadow fill or occlusion")
		assert((effect.part ~= nil) == case[4], "Unexpected burst eligibility")
		if effect.part then
			local center, size = bite.fish:GetBoundingBox()
			near((effect.part.Position - center.Position).Magnitude, 0)
			local emitter = effect.part.Stars
			near(emitter.Size.Keypoints[2].Value, math.clamp(size.Magnitude * 0.12, 0.8, 4))
			assert(emitter.Texture == Config.ShowcaseVFX.Texture and not emitter.LockedToPart and not emitter.Enabled,
				"Stars must use the reference texture and world-space burst")
		end
		frame(owner, landing + 0.02)
		assert(bite.showcaseVFX == effect and bite.showcaseBacklight == backlight, "Repeated frame restarted effect")
		frame(owner, bite:GetLiftTiming().duration + 0.01)
		assert(bite.showcaseVFX == effect, "Caught restarted or removed the active showcase effect")
		if storage.VFX.AnimalRoller:FindFirstChild(case[1]) then
			assert(#(bite.rarityEffects or {}) > 0, "Caught lost existing rarity particles")
		end
		for _, rarityEffect in bite.rarityEffects or {} do
			if rarityEffect.stage == "Showcase" then
				for _, particle in rarityEffect.particles do
					local emitter = particle.emitter
					assert(emitter.Texture ~= "rbxassetid://11817698226" and emitter.Name ~= "CircleRing",
						"Legacy concentric ring overlaps the local backlight rings")
				end
			end
		end
		local part = effect.part
		frame(owner, landing + 0.01 + Config.ShowcaseVFX.OutlineDuration)
		assert(bite.highlight.OutlineColor == Color3.new(0, 0, 0), "Outline did not recover after 1.2 seconds")
		frame(owner, landing + 0.01 + Config.ShowcaseVFX.CleanupTime)
		assert(not bite.showcaseVFX and (not part or not part.Parent), "Expired star anchor survived")
		assert(bite.showcaseBacklight == backlight and backlight.anchor.Parent, "Backlight ended before the showcase")
		owner.info.revealedBite, owner.celebratedBite = nil, nil
		frame(owner, landing + 11)
		assert(not bite.showcaseVFX and not bite.showcasePending, "Repeated reveal replayed stars")
		assert(bite.showcaseBacklight == backlight, "Held showcase stopped or rebuilt its backlight")
		owner:Destroy()
		assert(not bite.showcaseBacklight and not backlight.anchor.Parent, "Showcase exit leaked its backlight")
		report.cases += 1
	end
	-- 大鱼、多网格鱼、小鱼；按本帧缩放后的真实包围盒发射，发射点不随鱼移动。
	for _, name in { "GreenSeahorse", "AttackingWhale", "AncientMegalodon" } do
		local owner, bite = create(name, "Epic", true)
		bite:SetCaughtWeight(8)
		frame(owner, landing + 0.01)
		local effect = assert(bite.showcaseVFX, "Missing scaled showcase")
		local part = assert(effect.part, "Missing scaled star anchor")
		local center, size = bite.fish:GetBoundingBox()
		near((part.Position - center.Position).Magnitude, 0)
		near(part.Stars.Size.Keypoints[2].Value, math.clamp(size.Magnitude * 0.12, 0.8, 4))
		table.insert(report.sizes, { model = name, peak = part.Stars.Size.Keypoints[2].Value })
		local position = part.Position
		frame(owner, landing + 0.1)
		assert(part.Position == position, "Star anchor followed fish motion")
		owner:Destroy()
		owner:Destroy()
		assert(not part.Parent and not bite.showcaseVFX and not bite.showcasePending, "Early exit leaked stars")
		bite:Present()
	end
	local owner, bite = create("GreenSeahorse", "Legendary", true, "Rainbow", true)
	frame(owner, motion.Timing(Config.Bite, true).riseEnd + 0.01)
	assert(not bite.showcaseVFX and not bite.showcasePending and not bite.showcaseBacklight and not VFX.ShouldBurst(bite),
		"Egg received fish effects")
	owner:Destroy()
	-- The tutorial uses the lift pose for the first reveal frame, then follows its custom caught pose.
	owner, bite = create("GreenSeahorse", "Legendary")
	owner.options = { presentCaught = function() end }
	camera.CFrame = CFrame.lookAt(target + Vector3.new(4, 10, -40), target + Vector3.yAxis * 8)
	frame(owner, landing + 0.01)
	local backlight = assert(bite.showcaseBacklight, "Tutorial name did not start backlight")
	assert(owner.info.reveal.Visible and bite.showcaseVFX and bite.showcaseVFX.followFish and backlight.billboard.Enabled,
		"Tutorial backlight and stars must start with the fish name")
	assert(not backlight.billboard.AlwaysOnTop, "Backlight cannot cover the tutorial fish")
	local center = bite.fish:GetBoundingBox().Position
	local centerPixel = camera:WorldToViewportPoint(center)
	local backlightPixel = camera:WorldToViewportPoint(backlight.anchor.Position)
	assert((Vector2.new(centerPixel.X, centerPixel.Y) - Vector2.new(backlightPixel.X, backlightPixel.Y)).Magnitude < 0.1,
		"Backlight center drifts from the fish")
	assert(backlightPixel.Z > centerPixel.Z, "Backlight is in front of the fish")
	assert(backlight.rings[1].frame.Visible and not backlight.rings[2].frame.Visible, "Rings did not start in sequence")
	frame(owner, landing + 0.22)
	assert(backlight.rings[1].frame.Visible and backlight.rings[2].frame.Visible, "Second ring did not start")
	local showcaseCamera = camera.CFrame
	local bounds, size = bite.fish:GetBoundingBox()
	camera.CFrame = CFrame.lookAt(bounds.Position - bounds.LookVector * (size.Z * 0.25), bounds.Position, bounds.UpVector)
	backlight:Update(backlight.startedAt + 0.25)
	assert(backlight.billboard.Enabled and backlight.rings[1].frame.Visible, "Near-plane clipping hid the backlight")
	-- Compare the same pose and rarity at two sizes that used to hit the viewport cap.
	local originalScale = bite.fish:GetScale()
	local distance = math.max(size.X, size.Y) * 1.4 + 0.1
	local function measureDiameters()
		local fishBounds = bite.fish:GetBoundingBox()
		camera.CFrame = CFrame.lookAt(fishBounds.Position - bounds.LookVector * distance, fishBounds.Position, bounds.UpVector)
		backlight:Update(backlight.startedAt + 0.25)
		local anchor = backlight.anchor.Position
		local originPixel = camera:WorldToViewportPoint(anchor)
		local unitPixel = camera:WorldToViewportPoint(anchor + camera.CFrame.RightVector)
		local rayDiameter = backlight.billboard.Size.X.Scale * (unitPixel - originPixel).Magnitude
		return rayDiameter, rayDiameter * backlight.rings[1].frame.Size.X.Scale
	end
	local smallRay, smallRing = measureDiameters()
	bite.fish:ScaleTo(originalScale * 2)
	local largeRay, largeRing = measureDiameters()
	bite.fish:ScaleTo(originalScale)
	assert(math.abs(largeRay / smallRay - 2) < 0.01, "Ray size stopped scaling with the fish")
	assert(math.abs(largeRing / smallRing - 2) < 0.01, "Ring size stopped scaling with the fish")
	camera.CFrame = showcaseCamera
	local firstRing, secondRing = backlight.rings[1].frame, backlight.rings[2].frame
	local instanceCount = #backlight.anchor:GetDescendants()
	for cycle = 1, 14 do
		local cycleAt = backlight.startedAt + cycle * 0.72
		frame(owner, cycleAt + 0.02)
		assert(firstRing.Visible and secondRing.Visible, "New group did not overlap the previous group")
		frame(owner, cycleAt + 0.12)
		assert(firstRing.Visible and not secondRing.Visible, "The first ring did not lead its group")
		frame(owner, cycleAt + 0.20)
		assert(firstRing.Visible and secondRing.Visible, "Second ring did not start on a repeated group")
		frame(owner, cycleAt + 0.65)
		assert(not firstRing.Visible and secondRing.Visible, "Second ring did not cover the end of the cycle")
	end
	assert(#backlight.anchor:GetDescendants() == instanceCount and bite.showcaseBacklight == backlight,
		"Repeated rings created new instances")
	near(backlight.rotor.Rotation, ((14 * 0.72 + 0.65) * backlight.speed) % 360)
	near(backlight.rays[1].ImageTransparency, 1 - backlight.opacity)
	owner:Destroy()
	assert(not backlight.anchor.Parent and not bite.showcaseBacklight, "Early exit leaked the backlight")
	owner, bite = create("GreenSeahorse", "Common")
	frame(owner, landing + 0.01)
	backlight = assert(bite.showcaseBacklight, "Next catch did not start a backlight")
	assert(backlight.billboard.Enabled and backlight.rotor.Rotation == 0, "Next catch resumed the previous rotation")
	bite.fish.Parent = nil
	bite:_updateShowcaseBacklight(landing + 0.02, "Lifting")
	assert(not bite.showcaseBacklight and not backlight.anchor.Parent, "Removed fish leaked its backlight")
	owner:Destroy()
	owner, bite = create("GreenSeahorse", "Rare", true)
	frame(owner, bite:GetLiftTiming().duration + 0.01)
	local effect = assert(bite.showcaseVFX, "Skipping Lifting missed reveal")
	frame(owner, bite:GetLiftTiming().duration + 0.02)
	assert(bite.showcaseVFX == effect, "Skipped reveal played twice")
	owner:Destroy()
	for _, phase in { "Escaped", "Reeling", "Reeled" } do
		owner, bite = create("GreenSeahorse", "Legendary", true)
		bite.timeline:_enter(phase, 0)
		owner.info:Update(0.01, bite)
		assert(not bite.showcasePending and not bite.showcaseVFX, phase .. " triggered a reveal")
		owner:Destroy()
	end
	assert(Mutations.NormalizeMutationId("Rainbow"), "Rainbow fixture is invalid")
end, debug.traceback)
camera.CFrame = originalCamera
for _, owner in owners do
	owner:Destroy()
end
for _, gui in guis do
	gui:Destroy()
end
assert(ok, err)
return report
