local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local GuiUtil = require(ReplicatedStorage.Modules.GuiUtil)
local ItemStatUtil = require(ReplicatedStorage.Modules.ItemStatUtil)
local MutationDataUtil = require(ReplicatedStorage.Modules.MutationDataUtil)
local NumberUtil = require(ReplicatedStorage.Modules.NumberUtil)
local PlotFishIncome = require(ReplicatedStorage.Modules.PlotFishIncome)

local FishTitleUtil = {}

local MUTATION_LABEL_IDS = { "Golden", "Diamond", "Mint", "Rainbow" }

type FishTitleItem = {
	DisplayName: string,
	CpsPrice: number,
	Rarity: string?,
	DefaultWeight: number?,
	ModelDefaultScale: number?,
}

local function findLabel(frame: Instance, name: string): TextLabel?
	local label = frame:FindFirstChild(name)
	return if label and label:IsA("TextLabel") then label else nil
end

function FishTitleUtil.Create(titleGui: Instance?, item: FishTitleItem, mutationId: unknown, owner: Player?, actualWeight: number?, inPlot: boolean?, deferIncome: boolean?): (BillboardGui?, (() -> ())?)
	local template = titleGui and titleGui:FindFirstChild("FishTitleTemplate")
	if not template or not template:IsA("BillboardGui") then
		return nil, nil
	end

	local title = template:Clone()
	local frame = title:FindFirstChild("Frame")
	if not frame then
		title:Destroy()
		return nil, nil
	end

	local nameLabel = findLabel(frame, "NameLabel")
	if nameLabel then
		nameLabel.Text = item.DisplayName
		GuiUtil.SetRarityGradient(nameLabel, item.Rarity)
	end

	local weightLabel = findLabel(frame, "WeightLabel")
	if weightLabel then
		local weightText = ItemStatUtil.FormatFishWeight(item, actualWeight)
		weightLabel.Text = weightText or ""
		weightLabel.Visible = weightText ~= nil
	end

	local normalizedId = MutationDataUtil.NormalizeMutationId(mutationId)
	local cpsLabel = findLabel(frame, "CpsLabel")
	local playIncome
	if cpsLabel then
		local usesPercentageCps = PlotFishIncome.UsesPercentageCps(item.Rarity)
		local ratioText = if usesPercentageCps then string.format(" (%g%%)", item.CpsPrice * 100) else ""
		local progress = if deferIncome then 0 else 1
		local function refreshIncome()
			local base = owner and owner:GetAttribute(PlotFishIncome.BEST_CPS_ATTRIBUTE)
			local cpsPrice = PlotFishIncome.GetCpsPrice(item, MutationDataUtil.GetEarnCashRate(normalizedId), base, actualWeight)
			if inPlot and owner then
				cpsPrice *= owner:GetAttribute(PlotFishIncome.MULTIPLIER_ATTRIBUTE) or 1
			end
			cpsLabel.Text = "$" .. NumberUtil.FormatItemPriceCompact(cpsPrice * progress) .. "/s" .. ratioText
		end
		refreshIncome()
		if deferIncome then
			playIncome = function()
				local counter = Instance.new("NumberValue")
				counter.Parent = cpsLabel
				counter.Changed:Connect(function(value)
					progress = value
					refreshIncome()
				end)
				local count = TweenService:Create(counter, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Value = 1 })
				count.Completed:Once(function(state)
					if state ~= Enum.PlaybackState.Completed or not cpsLabel.Parent then
						return
					end
					counter:Destroy()
					local scale = Instance.new("UIScale")
					scale.Scale, scale.Parent = 1.08, cpsLabel
					local settle = TweenService:Create(scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
					settle.Completed:Once(function()
						scale:Destroy()
					end)
					settle:Play()
				end)
				count:Play()
			end
		end
		if owner and (usesPercentageCps or inPlot) then
			local baseChanged = if usesPercentageCps
				then owner:GetAttributeChangedSignal(PlotFishIncome.BEST_CPS_ATTRIBUTE):Connect(refreshIncome) else nil
			local multiplierChanged = if inPlot
				then owner:GetAttributeChangedSignal(PlotFishIncome.MULTIPLIER_ATTRIBUTE):Connect(refreshIncome) else nil
			title.Destroying:Once(function()
				if baseChanged then
					baseChanged:Disconnect()
				end
				if multiplierChanged then
					multiplierChanged:Disconnect()
				end
			end)
		end
		cpsLabel.Visible = true
	end

	for _, id in MUTATION_LABEL_IDS do
		local label = findLabel(frame, "MutationLabel_" .. id)
		if label then
			label.Visible = id == normalizedId
		end
	end
	return title, playIncome
end

return FishTitleUtil
