local harness = require("./helpers/RodShopControllerHarness")
local initial = { ok = true, ownedRods = { a = true }, equippedRodId = "a" }
local purchased = { ok = true, ownedRods = { a = true, b = true }, equippedRodId = "b" }

local h = harness()
assert(h.controller:IsReady())
h.controller:OpenForRod("b")
h.controller:OpenForRod("b")
assert(#h.requests == 1 and h.teleports == 1, "Double click must not duplicate a pending open")
assert(h.gui.Enabled and h.status == "Loading..." and not h:getCard("b"))
h.service.InventoryChanged:Fire(purchased)
h.requests[1](initial)
assert(h.teleports == 1 and h.gui.Enabled, "Hint must teleport and open")
assert(h.list.CanvasPosition.Y == 350, "Hint must center its original target card")
assert(h.list.CanvasPosition.X == 350, "Horizontal rod shop layouts must center the target as well")
local target
for _, card in ipairs(h.cards) do if card.Name == "b" then target = card end end
assert(target.EquipedButton.Visible and not target.BuyButton.Visible, "New inventory signal must win over the initial request")
assert(target.Information.Luck.Label.Text == "Power" and target.Information.Luck.Counter.Text == "+20%")
assert(target.Information.Weight.Counter.Text == "1234567 kg")
assert(h:getCard("a").Information.Weight.Counter.Text == "")
h:flush()
h:close()
assert(not h.gui.Enabled)
h.inside = false
h:step()
h.controller:OpenForRod("not-a-rod")
assert(#h.requests == 1 and h.error == "Fishing rod unavailable")

h = harness()
h.controller:OpenForRod("b")
h.player.Character = h.character()
h.inside = false
h:step()
h.requests[1](initial)
assert(h.teleports == 1 and not h.gui.Enabled and not h:getCard("b"), "Respawn discards the old inventory response")
h.controller:OpenForRod("b")
h.requests[2](initial)
assert(h.teleports == 2 and h.gui.Enabled, "A new character can make a new request")

h = harness()
h.controller:OpenForRod("b")
h.gui.Enabled = false
h.controller:OpenForRod("b")
h.requests[1](initial)
assert(h.gui.Enabled and h.status == "Loading..." and not h:getCard("b"), "Old responses cannot fill a reopened shop")
h.requests[2]({ ok = false, message = "Inventory unavailable" })
assert(h.gui.Enabled and h.status == "Inventory unavailable" and h.focus.Name == "CloseButton")
h:close()
assert(not h.gui.Enabled, "A failed inventory read must leave Close usable")

h = harness()
h.inside = true
h:step()
assert(#h.requests == 1 and h.gui.Enabled and h.status == "Loading...")
h.requests[1](initial)
assert(h.gui.Enabled and h.teleports == 0, "Ordinary area entry must still open without teleporting")
h.inside = false
h:step()
assert(not h.gui.Enabled, "Walking out still closes the shop")

h = harness()
h.controller:OpenForRod("b")
h.humanoid.Health = 0
h.inside = false
h:step()
h.requests[1](initial)
assert(h.teleports == 1 and not h.gui.Enabled and not h:getCard("b"), "A dead character cannot complete a request")

local function expectGradient(button, canBuy, message)
	assert(button.Gradient_CanBuy.Enabled == canBuy and button.Gradient_CannotBuy.Enabled == not canBuy, message)
end

h = harness(99)
h:setStage("PlaceFish")
h.controller:OpenForRod("b")
h.requests[1](initial)
local buyButton = h:getCard("b").BuyButton
local parkRodButton = h:getCard("Rod_102").BuyButton
expectGradient(buyButton, false, "Cash below the price must start with the cannot-buy gradient")
assert(buyButton.Interactable, "An unaffordable rod must remain clickable for the purchase feedback")
buyButton.Activated:Fire()
assert(h.purchases[1].id == "b")
h.purchases[1].resolve({ ok = false, message = "Not enough cash" })
assert(h.error == "Not enough cash" and buyButton.Interactable)
assert(h.purchaseSounds == 0, "A rejected purchase must be silent")

h:setCash(100)
expectGradient(buyButton, true, "Cash equal to the price must switch to the can-buy gradient")
h:setCash(200)
expectGradient(parkRodButton, false, "Training lock must override an affordable price")
assert(parkRodButton.TextLabel.Text == "TRAIN FIRST" and not parkRodButton.Interactable,
	"The guided rod must remain locked before training ends")
h:setCash(101)
expectGradient(buyButton, true, "Cash above the price must keep the can-buy gradient")
h:setCash(0)
expectGradient(buyButton, false, "Spending cash must restore the cannot-buy gradient while open")
h:setStage("RodReward")
assert(parkRodButton.TextLabel.Text == "$200" and parkRodButton.Interactable,
	"The trained player must see Park Rod's price and be able to request a purchase")
local guideTarget, guideDetail = h.controller:GetOnboardingTarget()
assert(guideTarget == parkRodButton and guideDetail == "RodPurchasePrompt", "The guide must point to the priced buy button")
expectGradient(parkRodButton, false, "The guided rod must use the cannot-buy gradient at zero cash")
parkRodButton.Activated:Fire()
assert(h.purchases[2].id == "Rod_102", "The guided button must use the normal purchase request")
h.purchases[2].resolve({ ok = false, message = "Not enough cash" })
assert(h.error == "Not enough cash" and parkRodButton.Interactable, "A rejected purchase must leave the button available")

h:setCash(100)
buyButton.Activated:Fire()
expectGradient(buyButton, true, "An in-flight purchase must keep the eligibility gradient")
assert(not buyButton.Interactable)
buyButton.Activated:Fire()
assert(#h.purchases == 3, "An in-flight purchase must reject another click")
h.service.InventoryChanged:Fire(purchased)
assert(h.purchaseSounds == 0, "Inventory broadcasts must be silent even during a purchase")
h.purchases[3].resolve(purchased)
assert(h.purchaseSounds == 1, "A successful purchase must play once on its response")
assert(not buyButton.Visible and h:getCard("b").EquipedButton.Visible, "A purchased rod must show its equipped state")

h:setCash(200)
expectGradient(parkRodButton, true, "The guided rod becomes affordable when cash reaches its price")
parkRodButton.Activated:Fire()
assert(h.purchases[4].id == "Rod_102", "The player must be able to retry once they have enough cash")
h.purchases[4].resolve({ ok = true, ownedRods = { a = true, b = true, Rod_102 = true }, equippedRodId = "Rod_102" })
assert(not parkRodButton.Visible and h:getCard("Rod_102").EquipedButton.Visible,
	"The guided purchase must render Park Rod as equipped")
h:setStage("FinalCatch")
guideTarget, guideDetail = h.controller:GetOnboardingTarget()
assert(guideTarget.Name == "CloseButton" and guideDetail == "RodShopClosePrompt")

h = harness(100)
h:setStage("RodReward")
h.inside = true
h:step()
h.requests[1]({ ok = true, ownedRods = { a = true, Rod_102 = true }, equippedRodId = "a" })
local equipButton = h:getCard("Rod_102").EquipButton
guideTarget, guideDetail = h.controller:GetOnboardingTarget()
assert(h.gui.Enabled and h.focus == equipButton and guideTarget == equipButton and guideDetail == "RodEquipPrompt",
	"Entering the shop with Park Rod owned must focus its equip button even with low cash")
equipButton.Activated:Fire()
assert(h.equips[1].id == "Rod_102")
h.equips[1].resolve({ ok = true, ownedRods = { a = true, Rod_102 = true }, equippedRodId = "Rod_102" })
assert(h.purchaseSounds == 0, "Equipping an owned rod must be silent")
