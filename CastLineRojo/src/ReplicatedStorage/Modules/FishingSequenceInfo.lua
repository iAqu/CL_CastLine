local Config = require(script.Parent.FishingConfig)
local FishingChanceReveal = require(script.Parent.FishingChanceReveal)
local GuiUtil = require(script.Parent.GuiUtil)
local ItemStatUtil = require(script.Parent.ItemStatUtil)
local LiftMotion = require(script.Parent.FishingLiftMotion)
local MutationDataUtil = require(script.Parent.MutationDataUtil)
local NumberUtil = require(script.Parent.NumberUtil)
local PlotFishIncome = require(script.Parent.PlotFishIncome)
local RarityPresentation = require(script.Parent.RarityPresentation)

local FishingSequenceInfo = {}
FishingSequenceInfo.__index = FishingSequenceInfo
local MUTATION_LABEL_IDS = { "Diamond", "Golden", "Mint", "Rainbow" }

local LUCK_COLORS = {
	{ "FFFFFF", "CDD2E1" },
	{ "8CB4FF", "325AEB" },
	{ "AAFF96", "32DC50" },
	{ "D296FF", "8C32EB" },
	{ "FFC86E", "FF821E" },
	{ "FFFFFF", "FFD73C" },
}

local ZONE_COLORS = {
	Zone_1 = "E8D298",
	Zone_2 = "35D9C5",
	Zone_3 = "887C45",
	Zone_4 = "98552F",
	Zone_5 = "238652",
	Zone_6 = "E6B33F",
	Zone_7 = "C9E8FF",
	Zone_8 = "F070BC",
	Zone_9 = "17336A",
	Zone_10 = "C48A47",
	Zone_11 = "C7B8A1",
	Zone_12 = "A9F21F",
	Zone_13 = "F04A29",
	Zone_14 = "5AFFC8",
	Zone_15 = "8B43E5",
}
local DEPTH_CAST_HOLD = 0.75
local DEPTH_CAST_FADE = 0.25
local LUCK_PER_DEPTH_ZONE = 3
local DEPTH_LUCK_GROWTH = 1.77

local function child(parent, name, className)
	local instance = parent:FindFirstChild(name)
	assert(instance and instance:IsA(className), parent:GetFullName() .. "." .. name .. " must be a " .. className)
	return instance
end

function FishingSequenceInfo.new(gui, owner, initialLuck, now)
	local luck = child(gui, "LuckMeter", "Frame")
	local reveal = child(gui, "RevealInfo", "Frame")
	local isTutorial = owner.options and owner.options.tutorial
	local depthCast = not isTutorial and owner.options ~= nil and owner.options.depthCast == true
	local self = setmetatable({
		owner = owner,
		luck = luck,
		showLuck = not isTutorial and not depthCast,
		depthCast = depthCast,
		reveal = reveal,
		value = child(luck, "Value", "TextLabel"),
		glow = child(luck, "Glow", "Frame"),
		name = child(child(reveal, "Name", "Frame"), "Label", "TextLabel"),
		rarityRow = child(reveal, "Rarity", "Frame"),
		income = child(child(reveal, "Income", "Frame"), "Label", "TextLabel"),
		mutationRow = child(reveal, "Mutation", "Frame"),
		shown = 1,
		target = 1,
		lastWhole = 1,
		lastStep = 10,
	}, FishingSequenceInfo)
	self.scale = owner:_scale(self.value)
	self.mutationLabels = {}
	for _, id in MUTATION_LABEL_IDS do
		local label = child(self.mutationRow, "MutationLabel_" .. id, "TextLabel")
		self.mutationLabels[id] = label
		owner:_save(label, { "Visible" })
		label.Visible = false
	end
	local legacyLabel = self.mutationRow:FindFirstChild("Label")
	if legacyLabel and legacyLabel:IsA("GuiObject") then
		owner:_save(legacyLabel, { "Visible" })
		legacyLabel.Visible = false
	end
	self.valueGradient = child(self.value, "UIGradient", "UIGradient")
	self.glowGradient = child(self.glow, "UIGradient", "UIGradient")
	self.baseScale = self.scale.Scale
	self.glowTransparency = self.glow.BackgroundTransparency
	for _, frame in { luck, reveal, self.name.Parent, self.rarityRow, self.income.Parent, self.mutationRow } do
		owner:_save(frame, { "Visible" })
	end
	local weightRow = child(reveal, "Weight", "Frame")
	owner:_save(weightRow, { "Visible" })
	owner:_save(child(weightRow, "Label", "TextLabel"), { "Text" })
	self.name.Parent.Visible, self.income.Parent.Visible = true, true
	self.rarityRow.Visible = false
	self.mutationRow.Visible = false
	for _, label in { self.value, self.name, self.income } do
		owner:_save(label, { "Text", "TextColor3" })
	end
	owner:_save(self.name, { "BackgroundColor3" })
	owner:_save(self.glow, { "BackgroundTransparency" })
	owner:_save(self.valueGradient, { "Color" })
	owner:_save(self.glowGradient, { "Color" })
	local newBadge = self.name.Parent:FindFirstChild("New")
	if newBadge and newBadge:IsA("GuiObject") then
		self.newBadge = newBadge
		owner:_save(newBadge, { "Visible" })
		if isTutorial then
			-- Leave room for the larger continue instruction above the fish name.
			owner:_save(newBadge, { "Position" })
			newBadge.Position += UDim2.fromScale(0.26, 0)
		end
		newBadge.Visible = false
	end
	luck.Visible, reveal.Visible = self.showLuck, false
	self.value.TextColor3 = Color3.new(1, 1, 1)
	self:SetCastProgress(0)
	self.value.Text = "1X"
	if depthCast then
		self:_bindDepthCast(gui)
	else
		self:SetLuck(initialLuck or 1, now)
	end
	return self
end

function FishingSequenceInfo:_setLuckColor(tier)
	if tier == self.castColorTier then
		return
	end
	self.castColorTier = tier
	local colors = LUCK_COLORS[tier]
	local gradient = ColorSequence.new(Color3.fromHex(colors[1]), Color3.fromHex(colors[2]))
	self.valueGradient.Color, self.glowGradient.Color = gradient, gradient
end

function FishingSequenceInfo:SetCastProgress(progress: number)
	self:_setLuckColor(math.min(math.floor(math.clamp(progress, 0, 1) * #LUCK_COLORS) + 1, #LUCK_COLORS))
end

function FishingSequenceInfo:_bindDepthCast(gui)
	local luck = self.luck
	local word = child(luck, "Word", "TextLabel")
	local label = gui:FindFirstChild("ZoneName") or gui:FindFirstChild("AreaName")
	if label and label:IsA("TextLabel") then
		self.owner:_save(label, { "Visible", "Text", "TextColor3", "TextStrokeColor3" })
	else
		label = word:Clone()
		self.createdZoneLabel = label
		label.Name = "ZoneName"
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.Position = luck.Position + UDim2.new(0, 0,
			luck.Size.Y.Scale * (1 - luck.AnchorPoint.Y), luck.Size.Y.Offset * (1 - luck.AnchorPoint.Y) + 3)
		label.Size = UDim2.new(0.60, 0, luck.Size.Y.Scale * 0.32, luck.Size.Y.Offset * 0.32)
		label.Parent = gui
	end
	label.Visible = false
	self.owner:_save(word, { "Visible" })
	word.Visible = false
	local gradient = label:FindFirstChildOfClass("UIGradient")
	if gradient then
		self.owner:_save(gradient, { "Enabled" })
		gradient.Enabled = false
	end
	local stroke = label:FindFirstChildOfClass("UIStroke")
	if stroke then
		self.owner:_save(stroke, { "Color" })
	end
	self.depthZoneLabel, self.depthZoneStroke = label, stroke
	self.depthZoneScale = self.owner:_scale(label)
	self.depthZoneBaseScale = self.depthZoneScale.Scale
	self.depthFade, self.depthFadeProperties = 0, {}
	local function track(instance, property)
		self.owner:_save(instance, { property })
		table.insert(self.depthFadeProperties, { instance = instance, property = property, base = instance[property] })
	end
	for _, text in { self.value, label } do
		track(text, "TextTransparency")
		track(text, "TextStrokeTransparency")
		local textStroke = text:FindFirstChildOfClass("UIStroke")
		if textStroke then
			track(textStroke, "Transparency")
		end
	end
end

function FishingSequenceInfo:SetDepthCastDisplay(depthProgress, zone, settledAt)
	self.depthCastValue = 1 + LUCK_PER_DEPTH_ZONE * depthProgress
	self.depthZone = zone
	self.depthCastSettledAt = settledAt
end

function FishingSequenceInfo:_updateDepthCast(now, blocked)
	if not self.depthCastValue or self.depthCastFinished then
		return
	end
	local settledAt = self.depthCastSettledAt
	local fade = if settledAt then math.clamp((now - settledAt - DEPTH_CAST_HOLD) / DEPTH_CAST_FADE, 0, 1) else 0
	local visible = not blocked and fade < 1
	local zone, label = self.depthZone, self.depthZoneLabel
	if visible and not self.luck.Visible then
		self.pulseAt = now
	end
	self.luck.Visible, label.Visible = visible, visible and zone ~= nil
	if label.Visible then
		if self.depthZoneId ~= zone.ZoneId then
			self.depthZoneId, self.depthZoneChangedAt = zone.ZoneId, now
			local color = Color3.fromHex(ZONE_COLORS[zone.ZoneId] or "FFFFFF"):Lerp(Color3.new(1, 1, 1), 0.32)
			local strokeColor = color:Lerp(Color3.new(0, 0, 0), 0.68)
			label.Text, label.TextColor3, label.TextStrokeColor3 = zone.DisplayName, color, strokeColor
			if self.depthZoneStroke then
				self.depthZoneStroke.Color = strokeColor
			end
		end
		local t = math.clamp((now - self.depthZoneChangedAt) / 0.35, 0, 1)
		self.depthZoneScale.Scale = self.depthZoneBaseScale * (1 + 0.3 * (1 - t) ^ 2 * math.cos(t * math.pi))
	end
	-- CatchChance clones the meter, so restore its authored opacity before handing off.
	fade = if visible then fade else 0
	if fade ~= self.depthFade then
		self.depthFade = fade
		for _, entry in self.depthFadeProperties do
			entry.instance[entry.property] = entry.base + (1 - entry.base) * fade
		end
	end
	if visible then
		self:SetLuck(self.depthCastValue, now, true)
	else
		self.depthCastFinished = true
	end
end

function FishingSequenceInfo:SetLuck(value, now, immediate)
	if self.destroyed then
		return
	end
	local target = tonumber(value)
	if not target or target ~= target or target <= 0 or target == math.huge
		or (target == self.target and (not immediate or self.shown == target))
	then
		return
	end
	if immediate then
		self.startedAt = nil
		self.from, self.shown, self.target = target, target, target
		self:_updateLuck(now)
		return
	end
	self:_updateLuck(now)
	self.from, self.target, self.startedAt = self.shown, target, now
end

function FishingSequenceInfo:_updateLuck(now)
	if self.startedAt then
		local alpha = math.clamp((now - self.startedAt) / 0.6, 0, 1)
		local eased = 1 - (1 - alpha) ^ 3
		self.shown = if alpha == 1 then self.target else self.from + (self.target - self.from) * eased
	end
	local whole = math.floor(self.shown + 1e-6)
	local step = math.floor(self.shown * 10 + 1e-6)
	local wholeChanged, stepChanged = whole ~= self.lastWhole, step ~= self.lastStep
	self.lastWhole, self.lastStep = whole, step
	if wholeChanged then
		self.pulseAt = now
		if self.depthCast then
			self:_setLuckColor(math.clamp(whole, 1, #LUCK_COLORS))
		end
	end
	if self.audioReady and self.luck.Visible and self.owner.phase ~= "Preparing" and (wholeChanged or stepChanged) then
		-- 每次采样只提示当前档位，整数优先；静音时也消费变化，不延迟补播。
		if wholeChanged then
			self.owner:_sound("LuckWhole", nil, math.min(1 + math.max(whole - 1, 0) * 0.06, 1.8))
		else
			local fraction = math.clamp(self.shown - whole, 0, 1)
			local pitch = fraction * 0.5 + 0.9 + math.min(math.max(whole - 1, 0), 6) * 0.05
			self.owner:_sound("LuckTick", nil, pitch)
		end
	end
	if self.depthCast then
		-- Keep the linear counter for pulse, color and sound cues.
		local depthProgress = (self.shown - 1) / LUCK_PER_DEPTH_ZONE
		local luck = 1 + LUCK_PER_DEPTH_ZONE * (DEPTH_LUCK_GROWTH ^ depthProgress - 1) / (DEPTH_LUCK_GROWTH - 1)
		local displayLuck = if luck >= 100 then math.round(luck) else luck
		if self.displayLuck ~= displayLuck then
			self.displayLuck = displayLuck
			local number = if luck >= 100 then NumberUtil.FormatNumberWithComma(displayLuck)
				else string.format("%.2f", luck)
			self.value.Text = number .. "X LUCK"
		end
	else
		self.value.Text = string.format("%.0fX", math.ceil(self.shown))
	end
	local progress = if self.pulseAt then math.clamp((now - self.pulseAt) / 0.5, 0, 1) else 1
	local strength = (1 - progress) ^ 2
	self.scale.Scale = self.baseScale * (1 + 0.45 * strength * math.cos(progress * math.pi * 4))
	local glowTransparency = self.glowTransparency + (0.55 - self.glowTransparency) * strength
	self.glow.BackgroundTransparency = glowTransparency + (1 - glowTransparency) * (self.depthFade or 0)
end

function FishingSequenceInfo.FillReveal(reveal, item, weight, mutation, isNew)
	local nameRow = child(reveal, "Name", "Frame")
	local nameLabel = child(nameRow, "Label", "TextLabel")
	local badge = nameRow:FindFirstChild("New")
	if badge then
		badge.Visible = isNew == true
	end
	nameLabel.Text = item.DisplayName
	nameLabel.TextColor3 = RarityPresentation.GetColor(item.Rarity)
	local weightRow = child(reveal, "Weight", "Frame")
	local weightText = ItemStatUtil.FormatFishWeight(item, weight)
	child(weightRow, "Label", "TextLabel").Text = weightText or ""
	weightRow.Visible = weightText ~= nil
	local mutationId = MutationDataUtil.NormalizeMutationId(mutation)
	local mutationRow = child(reveal, "Mutation", "Frame")
	local visible = false
	for _, id in MUTATION_LABEL_IDS do
		local label = child(mutationRow, "MutationLabel_" .. id, "TextLabel")
		label.Visible = id == mutationId
		visible = visible or label.Visible
	end
	local legacy = mutationRow:FindFirstChild("Label")
	if legacy then
		legacy.Visible = false
	end
	mutationRow.Visible = visible
	child(reveal, "Rarity", "Frame").Visible = false
	local incomeRow = child(reveal, "Income", "Frame")
	incomeRow.Visible, nameRow.Visible = true, true
	local bestBaseCps
	if PlotFishIncome.UsesPercentageCps(item.Rarity) then
		local player = game:GetService("Players").LocalPlayer
		bestBaseCps = player and player:GetAttribute(PlotFishIncome.BEST_CPS_ATTRIBUTE)
	end
	local income = PlotFishIncome.GetCpsPrice(item, MutationDataUtil.GetEarnCashRate(mutation), bestBaseCps, weight)
	child(incomeRow, "Label", "TextLabel").Text = "$" .. NumberUtil.FormatItemPriceCompact(income) .. "/s"
end

function FishingSequenceInfo:_showCatch(bite, confettiOptions)
	if self.revealedBite == bite then
		return
	end
	local item = bite.fishConfig or { DisplayName = bite.template.Name, CpsPrice = 0 }
	FishingSequenceInfo.FillReveal(self.reveal, item, bite.catchWeight, bite.mutationId, bite.isNewDiscovery)
	if not self.originalNameGradients then
		self.originalNameGradients = {}
		for _, childInstance in self.name:GetChildren() do
			if childInstance:IsA("UIGradient") then
				table.insert(self.originalNameGradients, childInstance)
				childInstance.Parent = nil
			end
		end
	end
	GuiUtil.SetRarityGradient(self.name, item.Rarity or "Common")
	self.revealedBite = bite
	self.owner:_celebrateCatch(bite, confettiOptions)
end

function FishingSequenceInfo:Update(now, bite, guideVisible: boolean?)
	if self.destroyed then
		return
	end
	local timeline = bite and bite.timeline
	local phase = timeline and timeline.phase
	local timing = timeline and (timeline.liftTiming or LiftMotion.Timing(Config.Bite, bite.isEgg))
	local revealAt = if timing then (if bite.isEgg then timing.riseEnd else timing.landAt) else 0
	local revealed = phase == "Caught" or (phase == "Lifting" and now - timeline.startedAt >= revealAt)
	if self.shadowBite ~= bite then
		self.shadowBite, self.shadowSeen = bite, false
	end
	if bite and not bite.isEgg and bite.wasVisible and (bite.appearanceFade or 0) < 1 then
		self.shadowSeen = true
	end
	local target = FishingChanceReveal.GetTarget(bite, revealed)
	-- A hidden guide can hand off to the starting number while the hook is being confirmed.
	local guideHandOff = guideVisible == false and phase == "Struggling" and timeline.awaitingHook
	local preview = self.shadowSeen and guideVisible ~= true
		and (phase == "Approaching" or phase == "Holding" or phase == "Nibbling" or phase == "Bite" or guideHandOff)
	local blocked = revealed or target ~= nil or self.shadowSeen
	if self.depthCast then
		self:_updateDepthCast(now, blocked or phase == "Bite" or phase == "Struggling"
			or (self.owner.phase ~= "Flying" and self.owner.phase ~= "Waiting"))
	else
		self.luck.Visible = self.showLuck and not blocked
	end
	self.reveal.Visible = revealed
	self:_updateLuck(now)
	if preview or target then
		self.chance = self.chance or FishingChanceReveal.new(self.luck)
		local multiplier = if target and target == bite.revealChanceDenominator
			then self.owner.revealDenominatorMultiplier else nil
		local tickProgress, revealStrength, strongReveal =
			self.chance:Update(now, bite, target, revealed, revealAt, multiplier)
		if tickProgress then
			self.owner:_sound("LuckTick", 0.22 + 0.12 * tickProgress, 0.92 + 0.8 * tickProgress)
		elseif revealStrength then
			local impact = Config.Sounds.CatchRevealImpact
			self.owner:_sound("CatchRevealImpact", impact.Volume + 0.34 * revealStrength, impact.Pitch - 0.28 * revealStrength)
			if strongReveal then
				self.owner:_sound("CatchRevealBurst", Config.Sounds.CatchRevealBurst.Volume + 0.15 * revealStrength)
			end
		end
	elseif self.chance then
		self.chance:Hide()
	end
	self.audioReady = true
	if revealed then
		self:_showCatch(bite, if target then self.chance.confettiOptions else nil)
	else
		self.revealedBite = nil
		if self.newBadge then
			self.newBadge.Visible = false
		end
	end
end

function FishingSequenceInfo:Destroy()
	if self.createdZoneLabel then
		self.createdZoneLabel:Destroy()
		self.createdZoneLabel = nil
	end
	if self.chance then
		self.chance:Destroy()
		self.chance = nil
	end
	if self.originalNameGradients then
		GuiUtil.ClearGradeint(self.name)
		for _, gradient in self.originalNameGradients do
			gradient.Parent = self.name
		end
		self.originalNameGradients = nil
	end
	self.destroyed = true
end

return FishingSequenceInfo
