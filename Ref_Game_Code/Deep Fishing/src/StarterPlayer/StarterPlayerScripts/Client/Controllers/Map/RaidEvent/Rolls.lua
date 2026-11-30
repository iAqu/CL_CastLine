-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RaidConfig = require(ReplicatedStorage.Shared.Config.RaidConfig)
local t1 = {
    NAME = "RaidRolls",
    TIMING = {
        Lead = 0.8,
        Spin = 1.3,
        Tick = 0.07,
        Slowdown = 2.2,
        Gap = 0.3,
        Hold = 20,
        Fade = 0.4,
        CloseIn = 0.3,
        From = 0.85,
        PopUp = 0.12,
        PopBack = 0.4,
        PopScale = 1.3
    },
    TEXT = {
        Fed = "%s tide reached! %d %s",
        Unfed = "The Sovereign left. %d %s"
    },
    COLOR = {
        Idle = Color3.fromRGB(110, 200, 255),
        Landed = Color3.fromRGB(120, 235, 120),
        Trophy = Color3.fromRGB(255, 214, 110)
    },
    SOUND = {
        Tick = "DecorSpinTick",
        Land = "PotionPop",
        Trophy = "DecorSpinLegendary"
    },
    Token = 0,
    Cache = false,
    OnOpen = false
}

function t1.Parts() -- line: 23
    -- upvalues: Players (copy), t1 (copy)
    local Cache = t1.Cache

    if Cache and Cache.Frame:IsDescendantOf(game) then
        return Cache
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local Container = Header and Header:FindFirstChild("Container")
    local v1 = Container and Container:FindFirstChild(t1.NAME)
    local Container2 = v1 and v1:FindFirstChild("Container")
    local v2, v3

    if Container2 then
        v3 = Container2:FindFirstChild("Title")
        v2 = Container2:FindFirstChild("Slots")
    else
        v2 = Container2
        v3 = Container2
    end

    local Slot = v2 and v2:FindFirstChild("Slot")
    local v4, v5

    if v1 then
        v5 = v1:FindFirstChildOfClass("UIScale")
        v4 = v1:FindFirstChild("Close")
    else
        v4 = v1
        v5 = v1
    end

    local UIScale = v4 and v4:FindFirstChildOfClass("UIScale")

    if not (v3 and Slot and v5 and Container2:IsA("CanvasGroup")) then
        return nil
    end

    Slot.Visible = false
    v1.Visible = false

    local t2 = {
        Frame = v1,
        Container = Container2,
        Title = v3,
        Slots = v2,
        Template = Slot,
        Scale = v5,
        Made = {}
    }

    if v4 and v4:IsA("GuiButton") and UIScale then
        v4.Visible = false
        t2.Close = v4
        t2.CloseScale = UIScale
        v4.MouseButton1Click:Connect(function() -- line: 50
            -- upvalues: t1 (copy)
            t1.Hide()
        end)
    end

    local Open = v1:FindFirstChild("Open")

    if Open and Open:IsA("GuiButton") then
        Open.MouseButton1Click:Connect(function() -- line: 56
            -- upvalues: t1 (copy)
            if t1.OnOpen then
                t1.OnOpen()
            end
        end)
    end

    t1.Cache = t2

    return t2
end

local function offer(p1, p2) -- line: 66
    -- upvalues: TweenService (copy), t1 (copy)
    local Close = p1.Close

    if Close then
        local TIMING = t1.TIMING

        if p2 then
            p1.CloseScale.Scale = 0
            Close.Visible = true
            TweenService:Create(p1.CloseScale, TweenInfo.new(TIMING.CloseIn, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        else
            TweenService:Create(p1.CloseScale, TweenInfo.new(TIMING.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 0
            }):Play()
        end
    end
end

function t1.Hide(p3) -- line: 81
    -- upvalues: TweenService (copy), t1 (copy)
    t1.Token += 1

    local Cache = t1.Cache

    if Cache and Cache.Frame.Visible then
        if p3 then
            Cache.Frame.Visible = false
        else
            local Token = t1.Token

            if Cache.Close then
                local TIMING = t1.TIMING

                TweenService:Create(Cache.CloseScale, TweenInfo.new(TIMING.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = 0
                }):Play()
            end

            local tween = TweenService:Create(Cache.Container, TweenInfo.new(t1.TIMING.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                GroupTransparency = 1
            })

            tween.Completed:Once(function() -- line: 94
                -- upvalues: Cache (copy), Token (copy), t1 (copy)
                if t1.Token == Token then
                    Cache.Frame.Visible = false
                end
            end)
            tween:Play()
        end
    end
end

local function land(p4, p5, p6) -- line: 102
    -- upvalues: TweenService (copy), t1 (copy)
    local TIMING = t1.TIMING
    local Icon = p4:FindFirstChild("Icon")
    local UIStroke = p4:FindFirstChildOfClass("UIStroke")
    local UIScale = p4:FindFirstChildOfClass("UIScale")

    if Icon and Icon:IsA("ImageLabel") then
        Icon.Image = p5
    end

    if UIStroke then
        if p6 then
            UIStroke.Color = t1.COLOR.Trophy
        else
            UIStroke.Color = t1.COLOR.Landed
        end
    end

    if not UIScale then
        return
    end

    local tween = TweenService:Create(UIScale, TweenInfo.new(TIMING.PopUp, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = TIMING.PopScale
    })

    tween.Completed:Once(function() -- line: 115
        -- upvalues: TIMING (copy), UIScale (copy), TweenService (copy)
        TweenService:Create(UIScale, TweenInfo.new(TIMING.PopBack, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
    end)
    tween:Play()
end

function t1.Show(p7, p8, p9) -- line: 122
    -- upvalues: TweenService (copy), RaidConfig (copy), t1 (copy), land (copy)
    local v6 = t1.Parts()

    if not v6 then
        return
    end

    local t3 = {}

    if type(p7.Picks) == "table" then
        for _, v7 in ipairs(p7.Picks) do
            if RaidConfig.Rewards[v7] then
                table.insert(t3, v7)
            end
        end
    end

    if #t3 == 0 then
        return
    end

    t1.Token += 1

    local Token, TIMING = t1.Token, t1.TIMING

    for _, v8 in ipairs(v6.Made) do
        v8:Destroy()
    end

    table.clear(v6.Made)

    local v9 = if #t3 == 1 then "roll" else "rolls"
    local Title = v6.Title

    if type(p7.Tier) ~= "string" or p7.Tier == "" then
        Title.Text = string.format(t1.TEXT.Unfed, #t3, v9)
    else
        Title.Text = string.format(t1.TEXT.Fed, p7.Tier, #t3, v9)
    end

    for i = 1, #t3 do
        local clone = v6.Template:Clone()

        clone.Name = "Roll"
        clone.LayoutOrder = i
        clone.Visible = true
        clone.Parent = v6.Slots
        v6.Made[i] = clone
    end

    if v6.Close then
        v6.Close.Visible = false
    end

    v6.Container.GroupTransparency = 1
    v6.Scale.Scale = TIMING.From
    v6.Frame.Visible = true
    TweenService:Create(v6.Container, TweenInfo.new(TIMING.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0
    }):Play()
    TweenService:Create(v6.Scale, TweenInfo.new(TIMING.Fade, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    task.spawn(function() -- line: 167
        -- upvalues: p8 (copy), p9 (copy), v6 (copy), t3 (copy), Token (copy), TIMING (copy), TweenService (copy), RaidConfig (copy), t1 (copy), land (copy)
        task.wait(TIMING.Lead)

        for v10, v11 in ipairs(t3) do
            if t1.Token ~= Token then
                return
            end

            local v12 = v6.Made[v10]
            local Icon = v12:FindFirstChild("Icon")
            local Mark = v12:FindFirstChild("Mark")

            if Mark and Mark:IsA("GuiObject") then
                Mark.Visible = false
            end

            local n1 = 0
            local n2 = 0

            while true do
                if n1 < TIMING.Spin then
                    n2 = n2 % #RaidConfig.Rewards + 1

                    if Icon and Icon:IsA("ImageLabel") then
                        Icon.Image = p8(n2)
                    end

                    p9(t1.SOUND.Tick)

                    local v13 = TIMING.Tick * (1 + TIMING.Slowdown * n1 / TIMING.Spin)

                    task.wait(v13)
                    n1 += v13

                    if t1.Token == Token then
                        continue
                    end

                    return
                end

                break
            end

            local v14 = RaidConfig.Rewards[v11].Tier ~= nil

            land(v12, p8(v11), v14)
            p9(if v14 then t1.SOUND.Trophy else t1.SOUND.Land)
            task.wait(TIMING.Gap)
        end

        if t1.Token ~= Token then
            return
        end

        local Close = v6.Close

        if Close then
            local TIMING = t1.TIMING

            v6.CloseScale.Scale = 0
            Close.Visible = true
            TweenService:Create(v6.CloseScale, TweenInfo.new(TIMING.CloseIn, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        end

        task.wait(TIMING.Hold)

        if t1.Token == Token then
            t1.Hide()
        end
    end)
end

return t1
