-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local WaitFor = require(game.ReplicatedStorage.Shared.Utils.Common.WaitFor)
local t2 = {
    Rain = {
        Reveal = "Down",
        Out = 0.55,
        Tint = Color3.fromRGB(198, 222, 240)
    },
    Thunder = {
        Reveal = "Strobe",
        Out = 0.5,
        Tint = Color3.fromRGB(240, 246, 255)
    },
    Blizzard = {
        Reveal = "Open",
        Out = 0.7,
        Tint = Color3.fromRGB(232, 245, 255)
    },
    Volcano = {
        Reveal = "Up",
        Out = 0.6,
        Tint = Color3.fromRGB(255, 168, 92)
    },
    Toxic = {
        Reveal = "Close",
        Out = 0.65,
        Tint = Color3.fromRGB(176, 236, 92)
    },
    Bloodmoon = {
        Reveal = "Pulse",
        Out = 0.8,
        Tint = Color3.fromRGB(122, 16, 32)
    },
    Cosmic = {
        Reveal = "Fade",
        Out = 0.8,
        Linger = 1.8,
        Tint = Color3.fromRGB(30, 16, 56)
    },
    Cursed = {
        Reveal = "Flicker",
        Out = 0.75,
        Tint = Color3.fromRGB(58, 30, 78)
    },
    Autumn = {
        Reveal = "Down",
        Out = 0.8,
        Tint = Color3.fromRGB(255, 214, 160)
    },
    YinYang = {
        Reveal = "Split",
        Out = 1.15,
        Tint = Color3.new(1, 1, 1)
    }
}
local t3 = {
    Reveal = "Fade",
    Out = 0.28,
    Linger = 0.5,
    Tint = Color3.new(1, 1, 1)
}
local t1 = {}

t1.Styles = t2

local t4 = {
    Strobe = {
        { 0, 0 },
        { 0.1, 0.82 },
        { 0.18, 0.05 },
        { 0.3, 0.18 },
        { 1, 1 }
    },
    Pulse = {
        { 0, 0 },
        { 0.14, 0.6 },
        { 0.22, 0.12 },
        { 0.38, 0.7 },
        { 0.46, 0.3 },
        { 1, 1 }
    },
    Flicker = {
        { 0, 0 },
        { 0.1, 0.5 },
        { 0.16, 0.2 },
        { 0.28, 0.75 },
        { 0.34, 0.45 },
        { 0.5, 0.85 },
        { 0.56, 0.7 },
        { 1, 1 }
    }
}

local function track(p1, p2) -- line: 49
    for i = 2, #p1 do
        local v1 = p1[i - 1]
        local v2 = p1[i]

        if p2 <= v2[1] then
            local v3 = (p2 - v1[1]) / (v2[1] - v1[1])
            local v4 = v3 * v3 * (3 - v3 * 2)

            return v1[2] + (v2[2] - v1[2]) * v4
        end
    end

    return p1[#p1][2]
end

local function easeOut(p3) -- line: 61
    return 1 - (1 - p3) * (1 - p3)
end

local v5 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 12, 18)),
    ColorSequenceKeypoint.new(0.495, Color3.fromRGB(12, 12, 18)),
    ColorSequenceKeypoint.new(0.505, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
})
local v6 = ColorSequence.new(Color3.new(1, 1, 1))
local t5 = {
    -35, 75
}

local function wipeAt(p4, p5, p6) -- line: 75
    local v7 = (1 - (1 - p6) * (1 - p6)) * 1.44 + -0.22

    if p4 == "Down" then
        return 1 - math.clamp((p5 - (v7 - 0.22)) / 0.44, 0, 1)
    end

    if p4 == "Up" then
        return 1 - math.clamp((1 - p5 - (v7 - 0.22)) / 0.44, 0, 1)
    end

    local v11 = math.abs(p5 - 0.5) * 2

    if p4 ~= "Open" then
        v11 = 1 - v11
    end

    return 1 - math.clamp((v11 - (v7 - 0.22)) / 0.44, 0, 1)
end

function t1.Build(p7) -- line: 88
    -- upvalues: Players (copy), WaitFor (copy)
    local v13 = p7.PlayerGui or WaitFor.Child(Players.LocalPlayer, "PlayerGui")

    if not v13 then
        return nil
    end

    p7.PlayerGui = v13

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "EventFlash"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.DisplayOrder = 9E+05
    ScreenGui.Enabled = false

    local Frame = Instance.new("Frame")

    Frame.Name = "Flash"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1.6, 1.6)
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Active = false
    Frame.ZIndex = 10
    Frame.Parent = ScreenGui

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Enabled = false
    UIGradient.Parent = Frame
    ScreenGui.Parent = v13
    p7.Screen = ScreenGui
    p7.Frame = Frame
    p7.Gradient = UIGradient

    return Frame
end

function t1.Peak(p8) -- line: 128
    local Moments = rawget(p8.Controllers, "Moments")
    local MomentsConfig = p8.Config.MomentsConfig

    if Moments and Moments:IsCalm() and Moments:TotalPlayed() < MomentsConfig.SOFT_WEATHER_MINUTES * 60 then
        return MomentsConfig.SOFT_FLASH_PEAK
    end

    return 0
end

function t1.Apply(p9, p10, p11) -- line: 138
    -- upvalues: t4 (copy), track (copy), v5 (copy), t5 (copy), wipeAt (copy)
    local Frame, Gradient, FlashPeak = p9.Frame, p9.Gradient, p9.FlashPeak
    local Reveal = p10.Reveal
    local v14 = t4[Reveal]

    if Reveal == "Fade" then
        Gradient.Enabled = false
        Frame.BackgroundTransparency = FlashPeak + (1 - FlashPeak) * p11 ^ (p10.Linger or 1)
    elseif v14 then
        Gradient.Enabled = false
        Frame.BackgroundTransparency = FlashPeak + (1 - FlashPeak) * track(v14, p11)
    else
        Frame.BackgroundTransparency = FlashPeak

        if Reveal == "Split" then
            Gradient.Color = v5

            local v15 = p11 * p11 * (3 - p11 * 2)

            Gradient.Rotation = t5[1] + (t5[2] - t5[1]) * v15

            local v16 = table.create(16)

            for i = 0, 15 do
                local v17 = i / 15
                local v19 = math.abs(v17 - 0.5) * 2
                local new = NumberSequenceKeypoint.new
                local v20 = (v19 - ((1 - (1 - p11) * (1 - p11)) * 1.44 + -0.22 - 0.22)) / 0.44

                v16[i + 1] = new(v17, 1 - math.clamp(v20, 0, 1))
            end

            Gradient.Transparency = NumberSequence.new(v16)
        else
            Gradient.Rotation = (Reveal == "Down" or Reveal == "Up") and 90 or 0

            local v21 = table.create(16)

            for i = 0, 15 do
                local v22 = i / 15
                local v24 = math.clamp((v22 - 0.1875) * 1.6, 0, 1)

                v21[i + 1] = NumberSequenceKeypoint.new(v22, (wipeAt(Reveal, v24, p11)))
            end

            Gradient.Transparency = NumberSequence.new(v21)
        end

        Gradient.Enabled = true
    end
end

function t1.Play(p12, p13, p14, p15) -- line: 181
    -- upvalues: TweenService (copy), RunService (copy), t2 (copy), t3 (copy), v6 (copy)
    local v25 = p12.Frame or p12:Build()

    if v25 then
        local t6 = {}

        p12.Token = t6

        local v26

        if p15 then
            v26 = t2[p15]
            v26 = v26 or t3
        else
            v26 = t3
        end

        local v27 = p12.PendingPeaks or {}
        local v28 = p12.PendingDones or {}

        table.insert(v27, p13 or false)
        table.insert(v28, p14 or false)
        p12.PendingPeaks = v27
        p12.PendingDones = v28

        if p12.Driver then
            p12.Driver:Disconnect()
            p12.Driver = nil
        end

        if not p12.Screen.Enabled then
            v25.BackgroundTransparency = 1
        end

        p12.Gradient.Enabled = false
        p12.Gradient.Color = v6
        v25.BackgroundColor3 = v26.Tint
        p12.Screen.Enabled = true
        p12.FlashPeak = p12:Peak()
        TweenService:Create(v25, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = p12.FlashPeak
        }):Play()
        task.delay(0.05, function() -- line: 218
            -- upvalues: p12 (copy), v25 (copy), t6 (copy), v26 (ref), v28 (copy), v27 (copy), RunService (copy)
            if p12.Token ~= t6 then
                return
            end

            p12.PendingPeaks = nil

            for _, v31 in ipairs(v27) do
                if v31 then
                    local ok, result = pcall(v31)

                    if not ok then
                        warn(string.format("[EventFlash] work under the flash failed: %s", (tostring(result))))
                    end
                end
            end

            task.wait(0.06)

            if p12.Token ~= t6 then
                return
            end

            local elapsed = os.clock()

            p12:Apply(v26, 0)
            p12.Driver = RunService.Heartbeat:Connect(function() -- line: 240
                -- upvalues: elapsed (copy), p12 (copy), v25 (copy), t6 (copy), v26 (ref), v28 (copy)
                if p12.Token ~= t6 then
                    return
                end

                local v33 = math.min((os.clock() - elapsed) / v26.Out, 1)

                p12:Apply(v26, v33)

                if v33 < 1 then
                    return
                end

                if p12.Driver then
                    p12.Driver:Disconnect()
                    p12.Driver = nil
                end

                p12.Token = nil
                p12.PendingDones = nil
                p12.Gradient.Enabled = false
                v25.BackgroundTransparency = 1
                p12.Screen.Enabled = false

                for _, v34 in ipairs(v28) do
                    if v34 then
                        task.spawn(v34)
                    end
                end
            end)
        end)
    else
        if p13 then
            task.spawn(p13)
        end

        if p14 then
            task.spawn(p14)
        end
    end
end

function t1.Init(p16) -- line: 267
    p16.FlashPeak = 0
    p16:Build()
end

return t1
