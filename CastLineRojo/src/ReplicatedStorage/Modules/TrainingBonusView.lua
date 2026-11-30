local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local ButtonAnimation = require(script.Parent.ButtonAnimation)
local Config = require(script.Parent.TrainingConfig)
local SoundHelper = require(script.Parent.SoundHelper)
local Theme = require(script.Parent.TrainingBonusTheme)

local BonusView = {}
BonusView.__index = BonusView

local MULTIPLIER_TEXT = "×" .. Config.BonusMultiplier
local OFFER_WARNING_SECONDS = 1.5
local OFFER_FADE_SECONDS = 0.5

local function findSound(folder, name)
	local sound = folder and folder:FindFirstChild(name)
	return if sound and sound:IsA("Sound") then sound else nil
end

function BonusView.GetScale(safeHeight)
	return math.clamp(safeHeight / 640, 0.92, 1.5)
end

local function round(object, thickness)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = object
	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Thickness = thickness
	stroke.Color = Theme.Outline
	stroke.Parent = object
	return stroke
end

local function drawText(object, gui, maxSize)
	object.FontFace = gui.XPBar.XPLabel.FontFace
	object.TextColor3 = Theme.Light
	object.TextScaled = true
	local limits = Instance.new("UITextSizeConstraint")
	limits.MaxTextSize = maxSize
	limits.Parent = object

	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	stroke.Thickness = 2
	stroke.Color = Theme.Outline
	stroke.Parent = object
	return stroke, limits
end

function BonusView.new(gui, stopButton, onClaim, onConfirmed)
	local countdown = Instance.new("TextLabel")
	countdown.Name = "TrainingBonusCountdown"
	countdown.AnchorPoint = Vector2.new(0.5, 1)
	countdown.Size = UDim2.fromOffset(128, 28)
	countdown.BackgroundColor3 = Theme.Dark
	countdown.BackgroundTransparency = 0.12
	countdown.BorderSizePixel = 0
	countdown.Visible = false
	countdown.ZIndex = 62
	local outline = round(countdown, 2)
	outline.Color = Theme.Accent
	local countdownTextStroke, countdownTextLimit = drawText(countdown, gui, 20)
	countdown.Parent = gui.Effects
	local sounds = ReplicatedStorage:FindFirstChild("Sound")
	local guiSounds = sounds and sounds:FindFirstChild("Gui")
	local impactSound = findSound(guiSounds, "TrainingBonusImpact")
	local offerSound = findSound(guiSounds, "TrainingBonusOffer")
	local soundsToPreload = {}
	if impactSound then
		table.insert(soundsToPreload, impactSound)
	end
	if offerSound then
		table.insert(soundsToPreload, offerSound)
	end
	if #soundsToPreload > 0 then
		task.spawn(function()
			ContentProvider:PreloadAsync(soundsToPreload)
		end)
	end

	return setmetatable({
		gui = gui,
		stopButton = stopButton,
		countdown = countdown,
		countdownOutline = outline,
		countdownTextStroke = countdownTextStroke,
		countdownTextLimit = countdownTextLimit,
		onClaim = onClaim,
		onConfirmed = onConfirmed,
		impactSound = impactSound,
		offerSound = offerSound,
		random = Random.new(),
	}, BonusView)
end

function BonusView:_showOffer(id)
	if self.button then
		self.button:Destroy()
	end
	local button = Instance.new("TextButton")
	button.Name = "TrainingBonusButton"
	button.Text = ""
	button.AutoButtonColor = false
	button.BorderSizePixel = 0
	button.BackgroundTransparency = 1
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.ZIndex = 63
	local side = if self.random:NextInteger(0, 1) == 0 then -1 else 1
	button.Position = UDim2.fromScale(0.5 + side * self.random:NextNumber(0.20, 0.24),
		self.random:NextNumber(0.40, 0.51))

	local face = Instance.new("Frame")
	face.Name = "Face"
	face.Size = UDim2.fromScale(1, 1)
	face.BackgroundColor3 = Color3.new(1, 1, 1)
	face.BorderSizePixel = 0
	face.ZIndex = button.ZIndex
	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new(Theme.GradientTop, Theme.GradientBottom)
	gradient.Rotation = 90
	gradient.Parent = face
	self.buttonBorder = round(face, 3)
	face.Parent = button

	local text = Instance.new("TextLabel")
	text.Name = "Multiplier"
	text.Text = MULTIPLIER_TEXT
	text.AnchorPoint = Vector2.new(0.5, 0.5)
	text.Position = UDim2.fromScale(0.5, 0.5)
	text.Size = UDim2.fromScale(0.82, 0.57)
	text.BackgroundTransparency = 1
	text.ZIndex = button.ZIndex + 1
	self.buttonTextStroke = drawText(text, self.gui, 66)
	text.Parent = button
	self.buttonFace, self.buttonText = face, text

	button.Activated:Connect(function()
		if self.onClaim(id) then
			self:_playBurst(button)
			if self.impactSound then
				SoundHelper.PlaySound(self.impactSound)
			end
		end
	end)
	button.Parent = self.gui.Effects
	ButtonAnimation.SetUpPress(button, false, true)
	self.button, self.offerId = button, id
end

local function burstFrame(parent, name, size, color)
	local frame = Instance.new("Frame")
	frame.Name = name
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.Size = size
	frame.BackgroundColor3 = color
	frame.BorderSizePixel = 0
	frame.ZIndex = parent.ZIndex
	frame.Parent = parent
	return frame
end

function BonusView:_playBurst(button)
	if self.burst then
		self.burst:Destroy()
	end

	local diameter = button.Size.X.Offset
	local burst = Instance.new("Frame")
	burst.Name = "TrainingBonusBurst"
	burst.AnchorPoint = button.AnchorPoint
	burst.Size = button.Size
	burst.Position = button.Position
	burst.BackgroundTransparency = 1
	burst.ZIndex = 65
	burst.Parent = self.gui.Effects
	self.burst = burst

	local flash = burstFrame(burst, "Flash", UDim2.fromScale(0.72, 0.72), Theme.Light)
	local flashEdge = round(flash, math.max(2, diameter * 0.025))
	flashEdge.Color = Theme.Light
	local flashAnimation = TweenInfo.new(0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(flash, flashAnimation, {
		Size = UDim2.fromScale(1.28, 1.28),
		BackgroundTransparency = 1,
	}):Play()
	TweenService:Create(flashEdge, flashAnimation, { Transparency = 1 }):Play()

	local ring = burstFrame(burst, "Ring", UDim2.fromScale(0.82, 0.82), Theme.Accent)
	ring.BackgroundTransparency = 1
	local stroke = round(ring, diameter * 0.065)
	stroke.Color = Theme.Accent
	local animation = TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(ring, animation, { Size = UDim2.fromScale(1.9, 1.9) }):Play()
	TweenService:Create(stroke, animation, { Transparency = 1, Thickness = 1 }):Play()

	local scatter = TweenInfo.new(0.43, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
	for index = 1, 12 do
		local angle = index * math.pi / 6 + self.random:NextNumber(-0.13, 0.13)
		local direction = Vector2.new(math.cos(angle), math.sin(angle))
		local bright = index % 2 == 0
		local length = diameter * (if bright then 0.23 else 0.12)
		local width = math.max(3, diameter * (if bright then 0.055 else 0.038))
		local spark = burstFrame(burst, "Spark", UDim2.fromOffset(length, width), if bright then Theme.Light else Theme.Accent)
		spark.Position = UDim2.new(0.5, direction.X * diameter * 0.29, 0.5, direction.Y * diameter * 0.29)
		spark.Rotation = math.deg(angle)
		spark.ZIndex = burst.ZIndex + 1
		local distance = diameter * self.random:NextNumber(0.78, 1.08)
		TweenService:Create(spark, scatter, {
			Position = UDim2.new(0.5, direction.X * distance, 0.5, direction.Y * distance),
			Size = UDim2.fromOffset(length * 0.35, width * 0.55),
			BackgroundTransparency = 1,
		}):Play()
	end

	task.delay(0.45, function()
		if self.burst == burst then
			self.burst = nil
			burst:Destroy()
		end
	end)
end

function BonusView:Update(offer, active, now, canClaim, scale)
	local remaining = active and active.endsAt - now or 0
	local countdown = self.countdown
	countdown.Visible = remaining > 0
	if remaining > 0 then
		countdown.Text = string.format("%s XP · %.1fs", MULTIPLIER_TEXT, math.ceil(remaining * 10) / 10)
		countdown.Size = UDim2.fromOffset(math.round(142 * scale), math.round(32 * scale))
		self.countdownOutline.Thickness = 2 * scale
		self.countdownTextStroke.Thickness = 2 * scale
		self.countdownTextLimit.MaxTextSize = math.round(20 * scale)
		local stopTop = self.stopButton.AbsolutePosition.Y - self.gui.Effects.AbsolutePosition.Y
		countdown.Position = UDim2.new(0.5, 0, 0, stopTop - math.round(8 * scale))
		if self.activeId ~= active.id then
			self.activeId = active.id
			countdown.TextColor3 = Theme.Light
			TweenService:Create(countdown, TweenInfo.new(0.25), { TextColor3 = Theme.Accent }):Play()
			self.onConfirmed(active.endsAt)
		end
	end

	if offer and offer.expiresAt > now and remaining <= 0 then
		if self.offerId ~= offer.id then
			self:_showOffer(offer.id)
		end
		local offerRemaining = offer.expiresAt - now
		if canClaim and offerRemaining > OFFER_FADE_SECONDS and offer.id > (self.lastAnnouncedOfferId or 0) then
			self.lastAnnouncedOfferId = offer.id
			if self.offerSound then
				SoundHelper.PlaySound(self.offerSound)
			end
		end
		local size = math.round(88 * scale)
		local fade = 1 - math.clamp(offerRemaining / OFFER_FADE_SECONDS, 0, 1)
		local age = math.max(0, Config.BonusOfferSeconds - offerRemaining)
		local warningAge = math.max(0, OFFER_WARNING_SECONDS - offerRemaining)
		local borderPulse = 0.5 - 0.5 * math.cos(warningAge * 4 * math.pi)
		self.button.Size = UDim2.fromOffset(size, size)
		self.button.Interactable = canClaim
		self.buttonFace.BackgroundTransparency = fade
		self.buttonText.TextTransparency = fade
		self.buttonText.Rotation = 3 * math.sin(age * 2 * math.pi)
		self.buttonBorder.Thickness = 3 * scale
		self.buttonBorder.Color = Theme.Outline:Lerp(Theme.Accent, 0.82 * borderPulse)
		self.buttonTextStroke.Thickness = 2.5 * scale
		self.buttonBorder.Transparency = fade
		self.buttonTextStroke.Transparency = fade
	elseif self.button then
		self.button:Destroy()
		self.button, self.offerId = nil, nil
	end
end

function BonusView:Clear()
	if self.button then
		self.button:Destroy()
	end
	if self.burst then
		self.burst:Destroy()
	end
	self.button, self.offerId, self.activeId, self.burst = nil, nil, nil, nil
	self.countdown.Visible = false
end

return BonusView
