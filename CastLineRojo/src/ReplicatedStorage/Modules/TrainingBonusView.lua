local TweenService = game:GetService("TweenService")

local BonusView = {}
BonusView.__index = BonusView

local GOLD = Color3.fromRGB(255, 220, 90)
local PALE_GOLD = Color3.fromRGB(255, 244, 181)
local DARK_GOLD = Color3.fromRGB(81, 43, 13)
local TEXT_OUTLINE = Color3.fromRGB(22, 19, 16)

BonusView.Accent = GOLD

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
	stroke.Color = TEXT_OUTLINE
	stroke.Parent = object
	return stroke
end

local function drawText(object, gui, maxSize)
	object.FontFace = gui.XPBar.XPLabel.FontFace
	object.TextColor3 = Color3.new(1, 1, 1)
	object.TextScaled = true
	local limits = Instance.new("UITextSizeConstraint")
	limits.MaxTextSize = maxSize
	limits.Parent = object

	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	stroke.Thickness = 2
	stroke.Color = TEXT_OUTLINE
	stroke.Parent = object
	return stroke, limits
end

function BonusView.new(gui, stopButton, onClaim, onConfirmed)
	local countdown = Instance.new("TextLabel")
	countdown.Name = "TrainingBonusCountdown"
	countdown.AnchorPoint = Vector2.new(0.5, 1)
	countdown.Size = UDim2.fromOffset(128, 28)
	countdown.BackgroundColor3 = DARK_GOLD
	countdown.BackgroundTransparency = 0.12
	countdown.BorderSizePixel = 0
	countdown.Visible = false
	countdown.ZIndex = 62
	local outline = round(countdown, 2)
	outline.Color = GOLD
	local countdownTextStroke, countdownTextLimit = drawText(countdown, gui, 20)
	countdown.Parent = gui.Effects

	return setmetatable({
		gui = gui,
		stopButton = stopButton,
		countdown = countdown,
		countdownOutline = outline,
		countdownTextStroke = countdownTextStroke,
		countdownTextLimit = countdownTextLimit,
		onClaim = onClaim,
		onConfirmed = onConfirmed,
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
	gradient.Color = ColorSequence.new(PALE_GOLD, Color3.fromRGB(240, 160, 20))
	gradient.Rotation = 90
	gradient.Parent = face
	self.buttonBorder = round(face, 3)
	face.Parent = button

	local text = Instance.new("TextLabel")
	text.Name = "Multiplier"
	text.Text = "×2"
	text.AnchorPoint = Vector2.new(0.5, 0.5)
	text.Position = UDim2.fromScale(0.5, 0.5)
	text.Size = UDim2.fromScale(0.82, 0.57)
	text.BackgroundTransparency = 1
	text.ZIndex = button.ZIndex + 1
	self.buttonTextStroke = drawText(text, self.gui, 66)
	text.Parent = button
	self.buttonFace, self.buttonText = face, text

	button.Activated:Connect(function()
		self.onClaim(id)
	end)
	local scale = Instance.new("UIScale")
	scale.Scale = 0.75
	scale.Parent = button
	button.Parent = self.gui.Effects
	TweenService:Create(scale, TweenInfo.new(0.28, Enum.EasingStyle.Back), { Scale = 1 }):Play()
	self.button, self.offerId = button, id
end

function BonusView:_playRing(button)
	local ring = Instance.new("Frame")
	ring.Name = "TrainingBonusRing"
	ring.AnchorPoint = button.AnchorPoint
	ring.Size = button.Size
	ring.Position = button.Position
	ring.BackgroundTransparency = 1
	ring.ZIndex = 63
	local diameter = button.Size.X.Offset
	local stroke = round(ring, diameter * 0.04)
	stroke.Color = GOLD
	ring.Parent = self.gui.Effects
	self.ring = ring
	local animation = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local expanded = diameter * 1.7
	TweenService:Create(ring, animation, { Size = UDim2.fromOffset(expanded, expanded) }):Play()
	local fade = TweenService:Create(stroke, animation, { Transparency = 1, Thickness = 1 })
	fade.Completed:Once(function()
		if self.ring == ring then
			self.ring = nil
			ring:Destroy()
		end
	end)
	fade:Play()
end

function BonusView:Update(offer, active, now, canClaim, scale)
	local remaining = active and active.endsAt - now or 0
	local countdown = self.countdown
	countdown.Visible = remaining > 0
	if remaining > 0 then
		countdown.Text = string.format("×2 XP · %.1fs", math.ceil(remaining * 10) / 10)
		countdown.Size = UDim2.fromOffset(math.round(142 * scale), math.round(32 * scale))
		self.countdownOutline.Thickness = 2 * scale
		self.countdownTextStroke.Thickness = 2 * scale
		self.countdownTextLimit.MaxTextSize = math.round(20 * scale)
		local stopTop = self.stopButton.AbsolutePosition.Y - self.gui.Effects.AbsolutePosition.Y
		countdown.Position = UDim2.new(0.5, 0, 0, stopTop - math.round(8 * scale))
		if self.activeId ~= active.id then
			self.activeId = active.id
			if self.button and self.offerId == active.id then
				self:_playRing(self.button)
			end
			countdown.TextColor3 = Color3.new(1, 1, 1)
			TweenService:Create(countdown, TweenInfo.new(0.25), { TextColor3 = GOLD }):Play()
			self.onConfirmed(active.endsAt)
		end
	end

	if offer and offer.expiresAt > now and remaining <= 0 then
		if self.offerId ~= offer.id then
			self:_showOffer(offer.id)
		end
		local size = math.round(88 * scale)
		local fade = 1 - math.clamp(offer.expiresAt - now, 0, 1)
		self.button.Size = UDim2.fromOffset(size, size)
		self.button.Interactable = canClaim
		self.buttonFace.BackgroundTransparency = fade
		self.buttonText.TextTransparency = fade
		self.buttonBorder.Thickness = 3 * scale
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
	if self.ring then
		self.ring:Destroy()
	end
	self.button, self.offerId, self.activeId, self.ring = nil, nil, nil, nil
	self.countdown.Visible = false
end

return BonusView
