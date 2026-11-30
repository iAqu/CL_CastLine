-- Run in Studio Play Client with the real fish templates and an isolated test profile.
local storage = game:GetService("ReplicatedStorage")
local modules = storage.Modules
local data = require(game:GetService("ReplicatedFirst").Data.FishesData)
local Assets = require(modules.FishingAssets)
local Bite = require(modules.FishingBiteSequence)
local Cast = require(modules.FishingCastSequence)
local Config = require(modules.FishingConfig)
local Lift = require(modules.FishingLiftMotion)
local Observer = require(modules.FishingObserverVisual)
local PlotMotion = require(modules.PlotFishMotion)

local folder = Instance.new("Folder")
folder.Name, folder.Parent = "SeahorsePresentationQA", workspace
local boundary = Instance.new("Part")
boundary.Size = Vector3.new(60, 2, 60)
boundary.CFrame = CFrame.Angles(0, 0.37, 0)
local forward = Vector3.zAxis
local target = Vector3.new(0, 1000, 0)

local function anatomy(model)
	local body = model.PrimaryPart
	local head = assert(model:FindFirstChild("FishBody", true), model.Name .. " missing head bone")
	local tail = assert(model:FindFirstChild("FishTail", true), model.Name .. " missing tail bone")
	local mouth = assert(body:FindFirstChild("MouthAttachment"), model.Name .. " missing mouth")
	return (head.WorldPosition - tail.WorldPosition).Unit, mouth
end

local function near(a, b, label)
	assert((a - b).Magnitude < 0.002, label)
end

local active
local ok, result = xpcall(function()
	local report = {}
	for _, id in { "Fish_102", "Fish_301", "Fish_1108", "Fish_1404", "Fish_107" } do
		local fish = data[id]
		local template = assert(Assets.GetFish(fish.Model), fish.Model)
		local isSeahorse = id ~= "Fish_107"
		local owner = setmetatable({
			folder = folder,
			forward = forward,
			baitBaseSize = Vector3.new(3, 3, 3),
			cameraFrame = CFrame.lookAt(target + Vector3.new(0, 12, -18), target),
			cameraFocus = target,
			_waterTarget = function() return target end,
		}, Cast)
		active = Bite.new(owner, 0, 0, Random.new(4), Random.new(11), template, fish, "Fish", false, fish.DefaultWeight)
		owner.bite = active
		if isSeahorse then
			local shallow = active:_basePose("Approaching", active.timeline.approachTime * 0.5, target)
			active:_placeFish(shallow)
			assert(anatomy(active.fish).Y > 0.8, fish.Model .. " tilted while swimming in shallow water")
		end
		active:SetDeepCatch("Rise", Config.DeepCatch.EntranceTime, 4)
		local contactTime = Config.GetDeepCatchContactTime()
		for index = 0, 24 do
			local frame, mouth, contact = active:GetDeepCatchApproach(target, contactTime * index / 24)
			active:_placeFish(frame)
			if isSeahorse then
				local up, attachment = anatomy(active.fish)
				assert(up.Y > 0.8, fish.Model .. " tilted during deep approach")
				near(attachment.WorldPosition, mouth, fish.Model .. " mouth drifted")
			end
			if index == 24 then
				near(mouth, contact, fish.Model .. " missed bait contact")
			end
		end
		local liftTime = active:GetLiftTiming().duration
		local caught = active:_liftFrame(liftTime, target)
		active:_placeFish(caught)
		if isSeahorse then
			assert(anatomy(active.fish).Y > 0.8, fish.Model .. " tilted in showcase")
			assert(math.abs(caught.LookVector:Dot(forward)) < 0.001, fish.Model .. " lost its side view")
			for index = 0, 24 do
				active:_placeFish(active:_liftFrame(liftTime * index / 24, target))
				assert(anatomy(active.fish).Y > 0.75, fish.Model .. " tilted during lift")
			end
			active.timeline:_enter("Caught", 100)
			for _, weight in { fish.DefaultWeight, 1e12 } do
				active:SetCaughtWeight(weight)
				active.liftPlan = nil
				local shown = active:_liftFrame(liftTime, target)
				for _, viewport in { Vector2.new(1600, 900), Vector2.new(874, 402) } do
					local camera, _, _, fov = owner:_fishLiftCamera(110, target, viewport)
					local low, high = active.presentationBounds.minimum, active.presentationBounds.maximum
					local tangent = math.tan(math.rad(fov * 0.5))
					for _, x in { low.X, high.X } do
						for _, y in { low.Y, high.Y } do
							for _, z in { low.Z, high.Z } do
								local corner = camera:PointToObjectSpace(
									shown:PointToWorldSpace(Vector3.new(x, y, z) * active.catchScale)
								)
								local halfHeight = -corner.Z * tangent
								assert(math.abs(corner.Y) < halfHeight
									and math.abs(corner.X) < halfHeight * viewport.X / viewport.Y,
									fish.Model .. " clipped in showcase")
							end
						end
					end
				end
			end
			local observed = setmetatable({
				forward = forward,
				root = { CFrame = CFrame.lookAt(target, target + forward) },
				grip = { WorldPosition = target + Vector3.new(2, 3, -14) },
			}, Observer)
			observed:_makeCatch({ weight = fish.DefaultWeight, catchKind = "Fish" }, fish, template)
			for index = 0, 24 do
				local time = Config.Bite.ObserverFishLift.Duration * index / 24
				local position, rotation = observed:_fishCatchPose(target, time, fish)
				observed.fish:PivotTo(CFrame.new(position) * rotation * observed.bodyToPivot)
				assert(anatomy(observed.fish).Y > 0.8, fish.Model .. " tilted in observer catch")
			end
			observed.fish:Destroy()
			local geometry = assert(PlotMotion.GetGeometry(fish, fish.DefaultWeight, boundary))
			local move = PlotMotion.Start(boundary, Vector3.zero, 0, Random.new(8), 0.7)
			local model = template:Clone()
			model.ScaleTo(model, template:GetScale() * geometry.scale)
			model.Parent = folder
			local bodyToPivot = model.PrimaryPart.CFrame:ToObjectSpace(model:GetPivot())
			local entryPoint = PlotMotion.GetSurfacePoint(boundary, move.from)
			for index = 0, 24 do
				local now = move.duration * index / 24
				local pose = PlotMotion.Sample(boundary, geometry.height, move, now)
				local bank = PlotMotion.SwimAccent(move, now)
				model:PivotTo(PlotMotion.DisplayPose(pose, bank, geometry.uprightSwimmer) * bodyToPivot)
				assert(anatomy(model).Y > 0.8, fish.Model .. " tilted while turning in pond")
				local entry = PlotMotion.SampleEntry(boundary, entryPoint, pose,
					geometry.radius, geometry.bottom, PlotMotion.ENTRY_CONTACT * index / 24)
				model:PivotTo(entry * bodyToPivot)
				assert(anatomy(model).Y > 0.8, fish.Model .. " tilted while entering pond")
			end
			model:Destroy()
		else
			local expected = Lift.UprightRotation(forward, fish.DisplayFacing)
			near(caught.LookVector, expected.LookVector, fish.Model .. " control showcase rotated")
			near(caught.UpVector, expected.UpVector, fish.Model .. " control showcase tilted")
		end
		table.insert(report, fish.Model)
		active:Destroy()
		active = nil
	end
	return report
end, debug.traceback)

if active then
	active:Destroy()
end
boundary:Destroy()
folder:Destroy()
assert(ok, result)
return result
