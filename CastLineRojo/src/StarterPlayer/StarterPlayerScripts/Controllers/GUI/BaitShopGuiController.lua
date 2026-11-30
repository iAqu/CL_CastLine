local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Modules = ReplicatedStorage.Modules
local Knit = require(ReplicatedStorage.Packages.Knit)
local Inventory = require(Modules.BaitInventory)
local Viewport = require(Modules.IndexItemViewport)
local ButtonAnimation = require(Modules.ButtonAnimation)
local CharacterUtil = require(Modules.CharacterUtil)
local Gate = require(Modules.GameplayInputGate)
local GuiAnimation = require(Modules.GuiAnimation)
local GuiUtil = require(Modules.GuiUtil)
local Notification = require(Modules.NotificationClient)
local NumberUtil = require(Modules.NumberUtil)
local Onboarding = require(Modules.FishingOnboarding)
local PlotUtil = require(Modules.PlotWorkspaceUtil)
local Popup = require(Modules.RodPopupView)
local Focus = require(Modules.RodShopFocus)
local ShopZone = require(Modules.RodShopZone)
local SoundHelper = require(Modules.SoundHelper)
local LoadingAttributes = require(ReplicatedFirst.LoadingAttributes)
local Data = ReplicatedFirst:WaitForChild("Data")
local Baits = require(Data:WaitForChild("BaitsData"))
local player = Players.LocalPlayer
local Controller = Knit.CreateController({ Name = "BaitShopGuiController" })

local ordered = {}
for _, bait in pairs(Baits) do
	table.insert(ordered, bait)
end
table.sort(ordered, function(a, b)
	return a.LayoutOrder < b.LayoutOrder
end)

local function getAnchor()
	local plot = PlotUtil.getPlotBySlot(player:GetAttribute("PlotSlotId"))
	return if plot and plot:GetAttribute("OwnerUserId") == player.UserId
		then ShopZone.GetAnchor(plot, "BaitShopAnchor")
		else nil
end

local function makeShop(anchor)
	local templates = ReplicatedStorage:FindFirstChild("PlotTemplates")
	local template = templates and templates:FindFirstChild("BaitShop")
	local circle = template and template:FindFirstChild("ActivationCircle")
	if not circle then
		return nil
	end
	local model = template:Clone()
	model:PivotTo(anchor.CFrame * circle.CFrame:ToObjectSpace(template:GetPivot()))
	model.Parent = Workspace
	return model
end

function Controller:KnitStart()
	local playerGui = player:WaitForChild("PlayerGui")
	local gui = playerGui:WaitForChild("BaitShopGui", 10)
	local popupGui = playerGui:WaitForChild("BaitUpgradeGui", 10)
	if not gui or not popupGui then
		warn("Bait shop GUI is unavailable")
		return
	end
	local top, list = gui.Main.Top, gui.Main.MainFrame.ScrollingFrame
	local template = list.BaitTemplate
	local panelScale = gui.Main.PhoneLandscapeScale
	local closeScale = top.CloseButton.PhoneLandscapeScale
	local function updateLayout()
		local size = gui.AbsoluteSize
		local usePhoneLayout = UserInputService.TouchEnabled
			and GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
			and size.X > size.Y
			and size.Y > 0
		panelScale.Scale = if usePhoneLayout then 1.1 else 1
		closeScale.Scale = 1 / panelScale.Scale
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateLayout)
	GuiService:GetPropertyChangedSignal("ViewportDisplaySize"):Connect(updateLayout)
	UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(updateLayout)
	updateLayout()

	local popup = Popup.new(popupGui, popupGui.BaitPopup, "Bait")
	local service, dataService = Knit.GetService("BaitShopService"), Knit.GetService("PlayerDataService")
	local cards, prompted = {}, {}
	local anchor, shop, inventory, balance
	local refreshAt, checkAt, generation = 0, 0, 0
	local inside, busy, refreshing = false, false, false
	local activeBait, popupUntil

	local function render()
		for id, card in pairs(cards) do
			local bait = Baits[id]
			local owned = inventory and inventory.ownedBaits[id]
			local isEquipped = inventory ~= nil and inventory.equippedBaitId == id
			local buyButton = card.BuyButton
			local canAfford = balance ~= nil and balance >= bait.Price
			buyButton.Gradient_CanBuy.Enabled = canAfford
			buyButton.Gradient_CannotBuy.Enabled = not canAfford
			buyButton.Visible = not owned
			buyButton.Interactable = inventory ~= nil and not busy and canAfford
			buyButton.Selectable = buyButton.Interactable
			card.EquipButton.Visible = owned == true and not isEquipped
			card.EquipButton.Interactable = not busy
			card.EquipButton.Selectable = card.EquipButton.Interactable
			card.EquipedButton.Visible = isEquipped == true
		end
	end

	service.InventoryChanged:Connect(function(result)
		generation += 1
		inventory = result
		render()
	end)

	local function refresh()
		if refreshing then
			return
		end
		refreshing = true
		local requested = generation
		service
			:GetState()
			:andThen(function(result)
				if result.ok and generation == requested then
					inventory = result
					render()
				end
			end)
			:catch(function()
				warn("Could not load bait inventory")
			end)
			:finally(function()
				refreshAt = os.clock() + 3
				refreshing = false
			end)
	end

	dataService.WinsChanged:Connect(function(value)
		balance = value
		render()
	end)
	task.spawn(function()
		local data = Knit.GetController("PlayerDataController"):GetData()
		if balance == nil and data then
			balance = data.Wins
			render()
		end
	end)

	local function act(id, buy)
		if busy or not inventory then
			return
		end
		busy = true
		render()
		local request = if buy then service:BuyBait(id) else service:EquipBait(id)
		request
			:andThen(function(result)
				if result.ok then
					inventory = result
					if buy then
						SoundHelper.PlayCashRegister()
					end
				else
					Notification.RedNotify(result.message)
				end
			end)
			:catch(function()
				Notification.RedNotify("Could not update your bait")
			end)
			:finally(function()
				busy = false
				render()
			end)
	end

	for _, bait in ipairs(ordered) do
		local id = bait.BaitID
		local asset, model = Inventory.GetAsset(id)
		if asset then
			local card = template:Clone()
			card.Name, card.LayoutOrder = id, bait.LayoutOrder
			GuiUtil.SetRarityGradient(card, bait.Rarity)
			local gradient = card:FindFirstChildWhichIsA("UIGradient")
			if gradient then
				gradient.Rotation = 90
			end
			card.NameLabel.Text = bait.DisplayName
			card.RarityLabel.Visible = false
			if bait.Icon == "nil" and model then
				card.RodImage.Visible = false
				Viewport.ShowModel(card, card.RodImage, model, true)
			else
				card.RodImage.Image = bait.Icon
			end
			card.Information.Luck.Label.Text = "Luck"
			card.Information.Luck.Counter.Text = tostring(bait.BaitPower)
			for _, row in card.Information:GetChildren() do
				if row.Name == "Weight" or row.Name == "Location" or row.Name == "Distance" then
					row.Visible = false
				end
			end
			card.PriceLabel.Visible = false
			card.BuyButton.TextLabel.Text = "$" .. NumberUtil.FormatItemPriceCompact(bait.Price)
			card.EquipedButton.Interactable, card.EquipedButton.Selectable = false, false
			ButtonAnimation.SetUp(card.BuyButton)
			ButtonAnimation.SetUp(card.EquipButton)
			card.BuyButton.Activated:Connect(function()
				act(id, true)
			end)
			card.EquipButton.Activated:Connect(function()
				act(id, false)
			end)
			card.Visible, card.Parent = true, list
			cards[id] = card
		end
	end

	local function close()
		GuiAnimation.CloseGui(gui)
	end
	top.CloseButton.Activated:Connect(close)

	local function open(id)
		if not gui.Enabled then
			render()
			GuiAnimation.ResetNavigationFocus(gui, top.CloseButton)
			GuiAnimation.OpenGui(gui)
			refresh()
		end
		local card = id and cards[id]
		if card then
			task.defer(function()
				if gui.Enabled then
					list.CanvasPosition = Vector2.new(
						Focus.CanvasOffset(
							list.CanvasPosition.X,
							card.AbsolutePosition.X,
							card.AbsoluteSize.X,
							list.AbsolutePosition.X,
							list.AbsoluteWindowSize.X,
							list.AbsoluteCanvasSize.X
						),
						0
					)
				end
			end)
		end
	end

	local function dismiss(immediate)
		activeBait = nil
		popup:Hide(immediate)
	end
	popupGui.BaitPopup.CloseButton.Activated:Connect(function()
		dismiss(false)
	end)
	popup.button.Activated:Connect(function()
		local bait, character = activeBait, player.Character
		local destination = bait and anchor and shop and ShopZone.GetEntryCFrame(anchor, character, shop)
		local root = character and character:FindFirstChild("HumanoidRootPart")
		dismiss(true)
		if destination and root and Workspace.CurrentCamera then
			CharacterUtil.TeleportTo(character, destination * root.CFrame:ToObjectSpace(character:GetPivot()))
			inside = true
			open(bait.BaitID)
		else
			Notification.RedNotify("Could not travel to the bait shop")
		end
	end)

	RunService.Heartbeat:Connect(function()
		local now = os.clock()
		if now < checkAt then
			return
		end
		checkAt = now + 0.1
		local found = getAnchor()
		if found ~= anchor then
			if shop then
				shop:Destroy()
			end
			anchor, inside = found, false
			shop = found and makeShop(found)
			if gui.Enabled then
				close()
			end
		end
		local loaded = player:GetAttribute(LoadingAttributes.LOADING_SCREEN_DONE) == true
		if loaded and not inventory and now >= refreshAt then
			refresh()
		end
		local character = player.Character
		local atShop = anchor and shop and ShopZone.Contains(anchor, character, ShopZone.ExitMargin)
		local blocked = not loaded
			or not Gate.IsWorldActionAllowed()
			or Gate.IsActive("Fishing")
			or Gate.IsActive("Training")
		if not atShop then
			inside = false
			if gui.Enabled then
				close()
			end
		elseif
			not inside
			and not blocked
			and GuiAnimation.IsAllPopupGuisClosed()
			and ShopZone.Contains(anchor, character, 0)
		then
			inside = true
			open()
		end

		local otherPopup = playerGui:FindFirstChild("UpgradePopupGui")
		local popupBlocked = blocked
			or not GuiAnimation.IsAllPopupGuisClosed()
			or (otherPopup and otherPopup.Enabled)
			or Onboarding.IsActiveStage(player:GetAttribute(Onboarding.StageAttribute))
		if activeBait then
			local seconds = popupUntil - now
			if popupBlocked or seconds <= 0 or (inventory and inventory.ownedBaits[activeBait.BaitID]) then
				dismiss(popupBlocked)
			else
				popup:Step(seconds)
			end
		elseif not popupBlocked and not popup.closing and shop and inventory and balance ~= nil then
			local highest = 0
			for id in pairs(inventory.ownedBaits) do
				if Baits[id] then
					highest = math.max(highest, Baits[id].LayoutOrder)
				end
			end
			for _, bait in ipairs(ordered) do
				if bait.LayoutOrder > highest and cards[bait.BaitID] then
					if not prompted[bait.BaitID] and balance >= bait.Price then
						prompted[bait.BaitID] = true
						activeBait, popupUntil = bait, now + 7
						popup:Show(bait)
					end
					break
				end
			end
		end
	end)
end

return Controller
