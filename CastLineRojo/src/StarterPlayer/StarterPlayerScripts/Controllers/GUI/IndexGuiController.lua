local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Knit = require(ReplicatedStorage.Packages.Knit)
local FishInventoryData = require(ReplicatedStorage.Modules.FishInventoryData)
local FishingDepth = require(ReplicatedStorage.Modules.FishingDepth)
local ZonesData = require(ReplicatedFirst:WaitForChild("Data"):WaitForChild("ZonesData"))
local ButtonAnimation = require(ReplicatedStorage.Modules.ButtonAnimation)
local GuiAnimation = require(ReplicatedStorage.Modules.GuiAnimation)
local GuiUtil = require(ReplicatedStorage.Modules.GuiUtil)
local NumberUtil = require(ReplicatedStorage.Modules.NumberUtil)
local RarityConfig = require(ReplicatedStorage.Modules.RarityConfig)
local RarityPresentation = require(ReplicatedStorage.Modules.RarityPresentation)
local NotificationClient = require(ReplicatedStorage.Modules.NotificationClient)
local SoundHelper = require(ReplicatedStorage.Modules.SoundHelper)

local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local indexGui = playerGui:WaitForChild("IndexGui")
local rootFrame = indexGui:WaitForChild("Frame")
local mainFrame = rootFrame:WaitForChild("MainFrame")
local itemsFrame = mainFrame:WaitForChild("PetsFrame")
local areaTemplate = itemsFrame:WaitForChild("AreaTemplate") :: Frame
local cardTemplate = areaTemplate.PetsFrame:WaitForChild("PetTemplate") :: Frame
local templateStroke = cardTemplate.PetButton.BackgroundFrame:WaitForChild("UIStroke") :: UIStroke
local defaultStrokeColor = templateStroke.Color
local defaultStrokeThickness = templateStroke.Thickness
local detailFrame = mainFrame:WaitForChild("DetailFrame")
local detailIcon = detailFrame:WaitForChild("ViewportFrame"):WaitForChild("Icon") :: ImageLabel
local priceLabel = detailFrame:WaitForChild("PriceLabel") :: TextLabel
local claimButton = detailFrame:WaitForChild("ClaimButton") :: TextButton
local claimBackground = claimButton:WaitForChild("BG")
local claimableGradient = claimBackground:WaitForChild("ClaimableGradient") :: UIGradient
local disabledGradient = claimBackground:WaitForChild("DisabledGradient") :: UIGradient
local progressFrame = mainFrame:WaitForChild("ProgressFrame") :: Frame
local rewardTweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local rewardHighlight = Color3.fromRGB(255, 225, 110)

type CollectionProgress = { CollectedCount: number, TotalCount: number }
type AreaDefinition = { Id: string, Name: string, Icon: string?, IsZone: boolean, ItemIds: { string } }
type AreaEntry = { Definition: AreaDefinition, ProgressFrame: Frame }

local discoveryLog: { [string]: boolean } = {}
local rewardClaimLog: { [string]: boolean } = {}
local pendingClaims: { [string]: boolean } = {}
local missingIcons: { [string]: boolean } = {}
local entries: { [string]: Frame } = {}
local areasByItemId: { [string]: AreaEntry } = {}
local collectionProgress: CollectionProgress? = nil
local selectedItemId: string? = nil
local stateReady = false
local hasOpened = false
local scrollGeneration = 0
local rewardViewGeneration = 0
local stopRewardAnimation: (() -> ())? = nil

local IndexGuiController = Knit.CreateController({ Name = "IndexGuiController" })

local function getOrderedItemIds(): { string }
	local itemIds = {}
	for itemId in pairs(FishInventoryData) do
		table.insert(itemIds, itemId)
	end
	table.sort(itemIds, function(left, right)
		local leftOrder = FishInventoryData[left].LayoutOrder
		local rightOrder = FishInventoryData[right].LayoutOrder
		return if leftOrder == rightOrder then left < right else leftOrder < rightOrder
	end)
	return itemIds
end

local function getAreas(): ({ AreaDefinition }, { string })
	local areas: { AreaDefinition } = {}
	local byId: { [string]: AreaDefinition } = {}
	for _, zone in ipairs(FishingDepth.Sort(ZonesData)) do
		local area: AreaDefinition = {
			Id = zone.ZoneId,
			Name = zone.DisplayName,
			Icon = zone.Icon,
			IsZone = true,
			ItemIds = {},
		}
		table.insert(areas, area)
		byId[area.Id] = area
	end

	local specialByRarity: { [string]: AreaDefinition } = {}
	for _, rarity in ipairs({ "Exclusive", "Event" }) do
		local area: AreaDefinition = { Id = rarity, Name = rarity, IsZone = false, ItemIds = {} }
		table.insert(areas, area)
		specialByRarity[rarity] = area
	end

	for _, itemId in ipairs(getOrderedItemIds()) do
		local item = FishInventoryData[itemId]
		local area = byId[item.Zone] or specialByRarity[RarityConfig.Normalize(item.Rarity)]
		if area then
			table.insert(area.ItemIds, itemId)
		else
			warn("IndexGuiController: fish has no index area", itemId, item.Zone)
		end
	end

	local itemIds = {}
	for _, area in ipairs(areas) do
		for _, itemId in ipairs(area.ItemIds) do
			table.insert(itemIds, itemId)
		end
	end
	return areas, itemIds
end

local AREA_DEFINITIONS, ORDERED_ITEM_IDS = getAreas()

local function scrollSelectedIntoView()
	local entry = selectedItemId and entries[selectedItemId]
	local windowHeight = itemsFrame.AbsoluteWindowSize.Y
	if not entry or windowHeight <= 0 then
		return
	end
	local position = itemsFrame.CanvasPosition
	local top = entry.AbsolutePosition.Y - itemsFrame.AbsolutePosition.Y + position.Y
	local height = entry.AbsoluteSize.Y
	-- Leave room for the 1.1 hover scale and the selected border.
	local margin = math.max(8, height * 0.1)
	local targetY = position.Y
	if top - margin < position.Y then
		targetY = top - margin
	elseif top + height + margin > position.Y + windowHeight then
		targetY = top + height + margin - windowHeight
	end
	local maxY = math.max(0, itemsFrame.AbsoluteCanvasSize.Y - windowHeight)
	itemsFrame.CanvasPosition = Vector2.new(position.X, math.clamp(targetY, 0, maxY))
end

local function scheduleSelectedScroll()
	local generation = scrollGeneration
	local function revealCurrentSelection()
		if generation == scrollGeneration and indexGui.Enabled and stateReady then
			scrollSelectedIntoView()
		end
	end
	task.spawn(function()
		RunService.RenderStepped:Wait()
		revealCurrentSelection()
	end)
	-- GuiAnimation's 0.18s opening tween changes the grid's absolute geometry.
	task.delay(0.2, revealCurrentSelection)
end

local function isClaimable(itemId: string): boolean
	return discoveryLog[itemId] == true and rewardClaimLog[itemId] ~= true
end

local function updateHomeNotification()
	local hasReward = false
	for _, itemId in ipairs(ORDERED_ITEM_IDS) do
		if isClaimable(itemId) then
			hasReward = true
			break
		end
	end
	Knit.GetController("HomeGuiController"):ShowIndexNotif(hasReward)
end

local function setIcon(icon: ImageLabel, itemId: string)
	local image = FishInventoryData[itemId].Icon
	icon.Image = if typeof(image) == "string" then image else ""
	icon.ImageColor3 = if discoveryLog[itemId] then Color3.new(1, 1, 1) else Color3.fromRGB(20, 20, 20)
	icon.Visible = true
	if icon.Image == "" and not missingIcons[itemId] then
		missingIcons[itemId] = true
		warn("IndexGuiController: missing fish icon", itemId)
	end
end

local function setProgress(frame: Frame, collected: number, total: number, prefix: string)
	local progressBar = frame.ProgressBar
	local progressBarHeight = progressBar.Size.Y
	frame.ProgressLabel.Text = prefix .. ("%d / %d "):format(collected, total)
	local ratio = if total > 0 then math.clamp(collected / total, 0, 1) else 0
	progressBar.Size = UDim2.new(ratio, 0, progressBarHeight.Scale, progressBarHeight.Offset)
	progressBar.Visible = ratio > 0
end

local function updateProgressUi()
	local progress = collectionProgress
	if progress then
		setProgress(progressFrame, progress.CollectedCount, progress.TotalCount, "Unlocked: ")
	end
end

local function updateAreaProgress(area: AreaEntry)
	local collected = 0
	local itemIds = area.Definition.ItemIds
	for _, itemId in ipairs(itemIds) do
		if discoveryLog[itemId] then
			collected += 1
		end
	end
	setProgress(area.ProgressFrame, collected, #itemIds, "")
end

local function updateEntry(itemId: string)
	local entry = entries[itemId]
	if not entry then
		return
	end
	local button = entry.PetButton
	button.NameLabel.Text = if discoveryLog[itemId] then FishInventoryData[itemId].DisplayName else "???"
	button.Dot.Visible = isClaimable(itemId)
	setIcon(button.Icon, itemId)
end

local function updateDetail()
	local itemId = selectedItemId
	local item = itemId and FishInventoryData[itemId]
	detailFrame.Visible = item ~= nil
	if not item or not itemId then
		return
	end
	detailFrame.NameLabel.Text = if discoveryLog[itemId] then item.DisplayName else "???"
	detailFrame.RarityLabel.Text = RarityConfig.Normalize(item.Rarity)
	detailFrame.RarityLabel.TextColor3 = RarityPresentation.GetColor(item.Rarity)
	local reward = math.round((tonumber(item.DefaultPrice) or 0) * 0.5)
	priceLabel.Text = "$" .. NumberUtil.FormatItemPriceCompact(reward)
	setIcon(detailIcon, itemId)

	local available = isClaimable(itemId) and not pendingClaims[itemId]
	claimButton.Active = available
	claimButton.Selectable = available
	claimButton.AutoButtonColor = available
	claimableGradient.Enabled = available
	disabledGradient.Enabled = not available
	claimButton.NameLabel.Text = if not discoveryLog[itemId] then "LOCKED"
		elseif rewardClaimLog[itemId] then "CLAIMED"
		elseif pendingClaims[itemId] then "CLAIMING..."
		else "CLAIM"
end

local function invalidateRewardView()
	rewardViewGeneration += 1
	if stopRewardAnimation then
		stopRewardAnimation()
	end
end

local function animateRewardPrice()
	if stopRewardAnimation then
		stopRewardAnimation()
	end
	local scale = priceLabel:FindFirstChildOfClass("UIScale")
	if not scale then
		scale = Instance.new("UIScale")
		scale.Parent = priceLabel
	end
	local originalScale = scale.Scale
	local originalColor = priceLabel.TextColor3
	local scaleTween = TweenService:Create(scale, rewardTweenInfo, { Scale = originalScale })
	local colorTween = TweenService:Create(priceLabel, rewardTweenInfo, { TextColor3 = originalColor })
	local enabledGradients = {}
	for _, child in priceLabel:GetChildren() do
		if child:IsA("UIGradient") and child.Enabled then
			table.insert(enabledGradients, child)
			child.Enabled = false
		end
	end

	local function restoreGradients()
		for _, gradient in enabledGradients do
			gradient.Enabled = true
		end
	end

	local function stop()
		stopRewardAnimation = nil
		scaleTween:Cancel()
		colorTween:Cancel()
		scale.Scale = originalScale
		priceLabel.TextColor3 = originalColor
		restoreGradients()
	end
	stopRewardAnimation = stop
	colorTween.Completed:Once(function(state)
		if state == Enum.PlaybackState.Completed and stopRewardAnimation == stop then
			stopRewardAnimation = nil
			restoreGradients()
		end
	end)

	scale.Scale = originalScale * 1.06
	priceLabel.TextColor3 = rewardHighlight
	scaleTween:Play()
	colorTween:Play()
end

local function selectItem(itemId: string)
	if selectedItemId ~= itemId then
		invalidateRewardView()
	end
	if selectedItemId then
		local previousStroke = entries[selectedItemId].PetButton.BackgroundFrame.UIStroke
		previousStroke.Color = defaultStrokeColor
		previousStroke.Thickness = defaultStrokeThickness
	end
	selectedItemId = itemId
	local stroke = entries[itemId].PetButton.BackgroundFrame.UIStroke
	stroke.Color = Color3.fromRGB(255, 215, 0)
	stroke.Thickness = 0.05
	GuiAnimation.SetNavigationOptions(indexGui, entries[itemId].PetButton)
	updateDetail()
end

local function selectDefaultItem()
	local firstDiscovered: string? = nil
	for _, itemId in ipairs(ORDERED_ITEM_IDS) do
		if isClaimable(itemId) then
			selectItem(itemId)
			return
		end
		if discoveryLog[itemId] and not firstDiscovered then
			firstDiscovered = itemId
		end
	end
	local fallback = firstDiscovered or ORDERED_ITEM_IDS[1]
	if fallback then
		selectItem(fallback)
	end
end

local function claimReward()
	local itemId = selectedItemId
	if not itemId or not isClaimable(itemId) or pendingClaims[itemId] then
		return
	end
	local viewGeneration = rewardViewGeneration
	pendingClaims[itemId] = true
	updateDetail()
	Knit.GetService("IndexService"):ClaimIndexReward(itemId):andThen(function(result)
		pendingClaims[itemId] = nil
		if result and result.IsSuccess then
			rewardClaimLog[itemId] = true
			updateEntry(itemId)
			updateHomeNotification()
		end
		updateDetail()
		if result and result.IsSuccess then
			if indexGui.Enabled and viewGeneration == rewardViewGeneration then
				animateRewardPrice()
			end
			NotificationClient.GreenNotify(result.ResultText)
			SoundHelper.PlayCashRegister()
		elseif result then
			NotificationClient.RedNotify(result.ResultText)
		end
	end):catch(function(err)
		pendingClaims[itemId] = nil
		updateDetail()
		warn("IndexGuiController: failed to claim index reward", err)
	end)
end

local function scaleVertical(value: UDim2, factor: number, extra: number?): UDim2
	return UDim2.new(value.X.Scale, value.X.Offset, (value.Y.Scale + (extra or 0)) * factor, value.Y.Offset)
end

local function fitAreaRows(frame: Frame, itemCount: number)
	local grid = frame.PetsFrame
	local layout = grid.UIGridLayout
	local padding = grid.UIPadding
	local rows = math.max(1, math.ceil(itemCount / layout.FillDirectionMaxCells))
	if rows == 2 then
		return
	end
	-- The authored section fits two rows. Resize around that baseline, preserving
	-- the screen-relative card size, row gaps and progress bar height.
	local gridHeight = grid.Size.Y.Scale
	local paddedHeight = gridHeight * (1 - padding.PaddingTop.Scale - padding.PaddingBottom.Scale)
	local extraHeight = (rows - 2) * paddedHeight * (layout.CellSize.Y.Scale + layout.CellPadding.Y.Scale)
	local areaScale = 1 + extraHeight
	local gridScale = (gridHeight + extraHeight) / gridHeight
	local contentScale = (paddedHeight + extraHeight) / paddedHeight

	frame.Size = scaleVertical(frame.Size, areaScale)
	grid.Size = scaleVertical(grid.Size, gridScale / areaScale)
	grid.Position = scaleVertical(grid.Position, 1 / areaScale)
	padding.PaddingTop = UDim.new(padding.PaddingTop.Scale / gridScale, padding.PaddingTop.Offset)
	padding.PaddingBottom = UDim.new(padding.PaddingBottom.Scale / gridScale, padding.PaddingBottom.Offset)
	layout.CellSize = scaleVertical(layout.CellSize, 1 / contentScale)
	layout.CellPadding = scaleVertical(layout.CellPadding, 1 / contentScale)

	local tile = frame.imageFrame
	local tileHeight = tile.Size.Y.Scale
	local titleScale = tileHeight / (tileHeight + extraHeight)
	tile.Position = scaleVertical(tile.Position, 1 / areaScale)
	tile.Size = scaleVertical(tile.Size, 1 / areaScale, extraHeight)
	tile.TextLabel.Size = scaleVertical(tile.TextLabel.Size, titleScale)
	tile.TextLabel.Position = scaleVertical(tile.TextLabel.Position, titleScale)

	local progress = frame.ProgressFrame
	progress.Size = scaleVertical(progress.Size, 1 / areaScale)
	progress.Position = scaleVertical(progress.Position, 1 / areaScale, extraHeight)
end

local function createArea(definition: AreaDefinition, order: number)
	local frame = areaTemplate:Clone()
	frame.Name = "IndexArea_" .. definition.Id
	frame.LayoutOrder = order
	frame.Visible = true
	frame.imageFrame.TextLabel.Text = definition.Name
	local icon = frame.imageFrame.ImageLabel
	icon.Image = definition.Icon or ""
	icon.Visible = icon.Image ~= ""
	if definition.IsZone and not icon.Visible then
		warn("IndexGuiController: missing zone icon", definition.Id)
	end

	local area: AreaEntry = { Definition = definition, ProgressFrame = frame.ProgressFrame }
	local grid = frame.PetsFrame
	for rank, itemId in ipairs(definition.ItemIds) do
		local entry = cardTemplate:Clone()
		entry.Name = "IndexItem_" .. itemId
		-- Sequential ranks also make equal LayoutOrder values deterministic in UIGridLayout.
		entry.LayoutOrder = rank
		entry.Visible = true
		entry.PetButton.Selectable = true
		GuiUtil.SetRarityGradient(entry.PetButton.BackgroundFrame, FishInventoryData[itemId].Rarity)
		ButtonAnimation.SetUp(entry.PetButton, 1.1)
		entry.Parent = grid
		entries[itemId] = entry
		areasByItemId[itemId] = area
		entry.PetButton.Activated:Connect(function()
			selectItem(itemId)
		end)
		updateEntry(itemId)
	end
	fitAreaRows(frame, #definition.ItemIds)
	updateAreaProgress(area)
	frame.Parent = itemsFrame
end

function IndexGuiController:KnitStart()
	local oldGui = playerGui:FindFirstChild("IndexGui_New")
	if oldGui and oldGui:IsA("ScreenGui") then
		oldGui.Enabled = false
	end
	areaTemplate.Visible = false
	cardTemplate.Visible = false
	cardTemplate.PetButton.Selectable = false
	detailFrame.Visible = false
	progressFrame.Visible = false
	updateHomeNotification()
	GuiAnimation.Setup(indexGui)
	indexGui.Enabled = false

	rootFrame.CloseButton.Activated:Connect(function()
		invalidateRewardView()
		GuiAnimation.CloseGui(indexGui)
	end)
	claimButton.Activated:Connect(claimReward)
	indexGui:GetPropertyChangedSignal("Enabled"):Connect(function()
		scrollGeneration += 1
		if not indexGui.Enabled then
			invalidateRewardView()
			return
		end
		if not stateReady then
			return
		end
		if not hasOpened then
			selectDefaultItem()
			hasOpened = true
		end
		scheduleSelectedScroll()
	end)

	local indexService = Knit.GetService("IndexService")
	indexService.IndexDiscovered:Connect(function(itemId: string, progress: CollectionProgress)
		if FishInventoryData[itemId] then
			discoveryLog[itemId] = true
			if not collectionProgress or progress.CollectedCount >= collectionProgress.CollectedCount then
				collectionProgress = progress
			end
			updateEntry(itemId)
			updateDetail()
			updateProgressUi()
			local area = areasByItemId[itemId]
			if area then
				updateAreaProgress(area)
			end
			updateHomeNotification()
		end
	end)
	indexService.IndexRewardClaimed:Connect(function(itemId: string)
		if FishInventoryData[itemId] then
			rewardClaimLog[itemId] = true
			updateEntry(itemId)
			updateDetail()
			updateHomeNotification()
		end
	end)

	indexService:GetIndexState():andThen(function(state)
		if not state then
			warn("IndexGuiController: index state is unavailable")
			return
		end
		-- Preserve events received while the initial request was in flight.
		for itemId, discovered in pairs(state.DiscoveryLog or {}) do
			if discovered == true then
				discoveryLog[itemId] = true
			end
		end
		for itemId, claimed in pairs(state.RewardClaimLog or {}) do
			if claimed == true then
				rewardClaimLog[itemId] = true
			end
		end
		if not collectionProgress or state.CollectionProgress.CollectedCount >= collectionProgress.CollectedCount then
			collectionProgress = state.CollectionProgress
		end
		for order, definition in ipairs(AREA_DEFINITIONS) do
			createArea(definition, order)
		end
		stateReady = true
		selectDefaultItem()
		hasOpened = indexGui.Enabled
		if indexGui.Enabled then
			scheduleSelectedScroll()
		end
		updateProgressUi()
		progressFrame.Visible = true
		updateHomeNotification()
	end):catch(function(err)
		warn("IndexGuiController: failed to get index state", err)
	end)
end

return IndexGuiController
