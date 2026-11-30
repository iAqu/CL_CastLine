-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local t1 = {}

t1.__index = t1

local v1 = Color3.new(1, 1, 1)
local v2 = Color3.fromRGB(255, 226, 120)
local v3 = Color3.fromRGB(255, 240, 200)
local v4 = Color3.fromRGB(205, 220, 255)
local v5 = Color3.fromRGB(205, 225, 255)

local function lerp(p1, p2, p3) -- line: 73
    return p1 + (p2 - p1) * p3
end

function t1.Heat(p4) -- line: 77
    return (math.clamp((p4 - 1) / 8, 0, 1))
end

function t1.new(p5, p6) -- line: 81
    -- upvalues: SoundService (copy), t1 (copy)
    local self = setmetatable({}, t1)

    self.Vignette = p5.Vignette
    self.Flash = p5.Flash
    self.Play = p6
    self.Music = SoundService:FindFirstChild("Music")
    self.BeatToken = 0
    self.Depth = 1
    self.Interval = 1.15
    self.HeartVolume = 0.35
    self.Grade = Instance.new("ColorCorrectionEffect")
    self.Grade.Name = "IceFishingGrade"
    self.Grade.Parent = workspace.CurrentCamera
    self.Frost = Instance.new("ImageLabel")
    self.Frost.Name = "Frost"
    self.Frost.BackgroundTransparency = 1
    self.Frost.AnchorPoint = Vector2.new(0.5, 0.5)
    self.Frost.Position = UDim2.fromScale(0.5, 0.5)
    self.Frost.Size = UDim2.fromScale(1.34, 1.34)
    self.Frost.Image = "rbxassetid://93082350118539"
    self.Frost.ImageTransparency = 1
    self.Frost.ZIndex = 1
    self.Frost.Parent = p5
    self.FrostSize = 1.34

    return self
end

function t1:FrostTo(p8, p9, p10, p11) -- line: 108
    -- upvalues: TweenService (copy)
    if self.FrostTween then
        self.FrostTween:Cancel()
    end

    self.FrostTween = TweenService:Create(self.Frost, TweenInfo.new(p10, p11 or Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(p8, p8),
        ImageTransparency = p9
    })
    self.FrostTween:Play()
end

function t1:CreepFrost(p13) -- line: 116
    local v8 = (p13 - 0.2) / 0.8

    if v8 <= 0 then
        return
    end

    if self.Frost.ImageTransparency >= 1 then
        self.Frost.Size = UDim2.fromScale(1.34, 1.34)
    end

    self.FrostSize = 1.34 + -0.31000000000000005 * v8
    self.FrostAlpha = 0.7 + -0.6 * v8
    self:FrostTo(self.FrostSize, self.FrostAlpha, 1.8)
end

function t1:MeltFrost(p15) -- line: 129
    -- upvalues: TweenService (copy)
    if self.FrostTween then
        self.FrostTween:Cancel()
    end

    self.FrostTween = TweenService:Create(self.Frost, p15, {
        ImageTransparency = 1
    })
    self.FrostTween:Play()
    self.FrostAlpha = nil
end

function t1:TweenVignette(p17, p18) -- line: 138
    -- upvalues: TweenService (copy)
    if self.VignetteTween then
        self.VignetteTween:Cancel()
    end

    self.VignetteTween = TweenService:Create(self.Vignette, TweenInfo.new(p18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageTransparency = p17
    })
    self.VignetteTween:Play()
end

function t1:Duck(p20, p21) -- line: 146
    -- upvalues: TweenService (copy)
    local Music = self.Music

    if not Music then
        return
    end

    if not self.MusicHome then
        self.MusicHome = Music.Volume
    end

    if self.MusicTween then
        self.MusicTween:Cancel()
    end

    self.MusicTween = TweenService:Create(Music, TweenInfo.new(p21, Enum.EasingStyle.Sine), {
        Volume = self.MusicHome * p20
    })
    self.MusicTween.Completed:Once(function(p22) -- line: 158
        -- upvalues: self (copy), p20 (copy)
        if p22 == Enum.PlaybackState.Completed and p20 >= 1 then
            self.MusicHome = nil
        end
    end)
    self.MusicTween:Play()
end

function t1:StartBeat() -- line: 166
    self.BeatToken += 1

    local BeatToken = self.BeatToken

    task.spawn(function() -- line: 169
        -- upvalues: self (copy), BeatToken (copy)
        while BeatToken == self.BeatToken do
            self:Thump()
            task.wait(self.Interval)
        end
    end)
end

function t1:StopBeat() -- line: 177
    self.BeatToken += 1
end

function t1:Thump() -- line: 181
    self.Play({
        Name = "U9GenHollowjawHeartbeat",
        VolumeScale = self.HeartVolume
    })
    self.Vignette.ImageTransparency = math.max(self.Depth - 0.13, 0)
    self:TweenVignette(self.Depth, self.Interval * 0.8)
end

function t1:StartRumble(p27) -- line: 187
    -- upvalues: TweenService (copy)
    if p27 < 0.3 then
        self:StopRumble()
    else
        local v10 = (p27 - 0.3) / 0.7 * 0.55

        if not self.Rumble then
            self.Rumble = self.Play({
                Name = "CaveIceCrackle",
                Volume = 0
            })

            if not self.Rumble then
                return
            end

            self.Rumble.Looped = true
        end

        TweenService:Create(self.Rumble, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Volume = v10
        }):Play()
    end
end

function t1:StopRumble() -- line: 203
    -- upvalues: TweenService (copy)
    local Rumble = self.Rumble

    if not Rumble then
        return
    end

    self.Rumble = nil
    TweenService:Create(Rumble, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        Volume = 0
    }):Play()
    task.delay(0.2, function() -- line: 210
        -- upvalues: Rumble (copy)
        Rumble:Stop()

        if Rumble.Parent then
            Rumble:Destroy()
        end
    end)
end

function t1:StartBed() -- line: 218
    -- upvalues: SoundService (copy)
    if self.Bed then
        return
    end

    local v11 = SoundService:FindFirstChild("ColdWindBed", true)

    if v11 then
        self.Bed = v11:Clone()
        self.Bed.Name = "IceFishingBed"
        self.Bed.Looped = true
        self.Bed.Volume = 0
        self.Bed.Parent = SoundService
        self.Bed:Play()
        self:BedTo(0.6, 1.2)
    end
end

function t1:BedTo(p31, p32) -- line: 235
    -- upvalues: TweenService (copy)
    if self.Bed then
        TweenService:Create(self.Bed, TweenInfo.new(p32 or 0.5, Enum.EasingStyle.Sine), {
            Volume = p31
        }):Play()
    end
end

function t1:StopBed() -- line: 241
    -- upvalues: TweenService (copy)
    local Bed = self.Bed

    if not Bed then
        return
    end

    self.Bed = nil
    TweenService:Create(Bed, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
        Volume = 0
    }):Play()
    task.delay(0.6, function() -- line: 248
        -- upvalues: Bed (copy)
        Bed:Destroy()
    end)
end

function t1:Build(p35) -- line: 253
    -- upvalues: t1 (copy), v1 (copy), v5 (copy)
    local v12 = t1.Heat(p35)

    self.Depth = 0.9 + -0.7 * v12
    self.Interval = 1.15 + -0.5299999999999999 * v12
    self.HeartVolume = 0.35 + 0.65 * v12
    self:TweenVignette(self.Depth, 0.9)
    self:Duck(0.7 + -0.5499999999999999 * v12, 0.8)
    self:StartRumble(v12)
    self:CreepFrost(v12)
    self:TweenGrade(TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = -0.07 * v12,
        Contrast = 0.14 * v12,
        Saturation = -0.2 * v12,
        TintColor = v1:Lerp(v5, v12)
    })

    if p35 >= 2 then
        self:StartBeat()
    else
        self:StopBeat()
    end
end

function t1:Rush() -- line: 275
    self.Interval *= 0.82
end

function t1:Silence() -- line: 279
    self:StopBeat()
    self:StopRumble()
    self:BedTo(0.25, 0.25)
    self:Duck(0, 0.25)
    self:TweenVignette(math.max(self.Depth - 0.12, 0), 0.25)

    if self.FrostAlpha then
        self:FrostTo(self.FrostSize - 0.025, self.FrostAlpha, 0.25)
    end
end

function t1:Clear(p39) -- line: 290
    self:StopBeat()
    self:StopRumble()
    self.Depth = 1
    self:TweenVignette(1, p39)
    self:Duck(1, 1.2)
    self:BedTo(0.6)
end

function t1:TweenGrade(p41, p42) -- line: 299
    -- upvalues: TweenService (copy)
    if self.GradeTween then
        self.GradeTween:Cancel()
    end

    self.GradeTween = TweenService:Create(self.Grade, p41, p42)
    self.GradeTween:Play()
end

function t1:Hit(p44, p45) -- line: 307
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v3 (copy)
    self:Clear(0.5)

    if self.FrostAlpha then
        self:FrostTo(self.FrostSize + 0.4, 1, 0.55, Enum.EasingStyle.Quint)
        self.FrostAlpha = nil
    end

    local Flash = self.Flash

    if p45 then
        Flash.BackgroundColor3 = v2
    else
        Flash.BackgroundColor3 = v1
    end

    self.Flash.BackgroundTransparency = 0.85 + -0.22999999999999998 * p44
    self.FlashTween = TweenService:Create(self.Flash, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    })
    self.FlashTween:Play()

    local Grade = self.Grade

    Grade.Brightness = 0.02 + 0.06 * p44
    Grade.Saturation = 0.12 + 0.22999999999999998 * p44

    if p45 then
        Grade.TintColor = v3
    else
        Grade.TintColor = v1
    end

    self:TweenGrade(TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Contrast = 0,
        Saturation = 0,
        TintColor = v1
    })
end

function t1:Miss(p47) -- line: 329
    -- upvalues: v1 (copy), v4 (copy)
    self:StopBeat()
    self:StopRumble()
    self.Vignette.ImageTransparency = math.max(self.Depth - 0.25, 0)
    self.Depth = 1
    self:BedTo(0.6)
    self:TweenVignette(1, 1.1)
    self:Duck(1, 1.2)
    self:MeltFrost(TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0.35))

    local Grade = self.Grade

    Grade.Saturation = -0.35 + -0.45000000000000007 * p47
    Grade.TintColor = v4
    Grade.Brightness = 0
    Grade.Contrast = 0
    self:TweenGrade(TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0.35), {
        Saturation = 0,
        TintColor = v1
    })
end

function t1:Reset(p49) -- line: 349
    -- upvalues: v1 (copy)
    self:StopBeat()
    self:StopRumble()
    self.Depth = 1
    self:BedTo(0.6)

    if not (p49 and p49 > 0) then
        if self.VignetteTween then
            self.VignetteTween:Cancel()
        end

        if self.MusicTween then
            self.MusicTween:Cancel()
        end

        if self.GradeTween then
            self.GradeTween:Cancel()
        end

        if self.FlashTween then
            self.FlashTween:Cancel()
        end

        if self.FrostTween then
            self.FrostTween:Cancel()
        end

        self.Frost.ImageTransparency = 1
        self.FrostAlpha = nil
        self.Vignette.ImageTransparency = 1
        self.Flash.BackgroundTransparency = 1

        if self.Music and self.MusicHome then
            self.Music.Volume = self.MusicHome
            self.MusicHome = nil
        end

        self.Grade.Brightness = 0
        self.Grade.Contrast = 0
        self.Grade.Saturation = 0
        self.Grade.TintColor = v1
    else
        self:TweenVignette(1, p49)
        self:MeltFrost(TweenInfo.new(p49, Enum.EasingStyle.Sine))
        self:Duck(1, 1.2)
        self:TweenGrade(TweenInfo.new(p49, Enum.EasingStyle.Sine), {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = v1
        })
    end
end

function t1:Destroy() -- line: 395
    self:Reset(0)
    self:StopBed()
    self.Grade:Destroy()
    self.Frost:Destroy()
end

return t1
