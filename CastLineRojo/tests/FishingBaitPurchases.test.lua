local new = require("./helpers/FishingHarness")

local h = new()
local player, purchases = h.player, h.purchases
local progress = h.progression.Ensure(h.profile.Data)
local productId = h.purchaseData.PremiumBait.ProductId
local receipt = { PlayerId = player.UserId, ProductId = productId, PurchaseId = "old-bait-payment" }

assert(purchases.IsPurchaseId("PremiumBait") and not purchases.IsProduct(productId + 1))
h.env.game.GameId = h.baitConfig.DevPurchaseUniverseId
assert(not purchases.GetProductId(), "Published DEV cannot sell the production SKU")
h.studio = true
assert(purchases.GetProductId() == productId, "DEV Studio can still identify a legacy receipt")

local entry = h.begin()
assert(entry.baitQuotes == nil and h.client.RequestBaitPurchase == nil and h.client.SelectBait == nil)
assert(not purchases.Process(player, {
	PlayerId = player.UserId,
	ProductId = productId,
	PurchaseId = "unmatched-payment",
}))

-- A pre-update purchase can be confirmed after the update without creating another prompt.
progress.PendingBaitPurchase = { ProductId = productId, RodId = "Rod_101", SessionToken = "old-session" }
h.pauseSave = true
assert(not purchases.Process(player, receipt))
assert(progress.Credits.Rod_101 == 1 and progress.Receipts[receipt.PurchaseId] == "Rod_101")
assert(purchases.GetCredits(h.profile, progress, "Rod_101") == 0)
h.pauseSave = false
assert(purchases.Process(player, receipt))
assert(purchases.GetCredits(h.profile, progress, "Rod_101") == 1)
assert(purchases.Process(player, receipt) and progress.Credits.Rod_101 == 1)

h.sample = 0.5
h.cast()
assert(h.hook().ok and progress.Credits.Rod_101 == 1 and #h.prompts == 0)
