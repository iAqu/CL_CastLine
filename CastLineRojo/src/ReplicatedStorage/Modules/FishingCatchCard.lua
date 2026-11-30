local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

local ButtonAnimation = require(script.Parent.ButtonAnimation)
local NumberUtil = require(script.Parent.NumberUtil)

local FishingCatchCard = {}
FishingCatchCard.__index = FishingCatchCard

function FishingCatchCard.new(template: ScreenGui, onPlace, onLater)
	local gui = Instance.new("ScreenGui")
	gui.Name = "FishingCatchCard"
	gui.Enabled = false
	gui.ResetOnSpawn = false
	gui.DisplayOrder = template.DisplayOrder - 1
	gui.ScreenInsets = template.ScreenInsets

	local frame = template.Frame:Clone()
	frame.AnchorPoint = Vector2.new(0.5, 1)
	frame.Position = UDim2.fromScale(0.5, 0.76)
	frame.Size = UDim2.new(0.44, 0, 0, 116)
	frame.Active = false
	frame.Top:Destroy()
	frame.Title:Destroy()
	frame.bg:Destroy()
	frame.UIAspectRatioConstraint:Destroy()
	frame.UISizeConstraint.MinSize = Vector2.new(272, 116)
	frame.UISizeConstraint.MaxSize = Vector2.new(384, 116)
	frame.Parent = gui

	local name = frame.ConfirmTextLabel
	name.Name = "FishName"
	name.Position = UDim2.fromScale(0.5, 0.20)
	name.Size = UDim2.new(0.9, 0, 0, 28)
	name.RichText = false
	name.TextScaled = true
	name.TextColor3 = Color3.new(1, 1, 1)
	local income = name:Clone()
	income.Name = "Income"
	income.Position = UDim2.fromScale(0.5, 0.42)
	income.Size = UDim2.new(0.9, 0, 0, 20)
	income.TextColor3 = Color3.fromHex("75FF26")
	income.Parent = frame

	local place, later = frame.ConfirmButton, frame.CancelButton
	place.Name, later.Name = "Place", "Later"
	place.TextLabel.Text, later.TextLabel.Text = "Place", "Later"
	place.Size, later.Size = UDim2.new(0.42, 0, 0, 44), UDim2.new(0.42, 0, 0, 44)
	place.Position, later.Position = UDim2.fromScale(0.27, 0.74), UDim2.fromScale(0.73, 0.74)
	place.NextSelectionRight, later.NextSelectionLeft = later, place
	ButtonAnimation.SetUpPress(place)
	ButtonAnimation.SetUpPress(later)
	place.Activated:Connect(onPlace)
	later.Activated:Connect(onLater)
	gui.Parent = template.Parent

	return setmetatable({ gui = gui, name = name, income = income, place = place, later = later }, FishingCatchCard)
end

function FishingCatchCard:UpdateFocus()
	local selected = GuiService.SelectedObject
	local hasFocus = selected and selected:IsDescendantOf(self.gui)
	if self.gui.Enabled and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
		if not hasFocus and self.place.Interactable then
			self.previousSelection = selected or self.previousSelection
			GuiService.GuiNavigationEnabled = true
			GuiService.SelectedObject = self.place
		end
	elseif hasFocus then
		local previous = self.previousSelection
		GuiService.SelectedObject = if previous and previous:IsDescendantOf(game) and previous.Selectable then previous else nil
		self.previousSelection = nil
	end
end

function FishingCatchCard:Hide()
	if self.gui.Enabled then
		local selected = GuiService.SelectedObject
		local restore = not selected or selected:IsDescendantOf(self.gui)
		local previous = self.previousSelection
		self.gui.Enabled = false
		if restore and previous and previous:IsDescendantOf(game) and previous.Selectable
			and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
		then
			GuiService.SelectedObject = previous
		end
		self.previousSelection = nil
	end
end

function FishingCatchCard:Show(name: string, rate: number, pending: boolean)
	self.name.Text = name
	self.income.Text = "$" .. NumberUtil.FormatItemPriceCompact(rate) .. "/s"
	local needsFocus = not self.gui.Enabled or (self.pending and not pending)
	self.pending = pending
	self.place.Interactable, self.later.Interactable = not pending, not pending
	if needsFocus then
		self.gui.Enabled = true
		self:UpdateFocus()
	end
end

return FishingCatchCard
