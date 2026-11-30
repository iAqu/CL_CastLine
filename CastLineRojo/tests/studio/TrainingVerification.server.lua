-- Copy temporarily to ServerScriptService via Rojo. Never saves the isolated profile.
if not game:GetService("RunService"):IsStudio() then
	return
end
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local Knit = require(RS.Packages.Knit)
local deadline = os.clock() + 50
local pd, player, original
repeat
	local ok, result = pcall(Knit.GetService, "PlayerDataService")
	if ok then
		pd = result
	end
	player = Players:GetPlayers()[1]
	original = pd and player and pd:GetProfile(player)
	if not original then
		task.wait(0.25)
	end
until original or os.clock() >= deadline
local function report(value)
	workspace:SetAttribute("TrainingVerification", Http:JSONEncode(value))
end
if not original then
	report({ ok = false, error = "Profile startup timed out" })
	return
end
local function copy(value)
	if type(value) ~= "table" then
		return value
	end
	local result = {}
	for k, v in pairs(value) do
		result[k] = copy(v)
	end
	return result
end
local service = Knit.GetService("TrainingService")
local plotService = Knit.GetService("PlotSlotService")
local P = require(RS.Modules.TrainingProgress)
local Spot = require(RS.Modules.TrainingSpotUtil)
local Display = require(RS.Modules.TrainingDisplay)
local PlotWorkspace = require(RS.Modules.PlotWorkspaceUtil)
local items = require(game.ReplicatedFirst.Data.TrainingData)
local levels = require(game.ReplicatedFirst.Data.TrainingLevelsData)
local maxLevel = P.GetMaxLevel(levels)
local firstLevelXp = P.GetLevel(levels, 1).XpToNextLevel
local plot, character, root
repeat
	plot = plotService:GetPlayerPlot(player)
	character = player.Character
	root = character and character:FindFirstChild("HumanoidRootPart")
	if not plot or not root then
		task.wait(0.1)
	end
until (plot and root) or os.clock() >= deadline
if not plot or not root then
	report({ ok = false, error = "Plot or character unavailable" })
	return
end
local originalOwner = plot:GetAttribute("OwnerUserId")
local oldPivot = character:GetPivot()
local humanoid = character:FindFirstChildOfClass("Humanoid")
local originalSpeed, originalRotate = humanoid.WalkSpeed, humanoid.AutoRotate
local isolated = {
	Data = copy(original.Data),
	MetaData = { SessionLoadCount = 2 },
	IsActive = function()
		return true
	end,
}
isolated.Data.Training = { Level = 1, Xp = 0, TrainingID = "Training_101", ResumeActive = false, LastActiveAt = 0 }
isolated.Data.Wins = 100000
isolated.Data.GamePasses.DoubleTrain = nil
local restored = false
local fakePlayers = {}
local function restore()
	if restored then
		return
	end
	restored = true
	plot:SetAttribute("OwnerUserId", originalOwner)
	service:Stop(player, true)
	pd._Profiles[player] = original
	for _, fake in ipairs(fakePlayers) do
		pd._Profiles[fake] = nil
	end
	if character.Parent then
		character:PivotTo(oldPivot)
	end
	local cash = player:FindFirstChild("leaderstats")
	if cash then
		cash["💵Cash"].Value = original.Data.Wins
	end
	service:_publish(player)
	workspace:SetAttribute("TrainingVerificationRestored", true)
end
workspace:GetAttributeChangedSignal("TrainingVerificationRestore"):Connect(restore)
game:BindToClose(restore)
local checks = {}
local function check(value, name)
	assert(value, name)
	table.insert(checks, name)
end
local function halfExtent(frame, size, direction)
	local axis = frame:VectorToObjectSpace(direction)
	return (math.abs(axis.X) * size.X + math.abs(axis.Y) * size.Y + math.abs(axis.Z) * size.Z) * 0.5
end
local function groundDirection(targetPlot)
	local delta = targetPlot.Ground.Position - targetPlot.TrainingAnchor.Position
	return Vector3.new(delta.X, 0, delta.Z).Unit
end

local function clearsFence(targetPlot, model)
	local params = OverlapParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { targetPlot.Fence }
	local box, size = model:GetBoundingBox()
	return #workspace:GetPartBoundsInBox(box, size, params) == 0
end
local function move(frame)
	character:PivotTo(frame)
	root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
end
local function step(dt)
	service.Client:SetAllowed(player, true)
	service:_step(player, dt or 0.1)
end
local ok, err = xpcall(function()
	pd._Profiles[player] = isolated
	service:Stop(player, true)
	move(plot.AreaSpawnPoint.CFrame)
	step()
	move(Spot.SpawnCFrame(plot, character))
	move(character:GetPivot() + character:GetPivot().RightVector * 1)
	step()
	local pending = service:GetSnapshot(player)
	check(pending.entryId and not pending.active and not root.Anchored, "entry waits for client confirmation")
	service.Client:ResolveEntry(player, pending.entryId, true)
	check(service:GetSnapshot(player).active, "entry starts training")
	check(
		(root.Position - Spot.SpawnCFrame(plot, character).Position).Magnitude < 0.01,
		"entry snaps to the training stance"
	)
	check(root.Anchored and humanoid.WalkSpeed == 0 and not humanoid.AutoRotate, "training locks position and facing")
	check(plot:FindFirstChild("TrainingPadDisplay") == nil, "training pad is absent during training")
	check(plot:FindFirstChild("TrainingBarbellDisplay") == nil, "held barbell replaces idle model")
	check(plot:FindFirstChild("TrainingRackDisplay") ~= nil, "rack stays on the ground while training")
	check(character:FindFirstChild("TrainingBarbell") ~= nil, "barbell equipped")
	check(character:FindFirstChildOfClass("Tool") == nil, "training stows fishing tools")
	step(1.05)
	check(isolated.Data.Training.Xp >= 2, "server awards timed experience")
	service.Client:Stop(player)
	check(
		not root.Anchored and humanoid.WalkSpeed == originalSpeed and humanoid.AutoRotate == originalRotate,
		"stop restores character movement"
	)
	check(not Spot.Contains(plot.TrainingAnchor, root, humanoid), "manual stop exits training region")
	local stoppedPosition = root.Position
	service.Client:Stop(player)
	check((root.Position - stoppedPosition).Magnitude < 0.01, "duplicate stop does not move character again")
	check(plot:FindFirstChild("TrainingBarbellDisplay") ~= nil, "idle barbell restored after stop")
	step(2)
	check(not service:GetSnapshot(player).active, "stop requires leaving before restart")
	move(plot.AreaSpawnPoint.CFrame)
	step()
	move(Spot.SpawnCFrame(plot, character))
	step()
	service.Client:ResolveEntry(player, service:GetSnapshot(player).entryId, true)
	check(service:GetSnapshot(player).active, "reenter resumes training")
end, debug.traceback)
if ok then
	ok, err = xpcall(function()
		move(CFrame.new(plot.TrainingUpgradeAnchor.Position + Vector3.new(0, 3, 0)))
		step()
		isolated.Data.Wins = 0
		check(not service.Client:Upgrade(player, "Training_101").ok, "insufficient cash rejected")
		isolated.Data.Wins = 100000
		local upgraded = service.Client:Upgrade(player, "Training_101")
		check(upgraded.ok and isolated.Data.Wins == 99000, "upgrade debits once")
		check(isolated.Data.Training.TrainingID == "Training_102", "next barbell unlocked")
		check(plot.TrainingBarbellDisplay:GetAttribute("TrainingID") == "Training_102", "idle upgrade refreshes model")
		check(
			not service.Client:Upgrade(player, "Training_101").ok and isolated.Data.Wins == 99000,
			"duplicate upgrade rejected"
		)
		move(plot.AreaSpawnPoint.CFrame)
		step()
		check(not service.Client:Upgrade(player, "Training_102").ok, "remote upgrade rejected")
		local savedId = isolated.Data.Training.TrainingID
		local equipment = P.GetEquipment(items)
		check(#equipment == 40, "all 40 equipment tiers are configured")
		local params = RaycastParams.new()
		params.RespectCanCollide = true
		local rackPositions = {}
		local plots = PlotWorkspace.getSortedPlots()
		check(#plots == 6, "all six training plots are available")
		for _, candidate in plots do
			local marker = Spot.MarkerCFrame(candidate)
			local floor = candidate.Ground
			local localAnchor = floor.CFrame:PointToObjectSpace(candidate.TrainingAnchor.Position)
			check(
				math.abs(localAnchor.X) < floor.Size.X / 2 and localAnchor.Z < -floor.Size.Z / 2,
				"training anchor is outside the near Z edge on " .. candidate.Name
			)
			local towardEdge = -floor.CFrame.LookVector
			local rear = marker.Position + towardEdge * 2
			local ground = workspace:Raycast(rear + Vector3.yAxis * 2.5, -Vector3.yAxis * 8, params)
			check(ground and ground.Normal.Y >= 0.95, "rack position has solid ground on " .. candidate.Name)
			local owner = candidate:GetAttribute("OwnerUserId")
			local displayState
			if candidate ~= plot then
				check(owner == nil or owner == 0, "verification plot is unowned " .. candidate.Name)
				displayState = {}
				candidate:SetAttribute("OwnerUserId", player.UserId)
				Display.Sync(displayState, candidate, player, items.Training_140)
			end
			local rack = candidate:FindFirstChild("TrainingRackDisplay")
			local idle = candidate:FindFirstChild("TrainingBarbellDisplay")
			check(candidate:FindFirstChild("TrainingPadDisplay") == nil, "training pad is absent when idle on " .. candidate.Name)
			local offset, groundError, fenceClear
			if rack and idle then
				local pivot = rack:GetPivot()
				local delta = pivot.Position - marker.Position
				offset = Vector3.new(delta.X, 0, delta.Z)
				local box, size = rack:GetBoundingBox()
				groundError = math.abs(box.Position.Y - halfExtent(box, size, Vector3.yAxis) - ground.Position.Y)
				fenceClear = clearsFence(candidate, rack) and clearsFence(candidate, idle)
			end
			if displayState then
				Display.Clear(displayState)
				candidate:SetAttribute("OwnerUserId", owner)
			end
			check(offset and math.abs(offset:Dot(towardEdge) - 2) < 0.01, "rack moves 2 studs toward Ground edge on " .. candidate.Name)
			check(math.abs(offset:Dot(floor.CFrame.RightVector)) < 0.01, "rack has zero along-edge drift on " .. candidate.Name)
			check(groundError and groundError < 0.02, "rack feet contact the floor on " .. candidate.Name)
			check(fenceClear, "rack and idle barbell clear the fence on " .. candidate.Name)
			local spawn = Spot.SpawnCFrame(candidate, character)
			local stanceOffset = spawn.Position - candidate.TrainingAnchor.Position
			check(math.abs(stanceOffset:Dot(towardEdge) + 1) < 0.01, "stance moves 1 stud away from Ground edge on " .. candidate.Name)
			check(math.abs(stanceOffset:Dot(floor.CFrame.RightVector)) < 0.01, "stance has zero along-edge drift on " .. candidate.Name)
			check(
				Spot.Contains(candidate.TrainingAnchor, { Position = spawn.Position, Size = root.Size, Parent = character }, humanoid),
				"stance stays inside the existing trigger on " .. candidate.Name
			)
			rackPositions[candidate.Name] = {
				offset = offset:Dot(towardEdge),
				alongEdge = offset:Dot(floor.CFrame.RightVector),
				stanceOffset = stanceOffset:Dot(towardEdge),
				groundError = groundError,
			}
		end
		local marker = Spot.MarkerCFrame(plot)
		local towardGround = groundDirection(plot)
		local upgrade = plot.TrainingUpgradeAnchor
		local direction = marker.LookVector * math.sign((upgrade.Position - marker.Position):Dot(marker.LookVector))
		local upgradeNearEdge = upgrade.Position:Dot(direction) - halfExtent(upgrade.CFrame, upgrade.Size, direction)
		for _, item in ipairs(equipment) do
			isolated.Data.Training.TrainingID = item.TrainingID
			service:_syncDisplay(player, service:_state(player), plot)
			local template, rackTemplate = Display.GetTemplates(item)
			check(template and rackTemplate, "matched source models for " .. item.Model)
			local rack = plot.TrainingRackDisplay
			local model = plot.TrainingBarbellDisplay
			local box, size = rack:GetBoundingBox()
			local ground = workspace:Raycast(box.Position + Vector3.yAxis * 2.5, -Vector3.yAxis * 8, params)
			local rackPivot = rack:GetPivot()
			check(
				rack:GetAttribute("TrainingID") == item.TrainingID
					and ground and math.abs(box.Position.Y - size.Y / 2 - ground.Position.Y) < 0.02,
				"grounded rack " .. item.Model
			)
			check(
				(rackPivot.Position - marker.Position):Dot(towardGround) > 0
					and -rackPivot.LookVector:Dot(towardGround) > 0
					and math.abs(rackPivot.LookVector:Dot(marker.LookVector)) > 0.999,
				"rack faces the pad with its back toward Ground " .. item.Model
			)
			local barBox, barSize = model:GetBoundingBox()
			check(
				math.max(
					box.Position:Dot(direction) + halfExtent(box, size, direction),
					barBox.Position:Dot(direction) + halfExtent(barBox, barSize, direction)
				) < upgradeNearEdge,
				"rack and idle barbell clear the upgrade pad " .. item.Model
			)
			check(clearsFence(plot, rack) and clearsFence(plot, model), "rack and idle barbell clear fence " .. item.Model)
			local seat = rackTemplate:GetPivot():ToObjectSpace(template:GetPivot())
			local delta = rack:GetPivot():ToObjectSpace(model:GetPivot()).Position - seat.Position
			local rearOffset = if item.LayoutOrder <= 4 then 0.02 else 0.06
			check(
				model:GetAttribute("TrainingID") == item.TrainingID
					and (delta - Vector3.zAxis * rearOffset).Magnitude < 0.01,
				"barbell offset toward Ground " .. item.Model
			)
			task.wait()
		end
		move(CFrame.new(plot.TrainingUpgradeAnchor.Position + Vector3.new(0, 3, 0)))
		step()
		isolated.Data.Training.TrainingID = "Training_112"
		isolated.Data.Wins = items.Training_113.Price
		local _, rackTemplate = Display.GetTemplates(items.Training_113)
		local rackName = rackTemplate.Name
		rackTemplate.Name = rackName .. "_Unavailable"
		local called, unavailable = pcall(service.Client.Upgrade, service.Client, player, "Training_112")
		rackTemplate.Name = rackName
		check(
			called and not unavailable.ok and isolated.Data.Wins == items.Training_113.Price
				and isolated.Data.Training.TrainingID == "Training_112",
			"missing rack prevents payment"
		)
		check(
			service.Client:Upgrade(player, "Training_112").ok and isolated.Data.Wins == 0
				and plot.TrainingRackDisplay:GetAttribute("TrainingID") == "Training_113",
			"tier 12 upgrades to tier 13 and swaps the rack"
		)
		isolated.Data.Training.TrainingID = "Training_140"
		check(P.GetNextEquipment(items, "Training_140") == nil, "tier 40 is MAX")
		isolated.Data.Training.TrainingID = savedId
		plot:SetAttribute("OwnerUserId", 0)
		step()
		check(plot:FindFirstChild("TrainingBarbellDisplay") == nil, "unowned plot clears idle model")
		check(plot:FindFirstChild("TrainingRackDisplay") == nil, "unowned plot clears rack")
		plot:SetAttribute("OwnerUserId", player.UserId)
		step()
		local function resume(age)
			local fake = { Character = character }
			table.insert(fakePlayers, fake)
			local data = copy(isolated.Data)
			data.Training.ResumeActive, data.Training.LastActiveAt = true, os.time() - age
			pd._Profiles[fake] = { Data = data }
			return service:ConsumeResumeSpawn(fake, plot, character)
		end
		local resumed = resume(60)
		local stance = Spot.SpawnCFrame(plot, character)
		check(resumed and (resumed.Position - stance.Position).Magnitude < 0.01, "recent reconnect restores the shifted training stance")
		check(resume(121) == nil, "expired reconnect uses normal spawn")
		move(Spot.SpawnCFrame(plot, character))
		step()
		local pending = service:GetSnapshot(player)
		if not pending.active then
			check(
				pending.entryId and service.Client:ResolveEntry(player, pending.entryId, true).active,
				"new entry confirmed before experience checks"
			)
		end
		service:_state(player).elapsed = 0
		isolated.Data.GamePasses.DoubleTrain = true
		isolated.Data.Training.Level, isolated.Data.Training.Xp = 1, 0
		step(0.5)
		check(service:GetSnapshot(player).xpPerRep == 4, "DoubleTrain doubles experience")
		check(isolated.Data.Training.Xp == 4, "double experience awarded")
		isolated.Data.Training.Level, isolated.Data.Training.Xp = maxLevel - 1, P.GetLevel(levels, maxLevel - 1).XpToNextLevel - 1
		step(0.5)
		check(isolated.Data.Training.Level == maxLevel and isolated.Data.Training.Xp == 0, "MAX caps experience")
		isolated.Data.Training.Level, isolated.Data.Training.Xp = 3, 0
		service:_publish(player)
		report({
			ok = true,
			checks = checks,
			rackPositions = rackPositions,
			snapshot = service:GetSnapshot(player),
			isolated = true,
		})
	end, debug.traceback)
end
if not ok then
	restore()
	report({ ok = false, error = tostring(err), checks = checks })
else
	-- Optional UI QA commands operate only on this throwaway profile.
	workspace:GetAttributeChangedSignal("TrainingUICommand"):Connect(function()
		if restored then
			return
		end
		local command = Http:JSONDecode(workspace:GetAttribute("TrainingUICommand"))
		local success, message = xpcall(function()
			service:Stop(player, true)
			move(plot.AreaSpawnPoint.CFrame)
			step()
			local settings = {
				Normal = { 1, 0, "Training_101", false, 100000 },
				Double = { 1, 0, "Training_101", true, 100000 },
				Level = { 1, firstLevelXp - 1, "Training_101", false, 100000 },
				Multi = { 1, firstLevelXp - 1, "Training_105", true, 100000 },
				Max = { maxLevel, 0, "Training_140", false, 0 },
				Poor = { 1, 0, "Training_101", false, 0 },
			}
			if command.kind == "BarbellIdle" then
				local item = assert(items[command.tier], "Unknown barbell tier")
				isolated.Data.Training.TrainingID = item.TrainingID
				service:_syncDisplay(player, service:_state(player), plot)
				service:_publish(player)
			end
			local setting = settings[command.kind]
			if setting then
				local training = isolated.Data.Training
				training.Level, training.Xp, training.TrainingID = setting[1], setting[2], setting[3]
				isolated.Data.GamePasses.DoubleTrain = setting[4]
				pd:AdjustWins(player, setting[5] - isolated.Data.Wins)
				service:_publish(player)
				move(Spot.SpawnCFrame(plot, character))
				step()
			end
		end, debug.traceback)
		workspace:SetAttribute(
			"TrainingUICommandResult",
			Http:JSONEncode({
				ok = success,
				error = if success then nil else tostring(message),
				kind = command.kind,
				seq = command.seq,
				snapshot = service:GetSnapshot(player),
			})
		)
	end)
end
