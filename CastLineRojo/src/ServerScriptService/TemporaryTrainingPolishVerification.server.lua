local RunService = game:GetService("RunService")
if not RunService:IsStudio() or workspace:GetAttribute("StudioUseMockProfiles") ~= true
	or workspace:GetAttribute("TrainingPolishVerification") ~= true
then
	return
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Knit = require(ReplicatedStorage.Packages.Knit)
local Spot = require(ReplicatedStorage.Modules.TrainingSpotUtil)
local Onboarding = require(ReplicatedStorage.Modules.FishingOnboarding)
local Intro = require(ReplicatedStorage.Modules.FishingIntroConfig)
local started = Knit.OnStart():await()
if not started then
	return
end
local dataService = Knit.GetService("PlayerDataService")
local plots = Knit.GetService("PlotSlotService")
local training = Knit.GetService("TrainingService")
local player = Players:GetPlayers()[1] or Players.PlayerAdded:Wait()
local profile = dataService:GetProfile(player)
local deadline = os.clock() + 40
while not profile and os.clock() < deadline do
	task.wait(0.1)
	profile = dataService:GetProfile(player)
end
if not profile then
	workspace:SetAttribute("TrainingPolishQA", "No mock profile")
	return
end

profile.Data.FishingIntroVersion = Intro.Version
profile.Data.FishingOnboarding = { Stage = "Complete", Version = Onboarding.Version }
Onboarding.Publish(player, profile.Data)
workspace:SetAttribute("TrainingPolishQA", "Ready")

local revision
local timeline = {}
RunService.Heartbeat:Connect(function()
	local snapshot = training:GetSnapshot(player)
	if not snapshot or snapshot.revision == revision then
		return
	end
	revision = snapshot.revision
	local state = training:_state(player)
	local row = {
		t = workspace:GetServerTimeNow(),
		active = snapshot.active,
		xp = snapshot.xp,
		base = snapshot.xpPerRep,
		offer = snapshot.bonusOffer,
		boost = snapshot.bonusActive,
		speed = state.track and state.track.Speed,
	}
	table.insert(timeline, row)
	if #timeline > 220 then
		table.remove(timeline, 1)
	end
	workspace:SetAttribute("TrainingPolishQAState", HttpService:JSONEncode(row))
end)
workspace:GetAttributeChangedSignal("TrainingPolishQACommand"):Connect(function()
	local cmd = workspace:GetAttribute("TrainingPolishQACommand")
	if type(cmd) ~= "string" then
		return
	end
	if string.match(cmd, "^Report") then
		workspace:SetAttribute("TrainingPolishQATimeline", HttpService:JSONEncode(timeline))
	elseif string.match(cmd, "^Soon") then
		local state = training:_state(player)
		if state.active and not state.bonusOffer and not state.bonusActive then
			state.nextBonusAt = workspace:GetServerTimeNow() + 1
		end
	elseif string.match(cmd, "^Enter") then
		local plot = plots:GetPlayerPlot(player)
		local character = player.Character
		local frame = character and plot and Spot.SpawnCFrame(plot, character)
		if not frame then
			workspace:SetAttribute("TrainingPolishQA", "Entry unavailable")
			return
		end
		table.clear(timeline)
		training:Stop(player, false)
		profile.Data.Training = { Level = 150, Xp = 0, TrainingID = "Training_102" }
		profile.Data.GamePasses.DoubleTrain = false
		training:_publish(player)
		character:PivotTo(frame)
		workspace:SetAttribute("TrainingPolishQA", "Entered training zone")
	end
end)
