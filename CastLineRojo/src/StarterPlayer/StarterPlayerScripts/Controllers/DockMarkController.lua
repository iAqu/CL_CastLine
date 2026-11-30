local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Knit = require(ReplicatedStorage.Packages.Knit)
local FishingVisibility = require(ReplicatedStorage.Modules.FishingVisibility)
local PlotWorkspaceUtil = require(ReplicatedStorage.Modules.PlotWorkspaceUtil)

local DockMarkController = Knit.CreateController({ Name = "DockMarkController" })
local player = Players.LocalPlayer

local hierarchyNames = {
	RoundPondPrototype = true,
	Homes = true,
	HomeLot = true,
	MaTou = true,
	Mark = true,
	Areas = true,
	Plot = true,
	AreaSpawnPoint = true,
}

function DockMarkController:KnitStart()
	local hiddenMarks = {}
	local boundPlot: Instance? = nil
	local ownerChanged: RBXScriptConnection? = nil
	local refreshQueued = false

	local function refresh()
		refreshQueued = false
		local slotId = player:GetAttribute("PlotSlotId")
		local plot = if typeof(slotId) == "number" then PlotWorkspaceUtil.getPlotBySlot(slotId) else nil
		if plot ~= boundPlot then
			if ownerChanged then
				ownerChanged:Disconnect()
			end
			boundPlot = plot
			ownerChanged = if plot then plot:GetAttributeChangedSignal("OwnerUserId"):Connect(refresh) else nil
		end

		local homes = PlotWorkspaceUtil.getHomes()
		local ownHome = if plot and plot:GetAttribute("OwnerUserId") == player.UserId
			then PlotWorkspaceUtil.getHomeForPlot(plot, homes)
			else nil
		local nextHiddenMarks = {}
		if homes then
			for _, home in homes:GetChildren() do
				local dock = home:FindFirstChild("MaTou")
				local mark = dock and dock:FindFirstChild("Mark")
				if home ~= ownHome and mark and mark:IsA("Model") then
					local visibility = hiddenMarks[mark]
					if not visibility then
						visibility = FishingVisibility.new()
						visibility:HideDescendants(mark)
					end
					nextHiddenMarks[mark] = visibility
				end
			end
		end
		for mark, visibility in hiddenMarks do
			if not nextHiddenMarks[mark] then
				visibility:Destroy()
			end
		end
		hiddenMarks = nextHiddenMarks
	end

	local function onHierarchyChanged(instance: Instance)
		local name = instance.Name
		if not refreshQueued and (hierarchyNames[name] or name:match("^Home%d+$") or name:match("^Plot_%d+$")) then
			refreshQueued = true
			-- A descendant about to be removed can still appear in the current hierarchy.
			task.defer(refresh)
		end
	end

	player:GetAttributeChangedSignal("PlotSlotId"):Connect(refresh)
	Workspace.DescendantAdded:Connect(onHierarchyChanged)
	Workspace.DescendantRemoving:Connect(onHierarchyChanged)
	refresh()
end

return DockMarkController
