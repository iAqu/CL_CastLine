-- Studio Client: compare POV, shared trajectories, and transitions for three species.
local storage = game:GetService("ReplicatedStorage")
local Bite = require(storage.Modules.FishingBiteSequence)
local Cast = require(storage.Modules.FishingCastSequence)
local Config = require(storage.Modules.FishingConfig)
local Motion = require(storage.Modules.DeepCatchFishMotion)
local data = require(game:GetService("ReplicatedFirst").Data.FishesData)
local folder = Instance.new("Folder")
folder.Name, folder.Parent = "DeepCatchFishMotionValidation", workspace
local cases = { "Fish_101", "Fish_102", "Fish_107", "Fish_607" }
local target = Vector3.new(0, 1000, 0)
local depth = Config.Landing.FishingDepth
local surface = target + Vector3.yAxis * depth
local entryAt = 100
local settings = Config.DeepCatch
local strike = Config.GetDeepCatchContactTime()
local viewport = Vector2.new(1600, 900)
local contactCases = 0
local measurements = {}

local function nearVector(a, b, label)
	assert((a - b).Magnitude < 0.002, label)
end

local function verifyFraming(camera, fov, size)
	local visible = camera:PointToObjectSpace(target)
	local halfHeight = -visible.Z * math.tan(math.rad(fov * 0.5))
	assert(halfHeight > 0, "Bait behind the POV")
	local x, y = visible.X / (halfHeight * size.X / size.Y), visible.Y / halfHeight
	assert(math.abs(x) <= 0.501 and math.abs(y) <= 0.361, "Bait left the central framing area")
	return x, y
end

local ok, reason = xpcall(function()
	local verifiedFish = 0
	local maxSeahorseTurn = {}
	for id, fish in data do
		local motion = Motion.Resolve(fish)
		assert(motion.POVProfile, id .. " did not resolve a POV profile")
		for _, sign in { -1, 1 } do
			local owner = setmetatable({
				baitBaseSize = if sign == 1 then Vector3.new(3, 3, 3) else Vector3.new(15, 8, 10),
				_waterTarget = function() return surface end,
			}, Cast)
			local sequence = setmetatable({
				owner = owner, scale = 1, mouthOffset = Vector3.new(0, 0, -2), fishingDepth = depth,
				baitRotation = CFrame.Angles(0, math.rad(28), 0), spawnDirection = Vector3.xAxis * sign,
				deepCatchMotion = motion, motion = { mirror = sign },
			}, Bite)
			owner.bite = sequence
			for _, rate in (if id == "Fish_102" then { 30, 60 } else { 30 }) do
				local previousMouth, previousLook, maximumTurn = nil, nil, 0
				for sample = 0, math.ceil(strike * rate) do
					local at = math.min(strike, sample / rate)
					local _, mouth, contact = sequence:GetDeepCatchApproach(target, at)
					sequence.lastMouthPosition = mouth
					local size = if sign == 1 then viewport else Vector2.new(1920, 864)
					local camera, fov = owner:_deepCatchCamera(target, at, size)
					verifyFraming(camera, fov, size)
					if previousMouth and id == "Fish_102" then
						assert(mouth.Y >= previousMouth.Y - 0.001, "GreenSeahorse dipped")
						local turn = math.deg(math.acos(math.clamp(previousLook:Dot(camera.LookVector), -1, 1)))
						maximumTurn = math.max(maximumTurn, turn)
					end
					if at == strike then
						nearVector(mouth, contact, id .. " missed bait contact")
					end
					previousMouth, previousLook = mouth, camera.LookVector
				end
				if id == "Fish_102" then
					assert(maximumTurn < 95 / rate, "GreenSeahorse camera turned too abruptly")
					local key = tostring(rate) .. "FPS"
					maxSeahorseTurn[key] = math.max(maxSeahorseTurn[key] or 0, maximumTurn)
				end
			end
		end
		verifiedFish += 1
		if verifiedFish % 16 == 0 then
			task.wait()
		end
	end
	assert(verifiedFish == 131, "Incomplete fish coverage")
	for _, fishId in cases do
		local fish = data[fishId]
		local model = storage.Models.Fish[fish.Model]
		local ready = entryAt
		for _, seed in { 4, 5 } do
			local owner = setmetatable({
				folder = folder, forward = Vector3.zAxis, fishingDepth = depth,
				baitBaseSize = Vector3.new(3, 3, 3), spin = math.rad(28),
				_waterTarget = function() return surface end,
			}, Cast)
			local biteAt, _, _, scale = Bite.GetBiteWindow(
				model, owner.baitBaseSize, entryAt, ready, seed, 11, owner.spin,
				fish, "Fish", false, fish.DefaultWeight, "Rise"
			)
			assert(biteAt == ready + settings.EntranceTime, fishId .. " changed bite timing")
			local active = Bite.new(owner, entryAt, ready, Random.new(seed), Random.new(11), model, fish, "Fish", false, fish.DefaultWeight)
			active:SetDeepCatch("Rise", biteAt, seed)
			active.timeline:Advance(entryAt)
			owner.bite = active
			local observer = Bite.newObserver(owner, {
				round = 1, seed = seed, motionSeed = 11, scale = scale,
				entrance = "Rise", startedAt = entryAt, readyAt = ready, biteAt = biteAt,
			}, model, fish)
			local contactPoint, previousEye
			local minX, maxX, minY, maxY, maxRoll = 0, 0, 0, 0, 0
			for sample = 0, 120 do
				local time = strike * sample / 120
				local frame, mouth, contact = active:GetDeepCatchApproach(target, time)
				local observed, observedMouth = observer:GetDeepCatchApproach(target, time)
				nearVector(mouth, observedMouth, "Observer mouth")
				nearVector(frame.LookVector, observed.LookVector, "Observer facing")
				if sample == 120 then
					nearVector(mouth, contact, "Bait contact")
					nearVector(contact, contactPoint, "Approach changed contact")
					contactCases += 1
				else
					contactPoint = contact
				end
				active.lastMouthPosition = mouth
				local camera, fov = owner:_deepCatchCamera(target, time, viewport)
				local x, y = verifyFraming(camera, fov, viewport)
				local neutral = CFrame.lookAlong(camera.Position, camera.LookVector)
				maxRoll = math.max(maxRoll, math.abs(math.deg(math.asin(camera.UpVector:Dot(neutral.RightVector)))))
				if time <= 3 then
					minX, maxX, minY, maxY = math.min(minX, x), math.max(maxX, x), math.min(minY, y), math.max(maxY, y)
				end
				if sample == 120 then
					assert((camera.Position - previousEye).Magnitude < 1, "Camera jumped at contact")
					assert(math.abs(x) < 0.002 and math.abs(y) < 0.002, "Bait did not return to center at contact")
				end
				previousEye = camera.Position
			end
			active.timeline:Advance(biteAt)
			observer.timeline:Advance(biteAt)
			local hookAt = biteAt + 0.3
			active:_captureHookPose(hookAt, target)
			observer:_captureHookPose(hookAt, target)
			local start = active:_struggleFrame(0, target)
			nearVector(start.Position, (CFrame.new(target) * active.hookFrame).Position, "Hook position jumped")
			for step = 0, 72 do
				local elapsed = step / 60
				local frame, bait, _, rotation = active:_pose("Struggling", elapsed, target, hookAt + elapsed)
				local remoteFrame, remoteBait = observer:_pose("Struggling", elapsed, target, hookAt + elapsed)
				nearVector(frame.Position, remoteFrame.Position, "Observer struggle")
				nearVector(bait, remoteBait, "Observer bait")
				if elapsed >= active.motion.struggleBlendTime then
					local mouth = frame:PointToWorldSpace(active.mouthOffset * active.scale)
					local width = owner.baitBaseSize.X * active:_baitScaleAt("Struggling", elapsed).X
					nearVector(mouth, bait + rotation.RightVector * width * 0.5, "Bait lost mouth")
				end
			end
			if fish.StruggleStyle ~= "Default" then
				local elapsed = 1.05
				local at = hookAt + elapsed
				local stuck, bait, _, rotation = active:_pose("Struggling", elapsed, target, at)
				active.timeline.liftStruggleElapsed = elapsed
				local lift = active:_liftFrame(0, surface)
				nearVector(stuck.Position, lift.Position, "Lift position jumped")
				nearVector(stuck.LookVector, lift.LookVector, "Lift facing jumped")
				nearVector(stuck.UpVector, lift.UpVector, "Lift roll jumped")
				active:_beginEscape(at, target, stuck, CFrame.new(bait) * rotation)
				local escaped, escapeBait = active:_pose("Escaped", 0, target, at)
				nearVector(stuck.Position, escaped.Position, "Escape position jumped")
				nearVector(bait, escapeBait, "Bait jumped when fish escaped")
			end
			measurements[fishId] = { minX = minX, maxX = maxX, minY = minY, maxY = maxY, maxRoll = maxRoll }
			active:Destroy()
			observer:Destroy()
		end
	end
	local seahorse, tuna, manta = measurements.Fish_102, measurements.Fish_107, measurements.Fish_607
	assert(seahorse.maxY - seahorse.minY > 0.12 and seahorse.maxX - seahorse.minX < 0.05, "Seahorse lost its vertical stroke")
	assert(tuna.minX < -0.18 and tuna.maxX > 0.18 and tuna.maxRoll < 0.05, "Tuna did not sweep both sides on a level horizon")
	assert(manta.maxRoll > 8 and manta.maxRoll < 9.05, "Manta lost its bank")
	return { contactCases = contactCases, verifiedFish = verifiedFish, maxSeahorseTurn = maxSeahorseTurn,
		measurements = measurements }
end, debug.traceback)
folder:Destroy()
if not ok then
	error(reason, 0)
end
return reason
