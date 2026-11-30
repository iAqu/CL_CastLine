local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Spot = require(script.Parent.TrainingSpotUtil)
local Display = {}
local statesByPlot = {}

local RACK_DISTANCE = 2

function Display.GetTemplates(item)
	local modelName = item.Model
	local suffix = type(modelName) == "string" and modelName:match("^Barbell_(%d+)$")
	if not suffix then
		return nil
	end
	local models = ReplicatedStorage:FindFirstChild("Models")
	local folder = models and models:FindFirstChild("Barbell_new")
	local pair = folder and folder:FindFirstChild(modelName)
	if not pair or not pair:IsA("Folder") then
		return nil
	end
	local bar = pair:FindFirstChild(modelName)
	local rack = pair:FindFirstChild("BarbellRack_" .. suffix)
	if
		bar and bar:IsA("Model") and bar.Archivable and bar.PrimaryPart
		and rack and rack:IsA("Model") and rack.Archivable
		and rack:FindFirstChildWhichIsA("BasePart", true)
	then
		return bar, rack
	end
	return nil
end

local function clearIdle(state)
	if state.idleModel then
		state.idleModel:Destroy()
		state.idleModel = nil
	end
end

local function clearRack(state)
	clearIdle(state)
	if state.rackModel then
		state.rackModel:Destroy()
	end
	state.rackModel, state.rackTemplate, state.barTemplate, state.rackAnchor = nil, nil, nil, nil
end

function Display.Clear(state)
	if state.displayPlot and statesByPlot[state.displayPlot] == state then
		statesByPlot[state.displayPlot] = nil
	end
	state.displayPlot = nil
	clearRack(state)
end

local function cloneDisplay(template, name, player, item)
	if not template or not template:IsA("Model") then
		return nil
	end
	local model = template:Clone()
	if not model then
		return nil
	end
	model.Name = name
	model:SetAttribute("TrainingID", item.TrainingID)
	model:SetAttribute("OwnerUserId", player.UserId)
	for _, part in ipairs(model:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
		elseif part:IsA("BaseScript") then
			part:Destroy()
		end
	end
	return model
end

local function halfExtent(frame, size, direction)
	local axis = frame:VectorToObjectSpace(direction)
	return 0.5 * (math.abs(axis.X) * size.X + math.abs(axis.Y) * size.Y + math.abs(axis.Z) * size.Z)
end

local function alignBottom(model, height)
	local box, size = model:GetBoundingBox()
	local halfHeight = halfExtent(box, size, Vector3.yAxis)
	model:PivotTo(model:GetPivot() + Vector3.yAxis * (height - box.Position.Y + halfHeight))
end

local function syncRack(state, plot, anchor, player, item, frame)
	local barTemplate, rackTemplate = Display.GetTemplates(item)
	local rack = state.rackModel
	if
		rackTemplate
		and rack
		and rack.Parent == plot
		and state.rackAnchor == anchor
		and state.rackTemplate == rackTemplate
		and state.barTemplate == barTemplate
		and rack:GetAttribute("TrainingID") == item.TrainingID
	then
		return rack, barTemplate, rackTemplate
	end
	clearRack(state)
	if not rackTemplate then
		return nil
	end

	local towardGround = Spot.TowardGround(plot, anchor.Position)
	-- Keep the rack parallel to the pad, with its back on the Ground side.
	local rackFacing = frame
	if towardGround:Dot(frame.LookVector) > 0 then
		rackFacing *= CFrame.Angles(0, math.pi, 0)
	end
	local towardEdge = Spot.TowardGroundEdge(plot, anchor.Position) or towardGround
	local rackFrame = rackFacing + towardEdge * RACK_DISTANCE
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { anchor }
	params.IgnoreWater, params.RespectCanCollide = true, true
	local hit = workspace:Raycast(rackFrame.Position + Vector3.yAxis * 2.5, -Vector3.yAxis * 8, params)
	if not hit or hit.Normal.Y < 0.95 then
		return nil
	end
	rack = cloneDisplay(rackTemplate, "TrainingRackDisplay", player, item)
	if not rack then
		return nil
	end
	rack:PivotTo(rackFrame)
	alignBottom(rack, hit.Position.Y)
	rack.Parent = plot
	state.rackModel, state.rackTemplate, state.barTemplate, state.rackAnchor = rack, rackTemplate, barTemplate, anchor
	return rack, barTemplate, rackTemplate
end

function Display.Sync(state, plot, player, item)
	local anchor = plot and plot:FindFirstChild("TrainingAnchor")
	if not anchor or not anchor:IsA("BasePart") or plot:GetAttribute("OwnerUserId") ~= player.UserId then
		Display.Clear(state)
		return
	end
	if state.displayPlot ~= plot then
		Display.Clear(state)
		local previousState = statesByPlot[plot]
		if previousState then
			Display.Clear(previousState)
		end
		statesByPlot[plot], state.displayPlot = state, plot
	end

	local frame = Spot.MarkerCFrame(plot)
	local rack, barTemplate, rackTemplate = syncRack(state, plot, anchor, player, item, frame)
	if state.active or not rack then
		clearIdle(state)
		return
	end
	if state.idleModel and state.idleModel.Parent == plot then
		return
	end
	clearIdle(state)
	local model = cloneDisplay(barTemplate, "TrainingBarbellDisplay", player, item)
	if model then
		local seat = rackTemplate:GetPivot():ToObjectSpace(barTemplate:GetPivot())
		local rearOffset = if item.LayoutOrder <= 4 then 0.02 else 0.06
		model:PivotTo(rack:GetPivot() * (seat + Vector3.zAxis * rearOffset))
		model.Parent = plot
		state.idleModel = model
	end
end

return Display
