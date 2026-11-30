-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local t1 = {
    FONT = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy),
    OUTLINE = Color3.fromRGB(20, 20, 20),
    GOLD = Color3.fromRGB(255, 214, 90),
    GLOW_IMAGE = "rbxassetid://126573764066273",
    MAX_SHOWN = 10
}
local n1 = 0
local v1 = false

function t1.clamp01(p1) -- line: 33
    return (math.clamp(p1, 0, 1))
end

function t1.phase(p2, p3, p4) -- line: 37
    return (math.clamp((p2 - p3) / p4, 0, 1))
end

function t1.lerp(p5, p6, p7) -- line: 41
    return p5 + (p6 - p5) * p7
end

function t1.outBack(p8) -- line: 45
    return (p8 - 1) ^ 3 * 2.1 + 1 + (p8 - 1) ^ 2 * 1.1
end

function t1.outQuad(p9) -- line: 49
    return 1 - (1 - p9) * (1 - p9)
end

function t1.inOutSine(p10) -- line: 53
    return (1 - math.cos(3.141592653589793 * p10)) / 2
end

function t1.new(p11, p12, p13) -- line: 57
    local v4 = Instance.new(p11)

    for v5, v6 in pairs(p12) do
        v4[v5] = v6
    end

    v4.Parent = p13

    return v4
end

function t1.image(p14, p15, p16) -- line: 66
    -- upvalues: t1 (copy)
    return t1.new("ImageLabel", {
        BackgroundTransparency = 1,
        ImageTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = p15,
        ImageColor3 = p16 or Color3.new(1, 1, 1),
        ScaleType = Enum.ScaleType.Fit
    }, p14)
end

function t1.glow(p17, p18) -- line: 78
    -- upvalues: t1 (copy)
    local v7 = t1.image(p17, t1.GLOW_IMAGE, p18)

    v7.ScaleType = Enum.ScaleType.Stretch

    return v7
end

function t1.text(p19, p20, p21, p22) -- line: 85
    -- upvalues: t1 (copy)
    local v8 = t1.new("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        FontFace = t1.FONT,
        Text = p20,
        TextColor3 = p21 or Color3.new(1, 1, 1)
    }, p19)

    return v8, t1.new("UIStroke", {
        Transparency = 1,
        Color = t1.OUTLINE,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Thickness = p22 or 0.08,
        LineJoinMode = Enum.LineJoinMode.Miter
    }, v8), t1.new("UIScale", {}, v8)
end

function t1.fadeText(p23, p24, p25) -- line: 106
    p23.Visible = p25 < 1
    p23.TextTransparency = p25
    p24.Transparency = p25
end

function t1.place(p26, p27, p28, p29, p30) -- line: 113
    local v9 = p26.Centre + p28 * p26.Unit

    p27.Position = UDim2.fromOffset(v9.X, v9.Y)

    if p29 then
        p27.Size = UDim2.fromOffset(p29 * p26.Unit, (p30 or p29) * p26.Unit)
    end
end

function t1.anchorOf(p31, p32) -- line: 123
    if p32 and p32:IsA("GuiObject") and p32.Visible and p32.AbsoluteSize.Y > 4 then
        local LayerCollector = p32:FindFirstAncestorWhichIsA("LayerCollector")

        if not LayerCollector or LayerCollector.Enabled then
            local v10 = p32:FindFirstAncestorWhichIsA("GuiObject")

            while true do
                if not v10 then
                    return (p32.AbsolutePosition + p32.AbsoluteSize / 2 - p31.Root.AbsolutePosition - p31.Centre) / p31.Unit, p32.AbsoluteSize.Y / p31.Unit
                end

                if v10.Visible then
                    v10 = v10:FindFirstAncestorWhichIsA("GuiObject")
                    continue
                end

                break
            end
        end

        return nil, nil
    end

    return nil, nil
end

function t1.playerGui() -- line: 142
    -- upvalues: Players (copy)
    return Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
end

function t1.Play(p33, p34, p35) -- line: 149
    -- upvalues: RunService (copy), HideAll (copy), t1 (copy), n1 (ref), v1 (ref)
    local v11 = t1.playerGui()

    if v11 then
        if n1 >= 4 then
            if not v1 then
                v1 = true
                warn(string.format("[PurchaseFx] %d effects already playing, %s skipped (warned once)", 4, p34))
            end
        else
            local v12 = t1.new("ScreenGui", {
                IgnoreGuiInset = true,
                ResetOnSpawn = false,
                DisplayOrder = 20,
                Name = p34,
                ScreenInsets = Enum.ScreenInsets.None,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            })
            local v13 = t1.new("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1)
            }, v12)
            local t4 = {
                EndAt = 0,
                Unit = 1,
                Gui = v12,
                Root = v13,
                Played = {},
                Sounds = {},
                Centre = Vector2.zero
            }

            local function v14() -- line: 174
                -- upvalues: p35 (copy), v11 (copy), v12 (copy), t4 (copy), HideAll (copy)
                p35(t4)

                if HideAll.IsPushed() then
                    HideAll.Keep(v12)
                end

                v12.Parent = v11
            end

            local ok, result = pcall(v14)

            if ok then
                n1 += 1

                local elapsed = os.clock()
                local connection

                local function finish() -- line: 189
                    -- upvalues: v12 (copy), connection (ref), n1 (ref)
                    if connection then
                        connection:Disconnect()
                        connection = nil
                        n1 -= 1
                    end

                    v12:Destroy()
                end

                connection = RunService.Heartbeat:Connect(function() -- line: 197
                    -- upvalues: p33 (copy), p34 (copy), v12 (copy), v13 (copy), t4 (copy), elapsed (copy), connection (ref), n1 (ref)
                    local v15 = os.clock() - elapsed

                    local function v16() -- line: 199
                        -- upvalues: v15 (copy), p33 (copy), v13 (copy), t4 (copy)
                        local AbsoluteSize = v13.AbsoluteSize

                        t4.Unit = math.max(AbsoluteSize.Y, 1)
                        t4.Centre = AbsoluteSize / 2
                        t4.Pose(v15)

                        for v17, v18 in ipairs(t4.Sounds) do
                            if not t4.Played[v17] and v15 >= v18.At then
                                t4.Played[v17] = true

                                if v15 - v18.At <= 0.25 then
                                    local Play = p33.Modules.Sound.Play
                                    local v19

                                    if v18.Speed or v18.Volume then
                                        v19 = {}
                                        v19.Name = v18.Name
                                        v19.PlaybackSpeed = v18.Speed
                                        v19.Volume = v18.Volume
                                    else
                                        v19 = v18.Name
                                    end

                                    Play(v19)
                                end
                            end
                        end
                    end

                    local ok, result = pcall(v16)

                    if ok then
                        if t4.EndAt <= v15 then
                            if connection then
                                connection:Disconnect()
                                connection = nil
                                n1 -= 1
                            end

                            v12:Destroy()
                        end
                    else
                        warn(string.format("[PurchaseFx] %s: %s", p34, (tostring(result))))

                        if connection then
                            connection:Disconnect()
                            connection = nil
                            n1 -= 1
                        end

                        v12:Destroy()
                    end
                end)
            else
                warn(string.format("[PurchaseFx] %s failed to start: %s", p34, (tostring(result))))
                v12:Destroy()
            end
        end
    end
end

return t1
