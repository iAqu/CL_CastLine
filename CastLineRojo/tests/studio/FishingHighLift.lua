-- Studio Client：真实鱼体与音画副本，多尺寸、多帧率、横屏取景及退出清理。
local storage = game:GetService("ReplicatedStorage")
local Cast = require(storage.Modules.FishingCastSequence)
local Bite = require(storage.Modules.FishingBiteSequence)
local Audio = require(storage.Modules.FishingAudio)
local Stats = require(storage.Modules.ItemStatUtil)
local Water = require(storage.Modules.WaterSurfaceUtil)
local Config = require(storage.Modules.FishingConfig)
local camera = workspace.CurrentCamera
local saved = { camera.CFrame, camera.Focus, camera.FieldOfView, camera.CameraType }
local target = Vector3.new(1838, assert(Water.GetWaterSurfaceY()), 1010)
local job = { done = false, passed = false, cases = {}, failures = {} }
-- selene: allow(global_usage)
_G.FishingHighLiftQA = job
local active, owner, folder
local function cleanup()
	if active then
		active:Destroy()
		active = nil
	end
	if owner then
		if owner.fishAudio then
			owner.fishAudio:Destroy(false)
		end
		for sound in pairs(owner.sounds or {}) do
			sound:Destroy()
		end
		owner = nil
	end
	if folder then
		folder:Destroy()
		folder = nil
	end
end
local function run(template, maximum, fps, borderline)
	folder = Instance.new("Folder")
	folder.Name, folder.Parent = "_FishingHighLiftQA", workspace
	local bait = Instance.new("Part")
	bait.Anchored, bait.Parent = true, folder
	local cues, waterBursts, impulses = {}, {}, {}
	local incoming = CFrame.lookAt(target + Vector3.new(0, 12, -18), target)
	owner = setmetatable({
		options = {},
		folder = folder,
		bait = bait,
		baitBaseSize = Vector3.one,
		forward = Vector3.zAxis,
		continueLabel = {},
		sounds = {},
		impulses = {},
		root = { CFrame = CFrame.identity },
		cameraFrame = incoming,
		cameraFocus = target,
		cameraFov = 60,
		biteFocus = target,
		shotFrom = incoming,
		shotMode = "Landing",
		shotStarted = 0,
		shotDuration = 0,
		fovFrom = 60,
		_waterTarget = function()
			return target
		end,
		_presentBait = function() end,
		_waterFeedback = function() end,
		_playWaterVFX = function(self, now, name, position, direction, scale)
			if name == Config.WaterVFX.Exit then
				table.insert(waterBursts, scale)
			end
			return Cast._playWaterVFX(self, now, name, position, direction, scale)
		end,
		_impulse = function(self, settings, now)
			table.insert(impulses, settings)
			Cast._impulse(self, settings, now)
		end,
		_sound = function(self, name)
			cues[name] = (cues[name] or 0) + 1
			return Cast._sound(self, name)
		end,
	}, Cast)
	owner.fishAudio = Audio.new(function()
		return true
	end)
	local play = owner.fishAudio.Play
	owner.fishAudio.Play = function(self, name, looped)
		cues[name] = (cues[name] or 0) + 1
		return play(self, name, looped)
	end
	active = Bite.new(
		owner,
		0,
		0,
		Random.new(51),
		Random.new(52),
		template,
		{ DefaultWeight = 1, ModelDefaultScale = 1, Rarity = "Common" }
	)
	owner.bite = active
	active:SetCaughtWeight(if maximum then 1e12 else 1)
	if borderline then
		local viewport = Vector2.new(1600, 900)
		local low, high = 0, active.catchScale * 30 / active:GetShowcaseRadius()
		for _ = 1, 24 do
			active.catchScale = (low + high) * 0.5
			local near, far = active:GetShowcaseDistances(viewport)
			if far - near < 0.25 then
				low = active.catchScale
			else
				high = active.catchScale
			end
		end
		active.rawCatchScale = active.catchScale
	end
	local timing = active:GetLiftTiming()
	active.timeline:_enter("Lifting", 100, timing.duration)
	local deadline = os.clock() + 10
	while active.animation.loading and os.clock() < deadline do
		task.wait(0.05)
	end
	assert(not active.animation.failed and not active.animation.loading, "Fish animation failed to load")
	local maxY, lagged, frozen = -math.huge, false, nil
	local previousBase, endBase
	for index = 0, math.ceil((timing.duration + 0.1) * fps) do
		local t = index / fps
		active:Update(100 + t, true)
		owner:_updateCamera(100 + t, 1 / fps)
		active:Present(camera.CFrame.Position)
		local plan = active.liftPlan
		frozen = frozen or plan.diameter
		assert(plan.diameter == frozen, "Animated scaling changed the flight distance")
		maxY = math.max(maxY, active.fish.PrimaryPart.Position.Y - target.Y)
		if t > plan.exitAt + 0.04 and t < plan.exitAt + Config.Bite.FishLift.CameraHold then
			assert((owner.cameraFocus - target).Magnitude < 0.002, "Camera did not hold the water reference")
			lagged = true
		end
		if t >= timing.riseEnd then
			assert(not active.fishTrail or not active.fishTrail.trail.Enabled, "Trail kept generating after the apex")
		end
		if t >= timing.landAt then
			local lowest = active.displayFrame.Position.Y - active.presentationRadius * active.scale
			assert(lowest >= target.Y + Config.Bite.WaterClearance - 0.002, "Rebound dipped into the water")
		end
		if t >= timing.riseEnd and t < timing.fallStart then
			assert(owner.cameraFrame.LookVector.Y > 0.05, "Apex camera must tilt upward")
		end
		if t >= timing.duration then
			endBase = endBase or owner.cameraFrame
			assert((owner.cameraFrame.Position - endBase.Position).Magnitude < 0.0001, "Caught moved the settled camera")
		end
		if previousBase and t >= timing.duration - 1 / fps and t <= timing.duration + 1 / fps then
			assert(
				(owner.cameraFrame.Position - previousBase.Position).Magnitude < 1,
				"Caught reset the camera position"
			)
		end
		previousBase = owner.cameraFrame
		if index % 30 == 0 then
			task.wait()
		end
	end
	assert(lagged, "No sample covered the camera lag")
	assert(math.abs(maxY - active.liftPlan.peakHeight) < 0.01, "Fish missed its size-adapted apex")
	assert(
		cues.FishWaterOut == 1 and cues.CameraWhoosh == 1 and cues.FishDrop == 1,
		"Water exit or landing cue was missing or repeated"
	)
	assert(#waterBursts == 1 and #impulses == 2, "Water burst or camera impulses repeated")
	assert(waterBursts[1] == math.clamp(frozen / 12, 1, 3), "Wrong size-scaled splash")
	local actualHoldAt = active.timeline.startedAt + Config.Bite.ShowcaseHold
	for _, offset in { -0.01, 0, 0.5, Config.Bite.FishLift.CameraShowcasePullbackTime } do
		active:Update(actualHoldAt + offset, true)
		assert(owner.continueLabel.Visible == owner:CanReturn(actualHoldAt + offset),
			"Continue prompt and input disagreed")
	end
	local before = #impulses
	active:Update(110, true)
	assert(#impulses == before, "Stale update replayed feedback")
	local bounds = template:GetBoundingBox()
	local centerOffset = template.PrimaryPart.CFrame:PointToObjectSpace(bounds.Position)
	local settled = active:_liftFrame(timing.duration, target)
	local center = settled:PointToWorldSpace(centerOffset * active.catchScale)
	local framing = {}
	for _, viewport in { Vector2.new(1600, 900), Vector2.new(1200, 900) } do
		local view = { ViewportSize = viewport }
		local settings = Config.Bite
		local near, far = active:GetShowcaseDistances(viewport)
		local caughtAt = active.timeline.startedAt
		local holdAt = caughtAt + settings.ShowcaseHold
		local finishAt = holdAt + settings.FishLift.CameraShowcasePullbackTime
		if borderline then
			assert(far - near >= 0.249 and (viewport.X ~= 1600 or far - near <= 0.251),
				"Borderline fish did not exercise a small pullback")
		elseif maximum then
			assert(near > settings.FishLift.CameraShowcaseNearDistance and far > near, "Oversized fish did not require both protections")
		end
		local function checkAt(now, distance)
			owner:_updateCamera(now, 1 / fps, view)
			assert((view.CFrame.Position - (center - owner.forward * distance)).Magnitude < 0.01,
				"Showcase eye moved off its expected path")
			assert((view.Focus.Position - center).Magnitude < 0.01 and view.FieldOfView == settings.ShowcaseFov,
				"Showcase changed its focus or field of view")
		end
		checkAt(caughtAt, near)
		checkAt(holdAt, near)
		assert(not active:CanReturn(holdAt - 0.01, viewport), "Continue opened before the closeup ended")
		assert(active:CanReturn(holdAt, viewport) == (far == near), "The hold did not distinguish fish that fit")
		checkAt((holdAt + finishAt) * 0.5, (near + far) * 0.5)
		assert(active:CanReturn(finishAt - 0.01, viewport) == (far == near), "Continue opened during pullback")
		checkAt(finishAt, far)
		assert(active:CanReturn(finishAt, viewport), "Continue stayed locked after the fish was in frame")
		checkAt(110, far)
		active:Present(view.CFrame.Position)
		local body = active.fish.PrimaryPart
		local displayedCenter = body.CFrame:PointToWorldSpace(centerOffset * active.scale)
		local tangent = math.tan(math.rad(view.FieldOfView * 0.5))
		local centerInView = view.CFrame:PointToObjectSpace(displayedCenter)
		local halfHeight = -centerInView.Z * tangent
		local halfWidth = halfHeight * viewport.X / viewport.Y
		assert(halfHeight > 0, "Fish center is behind the showcase camera")
		assert(math.abs(centerInView.X) <= halfWidth * 0.04 and math.abs(centerInView.Y) <= halfHeight * 0.04,
			"Showcase missed the center of the posed fish")
		local occupancy = 0
		for x = -1, 1, 2 do
			for y = -1, 1, 2 do
				for z = -1, 1, 2 do
					local corner = body.CFrame:PointToWorldSpace(body.Size * Vector3.new(x, y, z) * 0.5)
					local point = view.CFrame:PointToObjectSpace(corner)
					local depthToCorner = math.max(-point.Z, 0.001)
					local horizontal = math.abs(point.X) / (depthToCorner * tangent * viewport.X / viewport.Y)
					local vertical = math.abs(point.Y) / (depthToCorner * tangent)
					occupancy = math.max(occupancy, horizontal, vertical)
				end
			end
		end
		assert(occupancy <= 1, "Fish clipped after the showcase pullback")
		table.insert(framing, { near = near, far = far, occupancy = occupancy })
	end
	local audioFolder, fish = owner.fishAudio.folder, active.fish
	local result = {
		name = template.Name,
		maximum = maximum,
		fps = fps,
		diameter = frozen,
		peak = active.liftPlan.peakHeight,
		cues = cues,
		lag = lagged,
		framing = framing,
	}
	cleanup()
	assert(not audioFolder.Parent and not fish.Parent, "Exit left fish or audio objects alive")
	table.insert(job.cases, result)
end

task.spawn(function()
	local pullbackEnabled = Config.Bite.FishLift.CameraShowcasePullbackEnabled
	Config.Bite.FishLift.CameraShowcasePullbackEnabled = true
	local ok, err = xpcall(function()
		local smallest, longest, widest
		for _, model in ipairs(storage.Models.Fish:GetChildren()) do
			if model:IsA("Model") and model.PrimaryPart then
				local size = model:GetAttribute("FishBodySize") or model.PrimaryPart.Size
				local radius = Stats.GetModelBounds(model).framingRadius
				if not smallest or radius < smallest.score then
					smallest = { model = model, score = radius }
				end
				if not longest or size.Z > longest.score then
					longest = { model = model, score = size.Z }
				end
				if not widest or math.max(size.X, size.Y) > widest.score then
					widest = { model = model, score = math.max(size.X, size.Y) }
				end
			end
		end
		for _, case in ipairs({
			{ smallest.model, false },
			{ smallest.model, false, true },
			{ longest.model, false },
			{ widest.model, false },
			{ longest.model, true },
			{ storage.Models.Fish.Kraken, false },
		}) do
			for _, fps in ipairs({ 30, 60, 144 }) do
				run(case[1], case[2], fps, case[3])
			end
		end
	end, debug.traceback)
	Config.Bite.FishLift.CameraShowcasePullbackEnabled = pullbackEnabled
	cleanup()
	camera.CFrame, camera.Focus, camera.FieldOfView, camera.CameraType = saved[1], saved[2], saved[3], saved[4]
	job.passed, job.done = ok, true
	if not ok then
		table.insert(job.failures, err)
	end
end)
return { started = true }
