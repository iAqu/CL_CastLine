local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
local Config = require(script.Parent.FishingConfig)

local FishingAudio = {}
FishingAudio.__index = FishingAudio
local tails = {}
local warned = {}
local preloadStarted = false
local buttonClickCache, fallbackClickCache

local function cacheSound(id, name)
	local sound = Instance.new("Sound")
	sound.SoundId = id
	if name then
		sound.Name, sound.Volume = name, 0
		sound.Parent = SoundService
	end
	return sound
end

function FishingAudio.PreloadLuckSounds()
	if preloadStarted then
		return
	end
	preloadStarted = true
	task.spawn(function()
		local sounds, seen = {}, {}
		local meterTickCache
		for _, name in { "MeterTick", "ButtonClick", "LuckTick", "LuckWhole", "Perfect", "CatchRevealImpact", "CatchRevealBurst" } do
			local id = Config.Sounds[name].Id
			if not seen[id] then
				seen[id] = true
				local resident = name == "MeterTick" or name == "ButtonClick"
				local sound = cacheSound(id, if resident then "Fishing" .. name .. "Cache" else nil)
				if name == "MeterTick" then
					meterTickCache = sound
				elseif name == "ButtonClick" then
					buttonClickCache = sound
				end
				table.insert(sounds, sound)
			end
		end
		local soundFolder = ReplicatedStorage:FindFirstChild("Sound")
		local guiFolder = soundFolder and soundFolder:FindFirstChild("Gui")
		local fallback = guiFolder and guiFolder:FindFirstChild("Gui_Button_Click")
		if fallback and fallback:IsA("Sound") and fallback.SoundId ~= "" and not seen[fallback.SoundId] then
			fallbackClickCache = cacheSound(fallback.SoundId, "FishingFallbackClickCache")
			table.insert(sounds, fallbackClickCache)
		end
		local ok, err = pcall(ContentProvider.PreloadAsync, ContentProvider, sounds)
		local meterTickReady = meterTickCache and meterTickCache.IsLoaded
		local primaryReady = buttonClickCache and buttonClickCache.IsLoaded
		for _, sound in sounds do
			local ready = (sound == meterTickCache and meterTickReady)
				or (sound == buttonClickCache and primaryReady)
				or (sound == fallbackClickCache and not primaryReady and sound.IsLoaded)
			if not ready then
				if sound == buttonClickCache then
					buttonClickCache = nil
				elseif sound == fallbackClickCache then
					fallbackClickCache = nil
				end
				sound:Destroy()
			end
		end
		if not ok then
			warn("FishingAudio: luck sound preload failed: " .. tostring(err))
		elseif not meterTickReady then
			warn("FishingAudio: MeterTick did not load; resident cache was released")
		end
	end)
end

function FishingAudio.GetButtonClickId()
	if buttonClickCache and buttonClickCache.IsLoaded then
		return buttonClickCache.SoundId
	end
	if fallbackClickCache then
		return fallbackClickCache.SoundId
	end
	return Config.Sounds.ButtonClick.Id
end

local function template(name)
	local sounds = ReplicatedStorage:FindFirstChild("Sound")
	local group = if name == "Gui_Fuse_Success" then "Gui" else "Fishing"
	local folder = sounds and sounds:FindFirstChild(group)
	local sound = folder and folder:FindFirstChild(name)
	if not sound or not sound:IsA("Sound") or sound.SoundId == "" then
		if not warned[name] then
			warned[name] = true
			warn("FishingAudio: Sound." .. group .. "." .. name .. " is missing or invalid; skipping sound")
		end
		return nil
	end
	return sound
end

function FishingAudio.ClearTails()
	for audio in pairs(tails) do
		audio:Destroy(false)
	end
end

function FishingAudio.RefreshTails()
	for audio in pairs(tails) do
		audio:RefreshSoundSetting()
	end
end

function FishingAudio.new(isSoundEnabled)
	FishingAudio.ClearTails()
	local folder = Instance.new("Folder")
	folder.Name, folder.Parent = "FishingAudio", SoundService
	return setmetatable({ folder = folder, sounds = {}, loops = {}, isSoundEnabled = isSoundEnabled }, FishingAudio)
end

function FishingAudio:_enabled()
	return not self.isSoundEnabled or self.isSoundEnabled()
end

function FishingAudio:_remove(sound)
	local record = self.sounds[sound]
	if not record then
		return
	end
	self.sounds[sound] = nil
	if record.ended then
		record.ended:Disconnect()
	end
	if record.timeout then
		task.cancel(record.timeout)
	end
	if self.loops[sound.Name] == sound then
		self.loops[sound.Name] = nil
	end
	sound:Destroy()
	if self.destroyed and not next(self.sounds) then
		tails[self] = nil
		if self.folder then
			self.folder:Destroy()
			self.folder = nil
		end
	end
end

function FishingAudio:Play(name, looped, initialVolume)
	if self.destroyed or not self:_enabled() then
		return nil
	end
	local settings = Config.Sounds[name]
	local sound
	if settings then
		sound = cacheSound(settings.Id)
		sound.Name, sound.Volume, sound.PlaybackSpeed = name, settings.Volume, settings.Pitch or 1
	else
		local source = template(name)
		if not source then
			return nil
		end
		sound = source:Clone()
	end
	sound.Volume = initialVolume or sound.Volume
	sound.Looped, sound.PlayOnRemove, sound.TimePosition = looped == true, false, 0
	sound.Parent = self.folder
	local record = {}
	self.sounds[sound] = record
	if sound.Looped then
		self.loops[name] = sound
	else
		record.ended = sound.Ended:Once(function()
			self:_remove(sound)
		end)
		-- 无法加载的声音也必须释放，避免 Ended 永远不触发。
		record.timeout = task.delay(math.max(30, sound.TimeLength + 5), function()
			record.timeout = nil
			self:_remove(sound)
		end)
	end
	sound:Play()
	return sound
end

function FishingAudio:StartLoop(name, initialVolume)
	local sound = self.loops[name]
	if sound then
		return sound
	end
	return self:Play(name, true, initialVolume)
end

function FishingAudio:StopLoop(name)
	local sound = self.loops[name]
	if sound then
		self:_remove(sound)
	end
end

function FishingAudio:UpdateFishView(active, canFade, now)
	if self.destroyed then
		return
	end
	local view = self.fishView
	local settings = Config.Sounds.FishViewWater
	if active then
		if not view or view.fadeOutAt then
			self:StopLoop("FishViewWater")
			view = {
				splash = self:Play("FishViewSplash"),
				bubbles = self:Play("FishViewBubbles"),
			}
			self.fishView = view
		end
		local loop = self.loops.FishViewWater
		if not loop then
			loop = self:StartLoop("FishViewWater", 0)
			view.fadeInAt = now
		end
		if loop then
			local remaining = 1 - math.clamp((now - view.fadeInAt) / settings.FadeIn, 0, 1)
			loop.Volume = settings.Volume * (1 - remaining ^ 2)
		end
	elseif view then
		self:_remove(view.splash)
		self:_remove(view.bubbles)
		view.splash, view.bubbles = nil, nil
		local loop = self.loops.FishViewWater
		if canFade and loop then
			view.fadeOutAt = view.fadeOutAt or now
			view.fadeOutVolume = view.fadeOutVolume or loop.Volume
			local remaining = 1 - math.clamp((now - view.fadeOutAt) / settings.FadeOut, 0, 1)
			if remaining > 0 then
				loop.Volume = view.fadeOutVolume * remaining ^ 2
				return
			end
		end
		self:StopLoop("FishViewWater")
		self.fishView = nil
	end
end

function FishingAudio:PlayShowcase()
	self:Play("FishSuccess")
	self:Play("Gui_Fuse_Success")
end

function FishingAudio:SetPhase(phase, timedLift)
	if self.destroyed or self.phase == phase then
		return
	end
	self.phase = phase
	if phase == "Struggling" then
		self:StartLoop("FishReelLoop")
	else
		self:StopLoop("FishReelLoop")
	end
	if phase == "Bite" then
		self:Play("FishBiteHeavey")
		self:Play("FishBite")
	elseif phase == "Lifting" and not timedLift then
		self:Play("FishWaterOut")
	elseif phase == "Caught" and not timedLift then
		self:Play("FishDrop")
	end
end

function FishingAudio:UpdateFlap(phase, request, playing)
	if phase ~= "Caught" or not playing or not request or request.name ~= "ShowcaseFlop" then
		return
	end
	local position = request.position or 0
	local window = Config.Bite.Drip.Burst.Window
	if request.token == nil or request.token == self.lastFlap or position < window[1] then
		return
	end
	self.lastFlap = request.token
	if position <= window[2] then
		self:Play("FishFlap")
	end
end

function FishingAudio:RefreshSoundSetting()
	if not self:_enabled() then
		for sound in pairs(self.sounds) do
			self:_remove(sound)
		end
	elseif not self.destroyed and self.phase == "Struggling" then
		self:StartLoop("FishReelLoop")
	end
end

function FishingAudio:Destroy(keepFail)
	self.destroyed = true
	self.fishView = nil
	for sound in pairs(self.sounds) do
		if not keepFail or sound.Name ~= "FishFail" or not sound.IsPlaying then
			self:_remove(sound)
		end
	end
	if next(self.sounds) then
		tails[self] = true
	else
		tails[self] = nil
		if self.folder then
			self.folder:Destroy()
			self.folder = nil
		end
	end
end

return FishingAudio
