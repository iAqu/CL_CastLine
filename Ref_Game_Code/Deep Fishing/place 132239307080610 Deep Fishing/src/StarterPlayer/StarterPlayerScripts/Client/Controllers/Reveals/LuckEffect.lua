-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local ServerLuck = require(ReplicatedStorage.Shared.Services.ServerLuck)
local MutationLuck = require(ReplicatedStorage.Shared.Services.MutationLuck)
local BossLuck = require(ReplicatedStorage.Shared.Services.BossLuck)
local ItemLuck = require(ReplicatedStorage.Shared.Services.ItemLuck)
local HatchLuck = require(ReplicatedStorage.Shared.Services.HatchLuck)
local RandomRange = require(ReplicatedStorage.Shared.Modules.Math.RandomRange)
local lerp = math.lerp
local v1 = Color3.fromRGB(255, 102, 204)
local v2 = Color3.fromRGB(0, 205, 185)
local v3 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
local v4 = Color3.new(1, 1, 1)
local v5 = Color3.new(0, 0, 0)
local v6 = Color3.fromRGB(255, 200, 40)
local t1

local function getLootIcons() -- line: 86
    -- upvalues: ReplicatedStorage (copy), t1 (ref)
    if t1 then
        return t1
    end

    local t2 = {}

    local function v7() -- line: 91
        -- upvalues: ReplicatedStorage (copy)
        return require(ReplicatedStorage.Shared.Content.Item)
    end

    local ok, result = pcall(v7)

    if ok and type(result) == "table" then
        for _, v8 in ipairs({ "Chest", "Cage", "Scroll", "Shard" }) do
            local v9 = result[v8]

            for _, v10 in pairs(v9 and v9.Items or {}) do
                local v11 = type(v10.Icons) == "table" and v10.Icons.Default

                if v11 and (v10.RollWeight or 0) > 0 then
                    local v12 = tostring(v11)

                    if not string.find(v12, "rbxasset", 1, true) then
                        v12 = "rbxassetid://" .. v12
                    end

                    table.insert(t2, v12)
                end
            end
        end
    end

    if #t2 == 0 then
        t2 = { "rbxassetid://85472199494131" }
    end

    t1 = t2

    return t2
end

local v13 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 220, 40)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 235, 90)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(60, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 70, 255))
})
local t3 = {
    ServerLuck = {
        Attribute = "ServerLuck",
        Title = "SERVER LUCK",
        Style = "Burst",
        HudButton = "ServerLuck",
        Service = ServerLuck,
        Label = function(p1) -- Label | line: 131
            return string.format("x%d", p1)
        end,
        Tiers = {
            [2] = {
                I = 0.2,
                Accent = Color3.fromRGB(215, 255, 190),
                Deep = Color3.fromRGB(8, 60, 16)
            },
            [4] = {
                I = 0.4,
                Accent = Color3.fromRGB(255, 246, 180),
                Deep = Color3.fromRGB(86, 46, 0)
            },
            [8] = {
                I = 0.6,
                Accent = Color3.fromRGB(230, 190, 255),
                Deep = Color3.fromRGB(36, 0, 76)
            },
            [16] = {
                I = 0.8,
                Rainbow = true,
                Accent = Color3.fromRGB(255, 255, 255),
                Deep = Color3.fromRGB(50, 0, 60)
            },
            [24] = {
                I = 1,
                Heartbeat = true,
                Letterbox = true,
                Embers = true,
                Accent = Color3.fromRGB(255, 178, 60),
                Deep = Color3.fromRGB(58, 0, 4)
            },
            [32] = {
                I = 1,
                Heartbeat = true,
                Letterbox = true,
                Embers = true,
                Galaxy = true,
                Accent = Color3.fromRGB(255, 214, 150),
                Deep = Color3.fromRGB(44, 0, 66),
                Split = Color3.fromRGB(170, 60, 255)
            }
        }
    },
    MutationLuck = {
        Attribute = "MutationLuck",
        Title = "MUTATION LUCK",
        Style = "Vortex",
        HudButton = "ServerMutationLuck",
        Service = MutationLuck,
        Label = function(p2) -- Label | line: 166
            return string.format("x%g", math.round(p2 * 10) / 10)
        end,
        Tiers = {
            [1.5] = {
                I = 0.5,
                Accent = Color3.fromRGB(200, 250, 255),
                Deep = Color3.fromRGB(0, 40, 70),
                Split = Color3.fromRGB(255, 90, 200)
            },
            [2] = {
                I = 0.85,
                DoubleVortex = true,
                Accent = Color3.fromRGB(255, 215, 240),
                Deep = Color3.fromRGB(64, 0, 46),
                Split = Color3.fromRGB(40, 225, 255)
            }
        }
    },
    BossLuck = {
        Attribute = "BossLuck",
        Title = "BOSS LUCK",
        Style = "Jaws",
        HudButton = "ServerBossLuck",
        Service = BossLuck,
        Label = function(p3) -- Label | line: 180
            return string.format("x%g", math.round(p3 * 10) / 10)
        end,
        Tiers = {
            [1.5] = {
                I = 0.5,
                Letterbox = true,
                Accent = Color3.fromRGB(255, 226, 180),
                Deep = Color3.fromRGB(56, 16, 0),
                Split = Color3.fromRGB(255, 70, 50)
            },
            [2] = {
                I = 0.85,
                Letterbox = true,
                Heartbeat = true,
                Accent = Color3.fromRGB(235, 200, 255),
                Deep = Color3.fromRGB(40, 0, 66),
                Split = Color3.fromRGB(255, 120, 40)
            }
        }
    },
    ItemLuck = {
        Attribute = "ItemLuck",
        Title = "ITEM LUCK",
        Style = "Loot",
        HudButton = "ServerItemLuck",
        Service = ItemLuck,
        Label = function(p4) -- Label | line: 194
            return string.format("x%g", math.round(p4 * 10) / 10)
        end,
        Tiers = {
            [1.5] = {
                I = 0.5,
                Accent = Color3.fromRGB(220, 255, 230),
                Deep = Color3.fromRGB(0, 52, 26),
                Split = Color3.fromRGB(255, 215, 70)
            },
            [2] = {
                I = 0.85,
                Accent = Color3.fromRGB(205, 225, 255),
                Deep = Color3.fromRGB(0, 22, 80),
                Split = Color3.fromRGB(255, 215, 70)
            }
        }
    },
    HatchLuck = {
        Attribute = "HatchLuck",
        Title = "HATCH LUCK",
        Style = "Hatch",
        HudButton = "ServerHatchLuck",
        Service = HatchLuck,
        Label = function(p5) -- Label | line: 208
            return string.format("x%g", math.round(p5 * 10) / 10)
        end,
        Tiers = {
            [1.5] = {
                I = 0.5,
                Accent = Color3.fromRGB(255, 244, 190),
                Deep = Color3.fromRGB(80, 44, 0),
                Split = Color3.fromRGB(255, 140, 210)
            },
            [2] = {
                I = 0.85,
                Accent = Color3.fromRGB(220, 255, 220),
                Deep = Color3.fromRGB(0, 56, 20),
                Split = Color3.fromRGB(255, 140, 210)
            }
        }
    },
    DoubleCatch = {
        PlayerAttribute = "DoubleCatchLeft",
        Title = "DOUBLE CATCH",
        Style = "Twin",
        Whole = true,
        HudButton = "DoubleCatch",
        Service = {
            ColorFor = function() -- ColorFor | line: 222
                -- upvalues: v1 (copy)
                return v1
            end,
            IconFor = function(p6) -- IconFor | line: 225
                return if p6 > 0 then "rbxassetid://94014295176725" else nil
            end
        },
        Label = function(p7) -- Label | line: 232
            return string.format("%d %s", p7, if p7 == 1 then "CAST" else "CASTS")
        end,
        Tier = {
            I = 0.6,
            Accent = Color3.fromRGB(255, 220, 240),
            Deep = Color3.fromRGB(70, 0, 40),
            Split = Color3.fromRGB(255, 196, 232)
        }
    },
    ItemRush = {
        PlayerAttribute = "ItemRushLeft",
        Title = "ITEM RUSH",
        Style = "Current",
        Whole = true,
        Service = {
            ColorFor = function() -- ColorFor | line: 243
                -- upvalues: v2 (copy)
                return v2
            end,
            IconFor = function() -- IconFor | line: 246
                return nil
            end
        },
        Label = function(p8) -- Label | line: 252
            return string.format("%d %s", p8, if p8 == 1 then "THROW" else "THROWS")
        end,
        Tier = {
            I = 0.7,
            Accent = Color3.fromRGB(255, 226, 120),
            Deep = Color3.fromRGB(0, 44, 50)
        }
    },
    CoinsBoost = {
        Title = "COINS BOOST",
        Style = "Burst",
        HudButton = "Potion_Coins",
        Service = {
            ColorFor = function() -- ColorFor | line: 263
                -- upvalues: v6 (copy)
                return v6
            end,
            IconFor = function(p9) -- IconFor | line: 266
                return if p9 > 0 then "rbxassetid://85472199494131" else nil
            end
        },
        Label = function(p10) -- Label | line: 272
            return string.format("+%d%%", p10)
        end,
        Tier = {
            I = 0.5,
            Debris = "rbxassetid://138186839732653",
            Accent = Color3.fromRGB(255, 244, 170),
            Deep = Color3.fromRGB(86, 46, 0)
        }
    }
}
local t10 = {
    Pop = "Cloversfx",
    Tick = "CloverTick",
    Boom = "CloverBoom",
    Prize = "CloverPrice",
    Bass = "CloverBass"
}

local function make(p11, p12, p13) -- line: 291
    local v18 = Instance.new(p11)

    for v19, v20 in pairs(p12) do
        v18[v19] = v20
    end

    v18.Parent = p13

    return v18
end

local function tween(p14, p15, p16, p17, p18) -- line: 300
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p14, TweenInfo.new(p15, p17 or Enum.EasingStyle.Quad, p18 or Enum.EasingDirection.Out), p16)

    tween:Play()

    return tween
end

local function pick(p19) -- line: 306
    return p19[math.random(1, #p19)]
end

local function at(p20, p21) -- line: 310
    return UDim2.fromOffset(p20, p21)
end

local v21 = Vector2.new(0.5, 0.5)

local function isShown(p22) -- line: 318
    while true do
        if not p22 then
            return false
        end

        if not p22:IsA("GuiObject") or p22.Visible then
            if p22:IsA("ScreenGui") then
                return p22.Enabled
            end

            p22 = p22.Parent
            continue
        end

        break
    end

    return false
end

local t11 = {}

t11.__index = t11

function t11.new(p23, p24, p25, p26, p27, p28) -- line: 339
    -- upvalues: RunService (copy), t11 (copy)
    local self = setmetatable({}, t11)

    self.Gui = p23
    self.Sounds = p24
    self.Kind = p25
    self.Tier = p26
    self.Multiplier = p27
    self.Previous = p28
    self.Color = p25.Service.ColorFor(p27)

    local t13 = {
        Name = "Run",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local Frame = Instance.new("Frame")

    for v24, v25 in pairs(t13) do
        Frame[v24] = v25
    end

    Frame.Parent = p23
    self.Frame = Frame

    local AbsoluteSize = self.Frame.AbsoluteSize
    local X, Y = AbsoluteSize.X, AbsoluteSize.Y

    self.W = X
    self.H = Y
    self.U = self.H / 900
    self.S = self.H * 0.34

    local v26 = self.W * 0.5
    local v27 = self.H * 0.44

    self.Cx = v26
    self.Cy = v27
    self.Alive = true
    self.Updaters = {}
    self.Connection = RunService.RenderStepped:Connect(function(p29) -- line: 358
        -- upvalues: self (copy)
        self:Step(p29)
    end)

    return self
end

function t11:Step(p31) -- line: 364
    local elapsed = os.clock()
    local Updaters = self.Updaters
    local n1 = 1

    while n1 <= #Updaters do
        local v28 = Updaters[n1]
        local Fn = v28.Fn
        local v29 = elapsed - v28.Born
        local ok, result = pcall(Fn, v29, p31)
        local v30

        if ok then
            v30 = not not result
        else
            v30 = false
            warn("[LuckEffect]", result)
        end

        if v30 then
            n1 += 1
        else
            Updaters[n1] = Updaters[#Updaters]
            Updaters[#Updaters] = nil
        end
    end
end

function t11:Every(p33) -- line: 384
    table.insert(self.Updaters, {
        Fn = p33,
        Born = os.clock()
    })
end

function t11:After(p35, p36) -- line: 388
    task.delay(p35, function() -- line: 389
        -- upvalues: self (copy), p36 (copy)
        if self.Alive then
            p36()
        end
    end)
end

function t11.Temp(_, p38, p39) -- line: 396
    task.delay(p39, function() -- line: 397
        -- upvalues: p38 (copy)
        if p38.Parent then
            p38:Destroy()
        end
    end)

    return p38
end

function t11:Destroy() -- line: 405
    self.Alive = false
    self.Connection:Disconnect()
    self.Frame:Destroy()
end

function t11:Sound(p42, p43, p44, p45) -- line: 412
    local v31 = self.Sounds[p42]

    if v31 then
        local function go() -- line: 417
            -- upvalues: self (copy), p43 (copy), p44 (copy), v31 (copy)
            local clone = v31:Clone()

            clone.PlaybackSpeed = p43 or 1
            clone.Volume = v31.Volume * (p44 or 1)
            clone.Parent = self.Gui
            clone:Play()
            clone.Ended:Once(function() -- line: 423
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(12, function() -- line: 426
                -- upvalues: clone (copy)
                if clone.Parent then
                    clone:Destroy()
                end
            end)
        end

        if not (p45 and p45 > 0) then
            go()
        else
            task.delay(p45, go)
        end
    end
end

function t11:Dot(p47, p48, p49, p50, p51) -- line: 439
    -- upvalues: v21 (copy)
    local t15 = {
        BorderSizePixel = 0,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(p47, p48),
        Size = UDim2.fromOffset(p49, p49),
        BackgroundColor3 = p50,
        ZIndex = p51 or 20
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v32, v33 in pairs(t15) do
        Frame2[v32] = v33
    end

    Frame2.Parent = Frame

    local t16 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v34, v35 in pairs(t16) do
        UICorner[v34] = v35
    end

    UICorner.Parent = Frame2

    return Frame2
end

function t11:Ring(p53, p54, p55, p56, p57, p58) -- line: 448
    -- upvalues: v21 (copy)
    local t17 = {
        BackgroundTransparency = 1,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(p53, p54),
        Size = UDim2.fromOffset(p55, p55),
        ZIndex = p58 or 15
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v36, v37 in pairs(t17) do
        Frame2[v36] = v37
    end

    Frame2.Parent = Frame

    local t18 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v38, v39 in pairs(t18) do
        UICorner[v38] = v39
    end

    UICorner.Parent = Frame2

    local t19 = {
        Transparency = 0,
        Color = p56,
        Thickness = p57
    }
    local UIStroke = Instance.new("UIStroke")

    for v40, v41 in pairs(t19) do
        UIStroke[v40] = v41
    end

    UIStroke.Parent = Frame2

    return Frame2, UIStroke
end

function t11:Bar(p60, p61, p62, p63, p64, p65, p66, p67) -- line: 460
    -- upvalues: v21 (copy)
    local t20 = {
        BorderSizePixel = 0,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(p60, p61),
        Size = UDim2.fromOffset(p62, p63),
        Rotation = math.deg(p64) - 90,
        BackgroundColor3 = p65,
        ZIndex = p67 or 18
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v42, v43 in pairs(t20) do
        Frame2[v42] = v43
    end

    Frame2.Parent = Frame

    local t21 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v44, v45 in pairs(t21) do
        UICorner[v44] = v45
    end

    UICorner.Parent = Frame2

    local t22 = {
        Rotation = 90,
        Transparency = if p66 then NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 0)
        }) else NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local UIGradient = Instance.new("UIGradient")

    for v46, v47 in pairs(t22) do
        UIGradient[v46] = v47
    end

    UIGradient.Parent = Frame2

    return Frame2
end

function t11:Star(p69, p70, p71, p72, p73, p74) -- line: 476
    -- upvalues: TweenService (copy), RandomRange (copy), v4 (copy), v21 (copy)
    local t23 = {
        BackgroundTransparency = 1,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(p69, p70),
        Size = UDim2.fromOffset(p71, p71),
        Rotation = RandomRange(0, 45),
        ZIndex = p74 or 32
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v48, v49 in pairs(t23) do
        Frame2[v48] = v49
    end

    Frame2.Parent = Frame

    local t24 = {
        Scale = 0
    }
    local UIScale = Instance.new("UIScale")

    for v50, v51 in pairs(t24) do
        UIScale[v50] = v51
    end

    UIScale.Parent = Frame2

    for _, v52 in ipairs({ 0, 90 }) do
        local t25 = {
            BorderSizePixel = 0,
            AnchorPoint = v21,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.15, 1),
            Rotation = v52,
            BackgroundColor3 = p72
        }
        local Frame = Instance.new("Frame")

        for v53, v54 in pairs(t25) do
            Frame[v53] = v54
        end

        Frame.Parent = Frame2

        local t26 = {
            CornerRadius = UDim.new(0.5, 0)
        }
        local UICorner = Instance.new("UICorner")

        for v55, v56 in pairs(t26) do
            UICorner[v55] = v56
        end

        UICorner.Parent = Frame

        local t27 = {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }
        local UIGradient = Instance.new("UIGradient")

        for v57, v58 in pairs(t27) do
            UIGradient[v57] = v58
        end

        UIGradient.Parent = Frame
    end

    local t28 = {
        BorderSizePixel = 0,
        AnchorPoint = v21,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.24, 0.24),
        BackgroundColor3 = v4
    }
    local Frame3 = Instance.new("Frame")

    for v59, v60 in pairs(t28) do
        Frame3[v59] = v60
    end

    Frame3.Parent = Frame2

    local t29 = {
        CornerRadius = UDim.new(0.5, 0)
    }
    local UICorner = Instance.new("UICorner")

    for v61, v62 in pairs(t29) do
        UICorner[v61] = v62
    end

    UICorner.Parent = Frame3

    local v63 = p73 * 0.35
    local t30 = {
        Scale = 1
    }
    local Back = Enum.EasingStyle.Back

    TweenService:Create(UIScale, TweenInfo.new(v63, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t30):Play()

    local t31 = {
        Rotation = Frame2.Rotation + 90
    }
    local Linear = Enum.EasingStyle.Linear

    TweenService:Create(Frame2, TweenInfo.new(p73, Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t31):Play()
    self:After(p73 * 0.4, function() -- line: 503
        -- upvalues: p73 (copy), UIScale (copy), TweenService (copy)
        local v64 = p73 * 0.6
        local t32 = {
            Scale = 0
        }
        local Quad = Enum.EasingStyle.Quad
        local In = Enum.EasingDirection.In

        TweenService:Create(UIScale, TweenInfo.new(v64, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t32):Play()
    end)
    self:Temp(Frame2, p73 + 0.05)
end

function t11:Flash(p76, p77, p78) -- line: 509
    -- upvalues: TweenService (copy)
    local t33 = {
        BorderSizePixel = 0,
        ZIndex = 90,
        BackgroundColor3 = p76,
        BackgroundTransparency = p77,
        Size = UDim2.fromScale(1, 1)
    }
    local Frame = self.Frame
    local Frame2 = Instance.new("Frame")

    for v65, v66 in pairs(t33) do
        Frame2[v65] = v66
    end

    Frame2.Parent = Frame

    local t34 = {
        BackgroundTransparency = 1
    }
    local Quad = Enum.EasingStyle.Quad

    TweenService:Create(Frame2, TweenInfo.new(p78, Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t34):Play()
    self:Temp(Frame2, p78 + 0.05)
end

function t11:Tint(p80) -- line: 519
    if self.Tier.Rainbow then
        return Color3.fromHSV(math.random(), 0.75, 1)
    end

    return p80[math.random(1, #p80)]
end

function t11:CloverGalaxy(p82) -- line: 526
    -- upvalues: RandomRange (copy), lerp (copy), v21 (copy)
    local Cx, Cy, S, H = self.Cx, self.Cy, self.S, self.H

    for i = 1, 16 do
        self:After(i * 0.015, function() -- line: 529
            -- upvalues: self (copy), p82 (copy), Cx (copy), Cy (copy), S (copy), H (copy), i (copy), RandomRange (copy), lerp (copy), v21 (copy)
            local v68 = 6.283185307179586 * i / 16
            local v69 = S * RandomRange(0.16, 0.28)
            local v70 = H * RandomRange(0.3, 0.55)
            local v71 = RandomRange(90, 200) * (if i % 2 == 0 then 1 else -1)
            local v72 = RandomRange(1.1, 1.5)
            local t35 = {
                BackgroundTransparency = 1,
                ZIndex = 45,
                AnchorPoint = v21
            }

            t35.Position = UDim2.fromOffset(Cx, Cy)

            local v73 = v69 * 0.5
            local v74 = v69 * 0.5

            t35.Size = UDim2.fromOffset(v73, v74)
            t35.Image = p82
            t35.ScaleType = Enum.ScaleType.Fit

            local Frame = self.Frame
            local ImageLabel = Instance.new("ImageLabel")

            for v75, v76 in pairs(t35) do
                ImageLabel[v75] = v76
            end

            ImageLabel.Parent = Frame
            self:Every(function(p83) -- line: 539
                -- upvalues: v68 (copy), v69 (copy), v70 (copy), v71 (copy), v72 (copy), ImageLabel (copy), Cx (copy), Cy (copy), lerp (copy)
                local v77 = p83 / v72

                if v77 >= 1 then
                    ImageLabel:Destroy()

                    return false
                end

                local v79 = 1 - math.exp(-3 * p83)
                local v80 = v68 + v79 * 1.4
                local v81 = Cx + math.cos(v80) * v70 * v79
                local v82 = Cy + math.sin(v80) * v70 * v79

                ImageLabel.Position = UDim2.fromOffset(v81, v82)

                local v85 = v69 * lerp(0.5, 1, (math.min(p83 / 0.35, 1)))

                ImageLabel.Size = UDim2.fromOffset(v85, v85)
                ImageLabel.Rotation = v71 * p83
                ImageLabel.ImageTransparency = math.clamp((v77 - 0.6) / 0.4, 0, 1)

                return true
            end)
        end)
    end
end

function t11:CountValues() -- line: 565
    local Previous, Multiplier = self.Previous, self.Multiplier
    local t36 = {}

    if self.Kind.Style == "Burst" or self.Kind.Whole then
        local v90 = math.min(Multiplier - Previous - 1, math.round(7 * self.Tier.I) + 5)
        local v91 = Previous

        for i = 1, v90 do
            local v93 = math.round(Previous + (Multiplier - Previous) * (i / (v90 + 1)) ^ 1.25)

            if v91 < v93 and v93 < Multiplier then
                v91 = v93
                table.insert(t36, v93)
            end
        end
    else
        local v95 = math.round(Previous * 10) + 1

        while true and v95 < math.round(Multiplier * 10) do
            table.insert(t36, v95 / 10)
            v95 += 1
        end
    end

    return t36
end

function t11:Play() -- line: 589
    -- upvalues: TweenService (copy), RandomRange (copy), lerp (copy), v3 (copy), v4 (copy), v5 (copy), getLootIcons (copy), v13 (copy), v21 (copy)
    local Kind, Tier = self.Kind, self.Tier
    local I = Tier.I
    local S, U, H, Cx = self.S, self.U, self.H, self.Cx
    local Cy, Color = self.Cy, self.Color
    local Accent, Deep = Tier.Accent, Tier.Deep
    local v98 = Tier.Split or Accent
    local v99 = Kind.Style == "Vortex"
    local v100 = Kind.Style == "Jaws"
    local v101 = Kind.Style == "Loot"
    local v102 = Kind.Style == "Hatch"
    local v103 = Kind.Style == "Twin"
    local v104 = Kind.Style ~= "Burst" and not v103
    local t37 = if v104 or Tier.Galaxy then { Color, v98, Accent } else { Color, Accent, v4 }
    local v105 = 1 + 1.5 * I
    local v106 = 1.7 + 0.9 * I
    local v107 = Kind.Service.IconFor(self.Multiplier) or ""
    local v108 = Kind.Service.IconFor(self.Previous)
    local t38 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = v5,
        Size = UDim2.fromScale(1, 1)
    }
    local v109 = self.Frame
    local Frame = Instance.new("Frame")

    for v110, v111 in pairs(t38) do
        Frame[v110] = v111
    end

    Frame.Parent = v109
    v109 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://15958884095",
        ImageTransparency = 1,
        ZIndex = 2
    }

    if Tier.Galaxy then
        v109.ImageColor3 = v98
    else
        v109.ImageColor3 = Color
    end

    v109.Size = UDim2.fromScale(1, 1)

    local v112 = self.Frame
    local ImageLabel = Instance.new("ImageLabel")

    for v113, v114 in pairs(v109) do
        ImageLabel[v113] = v114
    end

    ImageLabel.Parent = v112
    v109 = {
        BackgroundTransparency = 0.74 - 0.12 * I
    }
    v112 = Enum.EasingStyle.Sine
    TweenService:Create(Frame, TweenInfo.new(v105, v112 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v109):Play()

    local v115 = false
    local t39 = {}
    local Frame2

    if Tier.Letterbox then
        for _, v116 in ipairs({ true, false }) do
            Frame2 = {
                BorderSizePixel = 0,
                ZIndex = 80
            }
            Frame2.AnchorPoint = Vector2.new(0, v116 and 0 or 1)
            Frame2.Position = UDim2.fromScale(0, v116 and 0 or 1)
            Frame2.Size = UDim2.new(1, 0, 0, 0)
            Frame2.BackgroundColor3 = v5

            local new = self.Frame
            local Frame = Instance.new("Frame")

            for v117, v118 in pairs(Frame2) do
                Frame[v117] = v118
            end

            Frame.Parent = new
            Frame2 = {
                Size = UDim2.new(1, 0, 0, H * 0.075)
            }
            new = Enum.EasingStyle.Quint
            TweenService:Create(Frame, TweenInfo.new(0.6, new or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
            table.insert(t39, Frame)
        end
    end

    local t40 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://96469859456803",
        ImageTransparency = 1,
        ZIndex = 10,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(Cx, Cy)
    }
    local Frame3 = S * 2.6
    local v119 = S * 2.6

    t40.Size = UDim2.fromOffset(Frame3, v119)
    t40.ImageColor3 = Color

    local v120 = self.Frame
    local ImageLabel2 = Instance.new("ImageLabel")

    for v121, v122 in pairs(t40) do
        ImageLabel2[v121] = v122
    end

    ImageLabel2.Parent = v120
    v120 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://96469859456803",
        ImageTransparency = 1,
        ZIndex = 11,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(Cx, Cy)
    }
    v119 = S * 2

    local v123 = S * 2

    v120.Size = UDim2.fromOffset(v119, v123)
    v120.ImageColor3 = v98
    Frame3 = self.Frame

    local ImageLabel3 = Instance.new("ImageLabel")

    for v124, v125 in pairs(v120) do
        ImageLabel3[v124] = v125
    end

    ImageLabel3.Parent = Frame3
    v120 = {
        ImageTransparency = 0.72
    }
    Frame3 = Enum.EasingStyle.Sine
    TweenService:Create(ImageLabel2, TweenInfo.new(v105, Frame3 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v120):Play()

    local n2 = 14
    local n3 = -22

    self:Every(function(p86, p87) -- line: 647
        -- upvalues: Tier (copy), ImageLabel2 (copy), ImageLabel3 (copy), n2 (ref), n3 (ref), lerp (copy)
        n2 = lerp(n2, 16, (math.min(p87 * 1.2, 1)))
        n3 = lerp(n3, -24, (math.min(p87 * 1.2, 1)))
        ImageLabel2.Rotation += n2 * p87
        ImageLabel3.Rotation += n3 * p87

        if Tier.Rainbow then
            ImageLabel2.ImageColor3 = Color3.fromHSV(p86 * 0.22 % 1, 0.7, 1)
        end

        return true
    end)
    v123 = {
        BackgroundTransparency = 1,
        ZIndex = 50,
        AnchorPoint = v21,
        Position = UDim2.fromOffset(Cx, Cy),
        Size = UDim2.fromOffset(S, S)
    }
    Frame2 = self.Frame

    local Frame4 = Instance.new("Frame")

    for v132, v133 in pairs(v123) do
        Frame4[v132] = v133
    end

    Frame4.Parent = Frame2
    Frame2 = {
        Scale = 0
    }

    local UIScale = Instance.new("UIScale")

    for v134, v135 in pairs(Frame2) do
        UIScale[v134] = v135
    end

    UIScale.Parent = Frame4

    local function layer(p88, p89, p90, p91) -- line: 663
        -- upvalues: Frame4 (copy), v21 (copy)
        local t41 = {
            BackgroundTransparency = 1,
            AnchorPoint = v21,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = p88,
            ImageColor3 = p89,
            ImageTransparency = p90,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = p91
        }
        local ImageLabel = Instance.new("ImageLabel")

        for v136, v137 in pairs(t41) do
            ImageLabel[v136] = v137
        end

        ImageLabel.Parent = Frame4

        return ImageLabel
    end

    local v138 = layer(v107, Color, 1, 1)
    local v139 = layer(v107, v98, 1, 2)
    local v140 = if v104 or not v108 then v107 else v108
    local v142 = layer(v140, if v104 or not v108 then Color3.fromRGB(40, 40, 48) else v4, 0, 3)
    local v143
    local elapsed = os.clock()

    local function setClover(p92) -- line: 680
        -- upvalues: v143 (ref), elapsed (ref)
        v143 = p92
        elapsed = os.clock()
    end

    self:Every(function(_, p94) -- line: 684
        -- upvalues: Cx (copy), Cy (copy), Frame4 (copy), UIScale (copy), v143 (ref), elapsed (ref)
        if not v143 then
            return true
        end

        local v144, v145, v146, v147 = v143(os.clock() - elapsed, p94)

        UIScale.Scale = v144
        Frame4.Rotation = v145

        local v148 = Cx + v146
        local v149 = Cy + v147

        Frame4.Position = UDim2.fromOffset(v148, v149)

        return true
    end)

    local Label = Kind.Label
    local v141 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        ZIndex = 60,
        AnchorPoint = v21
    }
    local v150 = Cy + S * 0.6

    v141.Position = UDim2.fromOffset(Cx, v150)
    v150 = S * 1.9

    local v151 = S * 0.36

    v141.Size = UDim2.fromOffset(v150, v151)
    v141.FontFace = v3
    v141.Text = Label(self.Previous)
    v141.TextColor3 = v4

    local Frame5 = self.Frame
    local TextLabel = Instance.new("TextLabel")

    for v152, v153 in pairs(v141) do
        TextLabel[v152] = v153
    end

    TextLabel.Parent = Frame5
    Frame5 = {
        Transparency = 1,
        Color = Deep
    }
    Frame5.Thickness = math.max(2, 5 * U)

    local UIStroke = Instance.new("UIStroke")

    for v155, v156 in pairs(Frame5) do
        UIStroke[v155] = v156
    end

    UIStroke.Parent = TextLabel
    v150 = {
        Scale = 0.8
    }

    local UIScale2 = Instance.new("UIScale")

    for v157, v158 in pairs(v150) do
        UIScale2[v157] = v158
    end

    UIScale2.Parent = TextLabel
    v150 = if Tier.Rainbow then v13 else ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color),
        ColorSequenceKeypoint.new(0.42, Color),
        ColorSequenceKeypoint.new(0.5, v4),
        ColorSequenceKeypoint.new(0.58, Color),
        ColorSequenceKeypoint.new(1, Color)
    })

    local v154 = {
        Color = v150,
        Offset = Vector2.new(-1, 0)
    }
    local UIGradient = Instance.new("UIGradient")

    for v159, v160 in pairs(v154) do
        UIGradient[v159] = v160
    end

    UIGradient.Parent = TextLabel
    v154 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        ZIndex = 60,
        AnchorPoint = v21
    }

    local TextLabel2 = Cy - S * 0.92

    v154.Position = UDim2.fromOffset(Cx, TextLabel2)
    TextLabel2 = S * 2.6

    local v161 = S * 0.2

    v154.Size = UDim2.fromOffset(TextLabel2, v161)
    v154.FontFace = v3
    v154.Text = Kind.Title
    v154.TextColor3 = v4

    local UIStroke2 = self.Frame

    TextLabel2 = Instance.new("TextLabel")

    for v162, v163 in pairs(v154) do
        TextLabel2[v162] = v163
    end

    TextLabel2.Parent = UIStroke2
    v154 = {
        Transparency = 1,
        Color = Deep
    }
    v154.Thickness = math.max(2, 4 * U)
    UIStroke2 = Instance.new("UIStroke")

    for v164, v165 in pairs(v154) do
        UIStroke2[v164] = v165
    end

    UIStroke2.Parent = TextLabel2
    v154 = {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v4),
            ColorSequenceKeypoint.new(1, Accent)
        })
    }

    local UIGradient2 = Instance.new("UIGradient")

    for v166, v167 in pairs(v154) do
        UIGradient2[v166] = v167
    end

    UIGradient2.Parent = TextLabel2
    self:Sound("Pop", 0.9, 1)

    if I >= 0.6 then
        self:Sound("Bass", 0.78 - 0.25 * (I - 0.6), 1)
    end

    local t42 = {}
    local Frame6

    if Tier.Heartbeat then
        for _, v168 in ipairs({ 0.28, 0.52, 0.72, 0.88 }) do
            Frame6 = v105 * v168
            table.insert(t42, Frame6)
            self:After(Frame6, function() -- line: 738
                -- upvalues: self (copy)
                self:Sound("Boom", 0.42, 0.55)
            end)
        end
    end

    self:Every(function(p95) -- line: 746
        -- upvalues: v105 (copy), ImageLabel (copy), v115 (ref), t42 (copy), lerp (copy)
        if v115 then
            return false
        end

        local v172 = lerp(1, 0.5, (math.sin(math.clamp(p95 / v105, 0, 1) * 3.141592653589793 / 2)))

        for _, v173 in ipairs(t42) do
            if v173 <= p95 then
                v172 -= math.exp(-(p95 - v173) * 7) * 0.4
            end
        end

        ImageLabel.ImageTransparency = math.max(v172, 0.08)

        return true
    end)

    v143 = function(p96, p97) -- line: 761
        -- upvalues: I (copy), U (copy), v105 (copy), t42 (copy), v99 (copy), RandomRange (copy), lerp (copy)
        local v176 = math.clamp(p96 / v105, 0, 1)
        local v178 = 1 - (1 - math.min(p96 / 0.35, 1)) ^ 3
        local v179 = (v176 * 0.2 + 0.7) * v178
        local v181 = math.clamp((p96 - (v105 - 0.16)) / 0.16, 0, 1)
        local v183 = lerp(v179, 0.62, v181 * v181)

        for _, v184 in ipairs(t42) do
            if v184 <= p96 then
                v183 += math.exp(-(p96 - v184) * 12) * 0.1
            end
        end

        local v186 = (1.5 + 7 * I) * U * v176 * v176
        local v188 = math.sin(p96 * 17) * (v176 * 6 + 2) * v176

        if v99 and math.random() < p97 * 7 * v176 then
            v188 += RandomRange(-10, 10)
        end

        return v183, v188, RandomRange(-v186, v186), RandomRange(-v186, v186)
    end

    elapsed = os.clock()
    self:After(0.15, function() -- line: 781
        -- upvalues: TextLabel (copy), UIStroke (copy), TweenService (copy)
        local t43 = {
            TextTransparency = 0.1
        }

        TweenService:Create(TextLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t43):Play()

        local t44 = {
            Transparency = 0
        }

        TweenService:Create(UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t44):Play()
    end)

    local v189 = self:CountValues()
    local v190

    for v191, v192 in ipairs(v189) do
        v190 = v105 * 0.86 * (v191 / (#v189 + 1)) ^ 0.65
        self:After(v190, function() -- line: 787
            -- upvalues: self (copy), Label (copy), TextLabel (copy), UIScale2 (copy), v189 (copy), v191 (copy), v192 (copy), TweenService (copy)
            TextLabel.Text = Label(v192)
            UIScale2.Scale = 1.12

            local t45 = {
                Scale = 0.85
            }

            TweenService:Create(UIScale2, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t45):Play()
            self:Sound("Tick", 0.75 + 0.8 * (v191 / #v189), 0.9)
        end)
    end

    local v193, v194

    if v100 or v103 then
        v193 = 0
    else
        v194 = 2 * I
        v193 = math.round(v194) + 2
    end

    local v195

    for i = 1, v193 do
        v195 = v105 * ((i / v193) ^ 0.9 * 0.72 + 0.15)
        self:After(v195, function() -- line: 798
            -- upvalues: self (copy), Tier (copy), I (copy), S (copy), U (copy), Cx (copy), Cy (copy), Color (copy), v98 (copy), v104 (copy), i (copy), TweenService (copy)
            local v199, v200 = self:Ring(Cx, Cy, S * 2.6, if not not ((v104 or Tier.Galaxy) and i % 2 == 0) then v98 else Color, 2 + 3 * U, 15)

            v200.Transparency = 1

            local v201 = S * 0.85
            local v202 = S * 0.85
            local t46 = {
                Size = UDim2.fromOffset(v201, v202)
            }
            local Quad = Enum.EasingStyle.Quad
            local In = Enum.EasingDirection.In

            TweenService:Create(v199, TweenInfo.new(0.38, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t46):Play()

            local t47 = {
                Transparency = 0.15,
                Thickness = (5 + 6 * I) * U
            }
            local Quad2 = Enum.EasingStyle.Quad
            local In2 = Enum.EasingDirection.In

            TweenService:Create(v200, TweenInfo.new(0.38, Quad2 or Enum.EasingStyle.Quad, In2 or Enum.EasingDirection.Out), t47):Play()
            self:Temp(v199, 0.4)
        end)
    end

    local v203, Frame7

    if v99 then
        local n4 = 0

        self:Every(function(p98, p99) -- line: 810
            -- upvalues: self (copy), Tier (copy), I (copy), S (copy), U (copy), H (copy), Cx (copy), Cy (copy), v105 (copy), v115 (ref), n4 (ref), t37 (copy), RandomRange (copy), lerp (copy)
            if v115 then
                return false
            end

            n4 += p99 * (40 + 50 * I) * (0.45 + p98 / v105)

            while n4 >= 1 do
                n4 -= 1

                local v205 = if not (Tier.DoubleVortex and math.random() < 0.5) then 1 else -1
                local v206 = RandomRange(0, 6.283185307179586)
                local v207 = H * RandomRange(0.4, 0.62)
                local v208 = RandomRange(0.7, 0.95)
                local v209 = RandomRange(9, 17) * U + 3
                local v212 = self:Dot(Cx + math.cos(v206) * v207, Cy + math.sin(v206) * v207, v209, t37[math.random(1, #t37)], 20)

                v212.BackgroundTransparency = 0.05

                local v213 = v205 * RandomRange(2.2, 3.2) * 3.141592653589793

                self:Every(function(p100) -- line: 823
                    -- upvalues: v206 (copy), v207 (copy), v208 (copy), v209 (copy), v212 (copy), v213 (copy), S (copy), Cx (copy), Cy (copy), lerp (copy)
                    local v214 = p100 / v208

                    if v214 >= 1 then
                        v212:Destroy()

                        return false
                    end

                    local v217 = lerp(v207, S * 0.1, v214 * v214)
                    local v218 = v206 + v213 * v214 ^ 1.5
                    local v219 = Cx + math.cos(v218) * v217
                    local v220 = Cy + math.sin(v218) * v217

                    v212.Position = UDim2.fromOffset(v219, v220)

                    local v221 = v209 * (1 - 0.6 * v214)

                    v212.Size = UDim2.fromOffset(v221, v221)
                    v212.BackgroundTransparency = 0.05 + 0.8 * v214 ^ 3

                    return true
                end)
            end

            return true
        end)
        self:Every(function(p101) -- line: 841
            -- upvalues: U (copy), v105 (copy), v115 (ref), v138 (copy), v139 (copy), v142 (copy), RandomRange (copy)
            if v115 then
                return false
            end

            local v223 = math.min(p101 / v105, 1)
            local v224 = (v223 * 24 + 5) * U + 2

            v138.ImageTransparency = 0.45 - v223 * 0.3
            v139.ImageTransparency = 0.45 - v223 * 0.3
            v138.Position = UDim2.new(0.5, -v224 + RandomRange(-2, 2) * U, 0.5, RandomRange(-2, 2) * U * v223)
            v139.Position = UDim2.new(0.5, v224 + RandomRange(-2, 2) * U, 0.5, RandomRange(-2, 2) * U * v223)

            local v225 = v223 * 0.5 + 0.25

            v142.ImageColor3 = Color3.new(v225, v225, v225)

            return true
        end)
    elseif v100 then
        local v226 = H * 1.25

        v194 = H * 0.36

        local v227 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 4,
            AnchorPoint = v21
        }
        local UIScale = -v226 * 0.6

        v195 = Cy + H * 0.06
        v227.Position = UDim2.fromOffset(UIScale, v195)
        v227.Size = UDim2.fromOffset(v226, v194)
        v227.BackgroundColor3 = Deep:Lerp(v5, 0.4)
        Frame6 = self.Frame

        local Frame = Instance.new("Frame")

        for v228, v229 in pairs(v227) do
            Frame[v228] = v229
        end

        Frame.Parent = Frame6
        v227 = {
            CornerRadius = UDim.new(0.5, 0)
        }
        Frame6 = Instance.new("UICorner")

        for v230, v231 in pairs(v227) do
            Frame6[v230] = v231
        end

        Frame6.Parent = Frame
        v227 = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.45, 0.55),
            NumberSequenceKeypoint.new(1, 0.45)
        })
        Frame6 = {
            Transparency = v227
        }
        UIScale = Instance.new("UIGradient")

        for v232, v233 in pairs(Frame6) do
            UIScale[v232] = v233
        end

        UIScale.Parent = Frame
        UIScale = {
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            AnchorPoint = v21,
            Position = UDim2.fromScale(0.55, 0.5),
            Size = UDim2.fromScale(0.86, 0.6),
            BackgroundColor3 = Deep:Lerp(v5, 0.6)
        }

        local Frame2 = Instance.new("Frame")

        for v234, v235 in pairs(UIScale) do
            Frame2[v234] = v235
        end

        Frame2.Parent = Frame
        UIScale = {
            CornerRadius = UDim.new(0.5, 0)
        }
        v195 = Instance.new("UICorner")

        for v236, v237 in pairs(UIScale) do
            v195[v236] = v237
        end

        v195.Parent = Frame2
        UIScale = {
            Transparency = v227
        }
        v195 = Instance.new("UIGradient")

        for v238, v239 in pairs(UIScale) do
            v195[v238] = v239
        end

        v195.Parent = Frame2
        UIScale = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = v21,
            Position = UDim2.fromScale(0.86, 0.36),
            Size = UDim2.fromScale(0.012, 0.16),
            BackgroundColor3 = v98
        }

        local Frame3 = Instance.new("Frame")

        for v240, v241 in pairs(UIScale) do
            Frame3[v240] = v241
        end

        Frame3.Parent = Frame2
        UIScale = {
            CornerRadius = UDim.new(0.5, 0)
        }
        v195 = Instance.new("UICorner")

        for v242, v243 in pairs(UIScale) do
            v195[v242] = v243
        end

        v195.Parent = Frame3

        local v244 = v105 + 0.9

        self:Every(function(p102) -- line: 881
            -- upvalues: self (copy), H (copy), Cy (copy), v105 (copy), v115 (ref), v226 (copy), Frame (copy), Frame2 (copy), Frame3 (copy), v244 (copy), lerp (copy)
            local v246 = math.min(p102 / v244, 1)
            local v247 = v246 * v246 * (3 - v246 * 2)
            local v250 = lerp(-v226 * 0.6, self.W + v226 * 0.6, v247)
            local v253 = Cy + H * 0.06 + math.sin(p102 * 1.6) * H * 0.012

            Frame.Position = UDim2.fromOffset(v250, v253)

            if v115 then
                Frame.BackgroundTransparency = math.min(Frame.BackgroundTransparency + 0.06, 1)
                Frame2.BackgroundTransparency = lerp(0.35, 1, Frame.BackgroundTransparency)
                Frame3.BackgroundTransparency = Frame.BackgroundTransparency

                return Frame.BackgroundTransparency < 1
            end

            Frame.BackgroundTransparency = lerp(1, 0.2, (math.min(p102 / 0.6, 1)))

            local v258 = math.clamp((p102 - v105 * 0.3) / 0.3, 0, 1)
            local v260 = math.abs(p102 - v105 * 0.62) < 0.07 and 0.15 or 1

            Frame3.Size = UDim2.fromScale(0.012, v258 * 0.16 * v260)
            Frame3.BackgroundTransparency = 1 - v258

            return v246 < 1
        end)
        v195 = math.round(2 * I) + 3

        for i = 1, v195 do
            v203 = v105 * 0.9 * (i / (v195 + 1)) ^ 0.75
            self:After(v203, function() -- line: 903
                -- upvalues: self (copy), S (copy), U (copy), H (copy), Cx (copy), Cy (copy), Color (copy), v98 (copy), i (copy), TweenService (copy)
                local v265, v266 = self:Ring(Cx, Cy, S * 0.6, if i % 2 == 0 then v98 else Color, math.max(2, 3 * U), 14)

                v266.Transparency = 0.15

                local v267 = H * 1.4
                local v268 = H * 1.4
                local t48 = {
                    Size = UDim2.fromOffset(v267, v268)
                }
                local Quad = Enum.EasingStyle.Quad

                TweenService:Create(v265, TweenInfo.new(1.1, Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t48):Play()

                local t49 = {
                    Transparency = 1,
                    Thickness = 1
                }
                local Quad2 = Enum.EasingStyle.Quad

                TweenService:Create(v266, TweenInfo.new(1.1, Quad2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t49):Play()
                self:Temp(v265, 1.1)
            end)
        end

        local function jaw(p103) -- line: 914
            -- upvalues: self (copy), H (copy), Cx (copy), Accent (copy), Deep (copy), v4 (copy), v5 (copy), v21 (copy)
            local t50 = {
                BackgroundTransparency = 1,
                ZIndex = 85
            }

            t50.AnchorPoint = Vector2.new(0.5, p103 and 1 or 0)

            local v269 = if p103 then -H * 0.1 else H * 1.1

            t50.Position = UDim2.fromOffset(Cx, v269)

            local v270 = self.W * 1.3
            local v271 = H * 0.62

            t50.Size = UDim2.fromOffset(v270, v271)

            local Frame = self.Frame
            local Frame2 = Instance.new("Frame")

            for v272, v273 in pairs(t50) do
                Frame2[v272] = v273
            end

            Frame2.Parent = Frame

            local t51 = {
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Deep:Lerp(v5, 0.55)
            }
            local Frame3 = Instance.new("Frame")

            for v274, v275 in pairs(t51) do
                Frame3[v274] = v275
            end

            Frame3.Parent = Frame2

            for i = 1, 11 do
                local t52 = {
                    Rotation = 45,
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    AnchorPoint = v21,
                    Position = UDim2.new((i - (p103 and 0.5 or 0)) / 11, 0, p103 and 1 or 0, 0)
                }
                local v276 = H * 0.08
                local v277 = H * 0.08

                t52.Size = UDim2.fromOffset(v276, v277)
                t52.BackgroundColor3 = Accent:Lerp(v4, 0.55)

                local Frame = Instance.new("Frame")

                for v278, v279 in pairs(t52) do
                    Frame[v278] = v279
                end

                Frame.Parent = Frame2
            end

            return Frame2
        end

        local v280 = jaw(true)
        local v281 = jaw(false)

        self.Jaws = { v280, v281 }
        v203 = v105 - 0.17
        Frame7 = math.max(v203, 0)
        self:After(Frame7, function() -- line: 936
            -- upvalues: H (copy), Cx (copy), Cy (copy), v280 (copy), v281 (copy), TweenService (copy)
            local v282 = Cy + H * 0.02
            local t53 = {
                Position = UDim2.fromOffset(Cx, v282)
            }
            local Quad = Enum.EasingStyle.Quad
            local In = Enum.EasingDirection.In

            TweenService:Create(v280, TweenInfo.new(0.17, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t53):Play()

            local v283 = Cy - H * 0.02
            local t54 = {
                Position = UDim2.fromOffset(Cx, v283)
            }
            local Quad2 = Enum.EasingStyle.Quad
            local In2 = Enum.EasingDirection.In

            TweenService:Create(v281, TweenInfo.new(0.17, Quad2 or Enum.EasingStyle.Quad, In2 or Enum.EasingDirection.Out), t54):Play()
        end)
    elseif v102 then
        local v284 = S * 1.05
        local t55 = {
            BackgroundTransparency = 1,
            Image = "rbxassetid://84964292084308",
            ImageTransparency = 1,
            ZIndex = 55,
            AnchorPoint = v21,
            Position = UDim2.fromOffset(Cx, Cy),
            Size = UDim2.fromOffset(v284, v284),
            ScaleType = Enum.ScaleType.Fit
        }

        Frame6 = self.Frame

        local ImageLabel = Instance.new("ImageLabel")

        for v285, v286 in pairs(t55) do
            ImageLabel[v285] = v286
        end

        ImageLabel.Parent = Frame6
        Frame6 = {
            Scale = 0.6
        }

        local UIScale = Instance.new("UIScale")

        for v287, v288 in pairs(Frame6) do
            UIScale[v287] = v288
        end

        UIScale.Parent = ImageLabel
        Frame6 = {
            ImageTransparency = 0
        }
        TweenService:Create(ImageLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame6):Play()
        Frame6 = {
            Scale = 1
        }

        local Back = Enum.EasingStyle.Back

        TweenService:Create(UIScale, TweenInfo.new(0.4, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame6):Play()
        self.HatchEgg = ImageLabel
        v142.ImageTransparency = 1
        self:Every(function(p104) -- line: 953
            -- upvalues: H (copy), Cx (copy), Cy (copy), v105 (copy), v115 (ref), ImageLabel (copy), lerp (copy)
            if v115 then
                return false
            end

            local v290 = math.min(p104 / v105, 1)
            local v292 = lerp(3, 16, v290 * v290)
            local v293 = lerp(5, 15, v290)
            local v296 = math.max(math.sin(p104 * lerp(2.2, 6, v290)), 0)

            ImageLabel.Rotation = math.sin(p104 * v293) * v292 * v296

            local v300 = Cy - math.abs((math.sin(p104 * v293 * 0.5))) * H * 0.012 * v296 * v290

            ImageLabel.Position = UDim2.fromOffset(Cx, v300)

            return true
        end)

        local n5 = 0

        self:Every(function(p105, p106) -- line: 968
            -- upvalues: self (copy), U (copy), Cx (copy), Cy (copy), Accent (copy), v98 (copy), v105 (copy), v115 (ref), v284 (copy), n5 (ref), RandomRange (copy), v4 (copy)
            if v115 then
                return false
            end

            n5 += p106 * (2 + 10 * (p105 / v105) ^ 2)

            while n5 >= 1 do
                n5 -= 1

                local v302 = RandomRange(0, 6.283185307179586)
                local v303 = Cx + math.cos(v302) * v284 * 0.36
                local v304 = Cy + math.sin(v302) * v284 * 0.44
                local v305 = RandomRange(18, 34) * U + 6
                local t56 = {
                    Accent,
                    v4,
                    v98
                }

                self:Star(v303, v304, v305, t56[math.random(1, #t56)], RandomRange(0.3, 0.45), 58)
            end

            return true
        end)
    elseif v103 then
        v194 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 52,
            AnchorPoint = v21,
            Position = UDim2.fromOffset(Cx, Cy)
        }
        Frame6 = S * 0.2
        v194.Size = UDim2.fromOffset(2, Frame6)
        v194.BackgroundColor3 = v4

        local v306 = self.Frame
        local Frame = Instance.new("Frame")

        for v307, v308 in pairs(v194) do
            Frame[v307] = v308
        end

        Frame.Parent = v306
        v194 = {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }
        v306 = Instance.new("UIGradient")

        for v309, v310 in pairs(v194) do
            v306[v309] = v310
        end

        v306.Parent = Frame
        self.TwinSeam = Frame
        self:Every(function(p107) -- line: 994
            -- upvalues: S (copy), U (copy), v105 (copy), v115 (ref), v138 (copy), v139 (copy), v142 (copy), Frame (copy), lerp (copy)
            if v115 then
                return false
            end

            local v312 = math.min(p107 / v105, 1)
            local v315 = math.max(math.sin(p107 * lerp(3, 10, v312)), 0) ^ 2
            local v316 = S * (v312 * 0.13 * v312 + 0.03) * (v315 * 0.6 + 0.4)

            v138.ImageTransparency = lerp(0.85, 0.3, v312)
            v139.ImageTransparency = lerp(0.85, 0.3, v312)
            v138.Position = UDim2.new(0.5, -v316, 0.5, 0)
            v139.Position = UDim2.new(0.5, v316, 0.5, 0)
            v138.Rotation = v312 * -9 * v315
            v139.Rotation = v312 * 9 * v315

            local v318 = math.max(2, (v312 * 4 + 2) * U)
            local v319 = S * lerp(0.2, 1.1, v312)

            Frame.Size = UDim2.fromOffset(v318, v319)
            Frame.BackgroundTransparency = math.clamp(1 - v312 * (v315 * 0.45 + 0.55), 0.05, 1)

            local v321 = v312 * 0.4 + 0.25

            v142.ImageColor3 = Color3.new(v321, v321, v321)

            return true
        end)

        local n6 = 0

        self:Every(function(p108, p109) -- line: 1015
            -- upvalues: self (copy), S (copy), U (copy), Cx (copy), Cy (copy), Color (copy), v98 (copy), v105 (copy), v115 (ref), n6 (ref), RandomRange (copy)
            if v115 then
                return false
            end

            n6 += p109 * (3 + 9 * (p108 / v105) ^ 2)

            while n6 >= 1 do
                n6 -= 1

                local v323 = S * RandomRange(0.35, 0.85)
                local v324 = S * RandomRange(-0.55, 0.55)
                local v325 = RandomRange(16, 30) * U + 6
                local v326 = RandomRange(0.35, 0.5)

                self:Star(Cx - v323, Cy + v324, v325, Color, v326, 58)
                self:Star(Cx + v323, Cy + v324, v325, v98, v326, 58)
            end

            return true
        end)
    elseif v101 then
        local v331 = getLootIcons()
        local n7 = 0

        self:Every(function(p110, p111) -- line: 1033
            -- upvalues: self (copy), I (copy), S (copy), H (copy), Cx (copy), Cy (copy), v105 (copy), v115 (ref), v331 (copy), n7 (ref), TweenService (copy), RandomRange (copy), v21 (copy)
            if v115 then
                return false
            end

            n7 += p111 * (5 + 7 * I) * (0.4 + p110 / v105)

            while n7 >= 1 do
                n7 -= 1

                local v333 = RandomRange(0, 6.283185307179586)
                local v334 = math.max(self.W, H) * RandomRange(0.42, 0.55)
                local v335 = S * RandomRange(0.2, 0.28)
                local t57 = {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.15,
                    ZIndex = 19,
                    AnchorPoint = v21
                }
                local v336 = Cx + math.cos(v333) * v334
                local v337 = Cy + math.sin(v333) * v334

                t57.Position = UDim2.fromOffset(v336, v337)
                t57.Size = UDim2.fromOffset(v335, v335)
                t57.Image = v331[math.random(1, #v331)]
                t57.Rotation = RandomRange(-25, 25)
                t57.ScaleType = Enum.ScaleType.Fit

                local Frame = self.Frame
                local ImageLabel = Instance.new("ImageLabel")

                for v338, v339 in pairs(t57) do
                    ImageLabel[v338] = v339
                end

                ImageLabel.Parent = Frame

                local v340 = RandomRange(0.5, 0.7)
                local t58 = {
                    ImageTransparency = 0.7
                }
                local v341 = Cx + math.cos(v333) * S * 0.2
                local v342 = Cy + math.sin(v333) * S * 0.2

                t58.Position = UDim2.fromOffset(v341, v342)

                local v343 = v335 * 0.3
                local v344 = v335 * 0.3

                t58.Size = UDim2.fromOffset(v343, v344)
                t58.Rotation = ImageLabel.Rotation + RandomRange(-120, 120)

                local Back = Enum.EasingStyle.Back
                local In = Enum.EasingDirection.In

                TweenService:Create(ImageLabel, TweenInfo.new(v340, Back or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t58):Play()
                self:Temp(ImageLabel, v340)
            end

            return true
        end)
    else
        local n8 = 0

        self:Every(function(p112, p113) -- line: 1062
            -- upvalues: self (copy), I (copy), S (copy), U (copy), H (copy), Cx (copy), Cy (copy), v105 (copy), v115 (ref), n8 (ref), t37 (copy), TweenService (copy), RandomRange (copy)
            if v115 then
                return false
            end

            n8 += p113 * (14 + 46 * I) * (0.35 + p112 / v105)

            while n8 >= 1 do
                n8 -= 1

                local v346 = RandomRange(0, 6.283185307179586)
                local v347 = math.max(self.W, H) * RandomRange(0.45, 0.62)
                local v348 = H * RandomRange(0.07, 0.15)
                local v350 = math.max(2, RandomRange(2, 4.5) * U)
                local v351 = self:Bar(Cx + math.cos(v346) * v347, Cy + math.sin(v346) * v347, v350, v348, v346, self:Tint(t37), false, 18)

                v351.BackgroundTransparency = 0.3

                local v352 = RandomRange(0.26, 0.4)
                local v353 = S * 0.45
                local t59 = {
                    BackgroundTransparency = 0.9
                }
                local v354 = Cx + math.cos(v346) * v353
                local v355 = Cy + math.sin(v346) * v353

                t59.Position = UDim2.fromOffset(v354, v355)

                local v356 = v348 * 0.3

                t59.Size = UDim2.fromOffset(v350, v356)

                local Quad = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In

                TweenService:Create(v351, TweenInfo.new(v352, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t59):Play()
                self:Temp(v351, v352)
            end

            return true
        end)
    end

    task.wait(v105)

    if self.Alive then
        v115 = true
        self:Flash(v4, 0.12, 0.42)
        self:After(0.09, function() -- line: 1096
            -- upvalues: self (copy), Color (copy), v98 (copy), v104 (copy)
            self:Flash(if v104 then v98 else Color, 0.35, 0.55)
        end)

        if Tier.Heartbeat then
            self:After(0.2, function() -- line: 1100
                -- upvalues: self (copy), Tier (copy), Color (copy), v98 (copy)
                self:Flash(if Tier.Galaxy then v98 else Color, 0.45, 0.6)
            end)
        end

        self:Sound("Boom", 1.05 - 0.4 * I, 1)
        self:Sound("Prize", 1, 0.9, 0.05)
        self:Sound("Pop", 1.25, 0.8)

        local v359, v360, v361, v362, new, v363

        if v100 and self.Jaws then
            v359 = self.Jaws[1]
            v360 = self.Jaws[2]
            v361 = {}
            v362 = -H * 0.12
            v361.Position = UDim2.fromOffset(Cx, v362)
            Frame6 = Enum.EasingStyle.Quint
            new = TweenInfo.new
            v363 = Frame6 or Enum.EasingStyle.Quad
            TweenService:Create(v359, new(0.5, v363, Enum.EasingDirection.Out), v361):Play()
            v361 = {}
            v362 = H * 1.12
            v361.Position = UDim2.fromOffset(Cx, v362)
            Frame6 = Enum.EasingStyle.Quint
            TweenService:Create(v360, TweenInfo.new(0.5, Frame6 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v361):Play()
            self:Temp(v359, 0.55)
            self:Temp(v360, 0.55)

            local v364 = (10 + 10 * I) * U

            self:Every(function(p114) -- line: 1116
                -- upvalues: self (copy), v364 (copy), RandomRange (copy)
                if p114 >= 0.45 then
                    self.Frame.Position = UDim2.new()

                    return false
                end

                local v365 = v364 * (1 - p114 / 0.45) ^ 2
                local Frame = self.Frame
                local v366 = RandomRange(-v365, v365)
                local v367 = RandomRange(-v365, v365)

                Frame.Position = UDim2.fromOffset(v366, v367)

                return true
            end)
        end

        local v368, new2, ImageLabel4, v369, v370

        if v102 and self.HatchEgg then
            v359 = self.HatchEgg
            v360 = v359.AbsoluteSize.X
            v361 = v359.Image
            v359:Destroy()
            v142.ImageTransparency = 0

            for _, v371 in ipairs({ true, false }) do
                new2 = {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    ZIndex = 56
                }
                new2.AnchorPoint = Vector2.new(v371 and 1 or 0, 0.5)
                new2.Position = UDim2.fromOffset(Cx, Cy)
                Frame7 = v360 * 0.5
                new2.Size = UDim2.fromOffset(Frame7, v360)
                v363 = self.Frame
                Frame7 = Instance.new("Frame")

                for v372, v373 in pairs(new2) do
                    Frame7[v372] = v373
                end

                Frame7.Parent = v363
                v363 = {
                    BackgroundTransparency = 1,
                    ZIndex = 56
                }
                v203 = if v371 then 0 else -v360 * 0.5
                v363.Position = UDim2.fromOffset(v203, 0)
                v363.Size = UDim2.fromOffset(v360, v360)
                v363.Image = v361
                v363.ScaleType = Enum.ScaleType.Fit
                ImageLabel4 = Instance.new("ImageLabel")

                for v374, v375 in pairs(v363) do
                    ImageLabel4[v374] = v375
                end

                ImageLabel4.Parent = Frame7
                v363 = if v371 then -1 else 1
                v369 = {}
                v368 = Cx + v363 * S * 0.95
                v370 = Cy + H * 0.42
                v369.Position = UDim2.fromOffset(v368, v370)
                v203 = Enum.EasingStyle.Quad
                v368 = Enum.EasingDirection.In
                TweenService:Create(Frame7, TweenInfo.new(0.75, v203 or Enum.EasingStyle.Quad, v368 or Enum.EasingDirection.Out), v369):Play()
                v369 = {
                    ImageTransparency = 1
                }
                v203 = Enum.EasingStyle.Quint
                v368 = Enum.EasingDirection.In
                TweenService:Create(ImageLabel4, TweenInfo.new(0.75, v203 or Enum.EasingStyle.Quad, v368 or Enum.EasingDirection.Out), v369):Play()
                self:Temp(Frame7, 0.8)
            end
        end

        v142.Image = v107
        v142.ImageColor3 = v4
        ImageLabel.ImageTransparency = 0.1
        v359 = {
            ImageTransparency = 0.42
        }
        v360 = Enum.EasingStyle.Sine
        TweenService:Create(ImageLabel, TweenInfo.new(0.9, v360 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v359):Play()

        local v376 = 1.28 + 0.12 * I

        v143 = function(p115) -- line: 1156
            -- upvalues: H (copy), v376 (copy), lerp (copy)
            local v377

            if p115 < 0.1 then
                v377 = lerp(0.62, v376, 1 - (1 - p115 / 0.1) ^ 2)
            else
                local v379 = p115 - 0.1

                v377 = 1 + (v376 - 1) * math.exp(-5 * v379) * math.cos(11 * v379)
            end

            local v385 = math.min(p115 / 0.8, 1)

            return v377 + math.sin(p115 * 2.4) * 0.03 * v385, math.exp(-4 * p115) * -14 * math.cos(9 * p115) + math.sin(p115 * 1.3) * 3 * v385, 0, math.sin(p115 * 1.8) * H * 0.009 * v385
        end

        elapsed = os.clock()
        TextLabel.Text = Label(self.Multiplier)
        TextLabel.TextTransparency = 0
        UIStroke.Transparency = 0
        UIScale2.Scale = 1.75
        v360 = {
            Scale = 1
        }
        v361 = Enum.EasingStyle.Back
        TweenService:Create(UIScale2, TweenInfo.new(0.5, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        v360 = {
            TextTransparency = 0
        }
        Frame6 = Cy - S * 0.7
        v360.Position = UDim2.fromOffset(Cx, Frame6)
        v361 = Enum.EasingStyle.Back
        TweenService:Create(TextLabel2, TweenInfo.new(0.4, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        v360 = {
            Transparency = 0
        }
        TweenService:Create(UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        ImageLabel2.ImageTransparency = 0.15
        v361 = S * 2.2
        Frame6 = S * 2.2
        ImageLabel2.Size = UDim2.fromOffset(v361, Frame6)
        v360 = {}
        Frame6 = S * (3.4 + 0.6 * I)
        v362 = S * (3.4 + 0.6 * I)
        v360.Size = UDim2.fromOffset(Frame6, v362)
        v361 = Enum.EasingStyle.Back
        TweenService:Create(ImageLabel2, TweenInfo.new(0.55, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        v360 = {
            ImageTransparency = 0.45
        }
        v361 = Enum.EasingStyle.Sine
        TweenService:Create(ImageLabel2, TweenInfo.new(1, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        ImageLabel3.ImageTransparency = 0.35
        v360 = {
            ImageTransparency = 0.62
        }
        Frame6 = S * 2.4
        v362 = S * 2.4
        v360.Size = UDim2.fromOffset(Frame6, v362)
        v361 = Enum.EasingStyle.Quint
        TweenService:Create(ImageLabel3, TweenInfo.new(0.6, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v360):Play()
        n2 = 90
        n3 = -120
        v195 = 6 * I

        for _ = 1, math.round(v195) + 4 do
            v362 = RandomRange(0, 6.283185307179586)
            v195 = H * RandomRange(0.26, 0.48)
            new = {
                BackgroundTransparency = 1,
                ImageTransparency = 0.1,
                ZIndex = 40,
                AnchorPoint = v21,
                Position = UDim2.fromOffset(Cx, Cy)
            }
            v363 = S * 0.34
            Frame7 = S * 0.34
            new.Size = UDim2.fromOffset(v363, Frame7)
            new.Image = Tier.Debris or v107
            new.Rotation = RandomRange(-30, 30)
            new2 = self.Frame
            v363 = Instance.new("ImageLabel")

            for v395, v396 in pairs(new) do
                v363[v395] = v396
            end

            v363.Parent = new2
            new = RandomRange(0.55, 0.85)
            new2 = {
                ImageTransparency = 1
            }
            Frame7 = Cx + math.cos(v362) * v195
            v203 = Cy + math.sin(v362) * v195
            new2.Position = UDim2.fromOffset(Frame7, v203)
            Frame7 = S * 0.12
            v203 = S * 0.12
            new2.Size = UDim2.fromOffset(Frame7, v203)
            new2.Rotation = v363.Rotation + (math.random() < 0.5 and -1 or 1) * RandomRange(160, 320)

            local Quint = Enum.EasingStyle.Quint

            TweenService:Create(v363, TweenInfo.new(new, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), new2):Play()
            self:Temp(v363, new)
        end

        v190 = 10 * I

        for _ = 1, 6 + math.round(v190) do
            local v397 = RandomRange(0, 6.283185307179586)
            local v398 = H * RandomRange(0.12, 0.45)

            new2 = RandomRange(0, 0.4)
            self:After(new2, function() -- line: 1207
                -- upvalues: self (copy), U (copy), Cx (copy), Cy (copy), Color (copy), Accent (copy), v397 (copy), v398 (copy), RandomRange (copy), v4 (copy)
                self:Star(Cx + math.cos(v397) * v398, Cy + math.sin(v397) * v398, RandomRange(28, 64) * U + 10, self:Tint({ Accent, v4, Color }), RandomRange(0.5, 0.8))
            end)
        end

        if Tier.Galaxy then
            self:CloverGalaxy(v107)
        end

        local new3, v400

        if v99 then
            v138.ImageTransparency = 0.25
            v139.ImageTransparency = 0.25
            v138.Position = UDim2.fromScale(0.5, 0.5)
            v139.Position = UDim2.fromScale(0.5, 0.5)

            local v401 = {
                ImageTransparency = 1,
                Position = UDim2.new(0.5, -S * 0.55, 0.5, 0)
            }

            v361 = Enum.EasingStyle.Quint
            new3 = TweenInfo.new
            v400 = v361 or Enum.EasingStyle.Quad
            TweenService:Create(v138, new3(0.45, v400, Enum.EasingDirection.Out), v401):Play()
            v401 = {
                ImageTransparency = 1,
                Position = UDim2.new(0.5, S * 0.55, 0.5, 0)
            }
            v361 = Enum.EasingStyle.Quint
            TweenService:Create(v139, TweenInfo.new(0.45, v361 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v401):Play()
            v195 = 2 * I

            for i = 1, math.round(v195) + 3 do
                new3 = (i - 1) * 0.11
                self:After(new3, function() -- line: 1227
                    -- upvalues: self (copy), I (copy), S (copy), U (copy), H (copy), Cx (copy), Cy (copy), Color (copy), v98 (copy), i (copy), lerp (copy)
                    local v404, v405 = self:Ring(Cx, Cy, S * 0.8, if i % 2 == 1 then Color else v98, (8 + 6 * I) * U, 16)
                    local v406 = i * 0.1 + 0.9
                    local v407 = H * (i * 0.35 + 0.9)
                    local v408 = (8 + 6 * I) * U

                    self:Every(function(p116) -- line: 1232
                        -- upvalues: v404 (copy), v405 (copy), v406 (copy), v407 (copy), v408 (copy), S (copy), lerp (copy)
                        local v409 = p116 / v406

                        if v409 >= 1 then
                            v404:Destroy()

                            return false
                        end

                        local v410 = 1 - (1 - v409) ^ 3
                        local v412 = lerp(S * 0.8, v407, v410)

                        v404.Size = UDim2.fromOffset(v412, v412)
                        v405.Thickness = math.max(1, v408 * (1 - v409) * (math.sin(p116 * 22) * 0.45 + 1))
                        v405.Transparency = v409 ^ 1.4

                        return true
                    end)
                end)
            end

            new3 = 16 * I

            for i = 1, 14 + math.round(new3) do
                v362 = RandomRange(0, 6.283185307179586)
                v195 = H * RandomRange(0.55, 1.05)
                new = Tier.DoubleVortex
                new3 = if not new or i % 2 ~= 0 then 0.8 else -0.8

                local v416 = math.cos(v362) * v195 - math.sin(v362) * v195 * new3
                local v417 = math.sin(v362) * v195 + math.cos(v362) * v195 * new3
                local v418 = self:Dot(Cx, Cy, RandomRange(6, 13) * U + 2, t37[math.random(1, #t37)], 22)
                local v419 = Cx
                local v420 = Cy
                local v421 = RandomRange(0.8, 1.2)

                self:Every(function(p117, p118) -- line: 1258
                    -- upvalues: H (copy), v416 (ref), v417 (ref), v418 (copy), v419 (ref), v420 (ref), v421 (copy)
                    if v421 <= p117 then
                        v418:Destroy()

                        return false
                    end

                    local v423 = math.exp(-3.2 * p118)

                    v416 *= v423
                    v417 = v417 * v423 - H * 0.12 * p118
                    v419 += v416 * p118
                    v420 += v417 * p118

                    local v426 = v419
                    local v427 = v420

                    v418.Position = UDim2.fromOffset(v426, v427)
                    v418.BackgroundTransparency = (p117 / v421) ^ 2

                    return true
                end)
            end
        elseif v103 then
            v142.ImageTransparency = 1
            v138.ImageTransparency = 1
            v139.ImageTransparency = 1

            local TwinSeam = self.TwinSeam

            if TwinSeam then
                TwinSeam.BackgroundColor3 = Accent
                TwinSeam.BackgroundTransparency = 0
                v361 = {
                    BackgroundTransparency = 1
                }
                v362 = S * 1.6
                v195 = H * 1.2
                v361.Size = UDim2.fromOffset(v362, v195)

                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(TwinSeam, TweenInfo.new(0.5, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v361):Play()
                self:Temp(TwinSeam, 0.55)
            end

            local t60 = {}

            for _, v428 in ipairs({ -1, 1 }) do
                v400 = {
                    BackgroundTransparency = 1,
                    ZIndex = 50,
                    AnchorPoint = v21,
                    Position = UDim2.fromOffset(Cx, Cy),
                    Size = UDim2.fromOffset(S, S)
                }
                v363 = self.Frame
                Frame7 = Instance.new("Frame")

                for v429, v430 in pairs(v400) do
                    Frame7[v429] = v430
                end

                Frame7.Parent = v363
                v363 = {
                    Scale = UIScale.Scale * 0.8
                }
                ImageLabel4 = Instance.new("UIScale")

                for v431, v432 in pairs(v363) do
                    ImageLabel4[v431] = v432
                end

                ImageLabel4.Parent = Frame7
                v363 = {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    AnchorPoint = v21,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = v107,
                    ScaleType = Enum.ScaleType.Fit
                }
                v369 = Instance.new("ImageLabel")

                for v433, v434 in pairs(v363) do
                    v369[v433] = v434
                end

                v369.Parent = Frame7
                v203 = {
                    Frame = Frame7,
                    Scale = ImageLabel4,
                    Side = v428
                }
                table.insert(t60, v203)

                local v435 = Cx + v428 * S * 0.55

                new = if v428 < 0 then Color else v98

                local new2 = new

                self:After(0.1, function() -- line: 1299
                    -- upvalues: self (copy), I (copy), S (copy), U (copy), H (copy), Cy (copy), v435 (copy), new2 (copy), v428 (copy), t37 (copy), TweenService (copy), RandomRange (copy)
                    local v436, v437 = self:Ring(v435, Cy, S * 0.5, new2, H * 0.011, 16)
                    local v438 = S * 1.5
                    local v439 = S * 1.5
                    local t61 = {
                        Size = UDim2.fromOffset(v438, v439)
                    }
                    local Quint = Enum.EasingStyle.Quint

                    TweenService:Create(v436, TweenInfo.new(0.6, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t61):Play()

                    local t62 = {
                        Transparency = 1,
                        Thickness = 1
                    }
                    local Quint2 = Enum.EasingStyle.Quint

                    TweenService:Create(v437, TweenInfo.new(0.6, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t62):Play()
                    self:Temp(v436, 0.6)

                    for _ = 1, math.round(8 * I) + 6 do
                        local v441 = (if v428 < 0 then 3.141592653589793 else 0) + RandomRange(-0.6, 0.6)
                        local v443 = math.max(2, RandomRange(3, 6) * U)
                        local v444 = H * RandomRange(0.05, 0.1)
                        local v445 = v435 + math.cos(v441) * S * 0.3
                        local v446 = Cy + math.sin(v441) * S * 0.3
                        local v447 = self:Bar(v445, v446, v443, v444, v441, t37[math.random(1, #t37)], true, 18)
                        local v448 = H * RandomRange(0.3, 0.6)
                        local v449 = RandomRange(0.45, 0.7)
                        local t63 = {
                            BackgroundTransparency = 1
                        }
                        local v450 = v445 + math.cos(v441) * v448
                        local v451 = v446 + math.sin(v441) * v448

                        t63.Position = UDim2.fromOffset(v450, v451)

                        local v452 = v443 * 0.6
                        local v453 = v444 * RandomRange(1.6, 2.4)

                        t63.Size = UDim2.fromOffset(v452, v453)

                        local Quint = Enum.EasingStyle.Quint

                        TweenService:Create(v447, TweenInfo.new(v449, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t63):Play()
                        self:Temp(v447, v449)
                    end
                end)
            end

            self.Twins = t60
            self:Every(function(p119) -- line: 1322
                -- upvalues: self (copy), S (copy), H (copy), Cx (copy), Cy (copy), UIScale (copy), t60 (copy)
                if self.Twins ~= t60 then
                    return false
                end

                local v457 = 1 - math.exp(-6 * p119) * math.cos(10 * p119)
                local v459 = math.min(p119 / 0.8, 1)

                for _, v460 in ipairs(t60) do
                    local v462 = math.sin(p119 * 1.8 + (if v460.Side > 0 then 3.141592653589793 else 0)) * H * 0.012 * v459
                    local Frame = v460.Frame
                    local v463 = Cx + v460.Side * S * 0.55 * v457
                    local v464 = Cy + v462

                    Frame.Position = UDim2.fromOffset(v463, v464)
                    v460.Frame.Rotation = v460.Side * (math.exp(-4 * p119) * 12 * math.cos(8 * p119) + math.sin(p119 * 1.3) * 4 * v459)
                    v460.Scale.Scale = UIScale.Scale * 0.8
                end

                return true
            end)
        elseif v101 then
            local n9 = 1

            self:After(0, function() -- line: 1339
                -- upvalues: self (copy), I (copy), S (copy), H (copy), Cx (copy), Cy (copy), v98 (copy), n9 (copy), TweenService (copy), v4 (copy)
                local v472, v473 = self:Ring(Cx, Cy, S * 0.7, if n9 == 1 then v4 else v98, H * (0.012 + 0.005 * I), 16)
                local v474 = H * (n9 * 0.4 + 1.2)
                local v475 = H * (n9 * 0.4 + 1.2)
                local t64 = {
                    Size = UDim2.fromOffset(v474, v475)
                }
                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(v472, TweenInfo.new(0.7, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t64):Play()

                local t65 = {
                    Transparency = 1,
                    Thickness = 1
                }
                local Quint2 = Enum.EasingStyle.Quint

                TweenService:Create(v473, TweenInfo.new(0.7, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t65):Play()
                self:Temp(v472, 0.7)
            end)

            local n10 = 2

            self:After(0.08, function() -- line: 1339
                -- upvalues: self (copy), I (copy), S (copy), H (copy), Cx (copy), Cy (copy), v98 (copy), n10 (copy), TweenService (copy), v4 (copy)
                local v478, v479 = self:Ring(Cx, Cy, S * 0.7, if n10 == 1 then v4 else v98, H * (0.012 + 0.005 * I), 16)
                local v480 = H * (n10 * 0.4 + 1.2)
                local v481 = H * (n10 * 0.4 + 1.2)
                local t66 = {
                    Size = UDim2.fromOffset(v480, v481)
                }
                local Quint = Enum.EasingStyle.Quint

                TweenService:Create(v478, TweenInfo.new(0.7, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t66):Play()

                local t67 = {
                    Transparency = 1,
                    Thickness = 1
                }
                local Quint2 = Enum.EasingStyle.Quint

                TweenService:Create(v479, TweenInfo.new(0.7, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t67):Play()
                self:Temp(v478, 0.7)
            end)

            local v482 = getLootIcons()

            new3 = 14 * I
            v361 = math.round(new3) + 10

            for i = 1, v361 do
                v195 = -1.5707963267948966 + RandomRange(-0.95, 0.95)
                new3 = H * RandomRange(0.9, 1.5)

                local v483 = math.cos(v195) * new3
                local v484 = math.sin(v195) * new3

                new3 = S * RandomRange(0.22, 0.32)
                v363 = {
                    BackgroundTransparency = 1,
                    ZIndex = 42,
                    AnchorPoint = v21,
                    Position = UDim2.fromOffset(Cx, Cy),
                    Size = UDim2.fromOffset(new3, new3),
                    Image = v482[(i - 1) % #v482 + 1],
                    ScaleType = Enum.ScaleType.Fit,
                    Rotation = RandomRange(-20, 20)
                }
                Frame7 = self.Frame

                local ImageLabel = Instance.new("ImageLabel")

                v203, v368, v370 = pairs(v363)

                for v485, v486 in v203, v368, v370 do
                    ImageLabel[v485] = v486
                end

                ImageLabel.Parent = Frame7

                local v487 = RandomRange(-260, 260)
                local v488 = Cx
                local v489 = Cy
                local v490 = RandomRange(1.2, 1.6)

                self:Every(function(p120, p121) -- line: 1359
                    -- upvalues: H (copy), v483 (ref), v484 (ref), ImageLabel (copy), v487 (copy), v488 (ref), v489 (ref), v490 (copy)
                    if v490 <= p120 then
                        ImageLabel:Destroy()

                        return false
                    end

                    v483 *= math.exp(-0.8 * p121)
                    v484 += H * 2.4 * p121
                    v488 += v483 * p121
                    v489 += v484 * p121

                    local v496 = v488
                    local v497 = v489

                    ImageLabel.Position = UDim2.fromOffset(v496, v497)
                    ImageLabel.Rotation += v487 * p121
                    ImageLabel.ImageTransparency = math.max((p120 / v490 - 0.6) / 0.4, 0)

                    return true
                end)
            end
        else
            for i = 1, math.round(2 * I) + 2 do
                new = (i - 1) * 0.07 + RandomRange(0, 0.02)
                self:After(new, function() -- line: 1378
                    -- upvalues: self (copy), Tier (copy), I (copy), S (copy), H (copy), Cx (copy), Cy (copy), Color (copy), Accent (copy), v98 (copy), i (copy), TweenService (copy), RandomRange (copy), v4 (copy)
                    local v500 = H * (0.014 + 0.006 * I) * (1 - i * 0.15)
                    local v503, v504 = self:Ring(Cx, Cy, S * 0.7, if i == 1 then v4 else self:Tint(if Tier.Galaxy then { Color, v98 } else { Color, Accent }), v500, 16)
                    local v505 = RandomRange(0.55, 0.8)
                    local v506 = H * (i * 0.45 + 1.1 + RandomRange(0, 0.3))
                    local t69 = {
                        Size = UDim2.fromOffset(v506, v506)
                    }
                    local Quint = Enum.EasingStyle.Quint

                    TweenService:Create(v503, TweenInfo.new(v505, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t69):Play()

                    local t70 = {
                        Transparency = 1,
                        Thickness = 1
                    }
                    local Quint2 = Enum.EasingStyle.Quint

                    TweenService:Create(v504, TweenInfo.new(v505, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t70):Play()
                    self:Temp(v503, v505)
                end)
            end

            if I >= 0.8 then
                self:After(0.35, function() -- line: 1390
                    -- upvalues: self (copy), S (copy), H (copy), Cx (copy), Cy (copy), Accent (copy), TweenService (copy)
                    local v507, v508 = self:Ring(Cx, Cy, S * 0.9, Accent, H * 0.01, 16)
                    local v509 = H * 2.2
                    local v510 = H * 2.2
                    local t71 = {
                        Size = UDim2.fromOffset(v509, v510)
                    }
                    local Quint = Enum.EasingStyle.Quint

                    TweenService:Create(v507, TweenInfo.new(0.9, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t71):Play()

                    local t72 = {
                        Transparency = 1,
                        Thickness = 1
                    }
                    local Quint2 = Enum.EasingStyle.Quint

                    TweenService:Create(v508, TweenInfo.new(0.9, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t72):Play()
                    self:Temp(v507, 0.9)
                end)
            end

            new3 = 18 * I
            v361 = math.round(new3) + 10

            for _ = 1, v361 do
                v195 = RandomRange(0, 6.283185307179586)
                new = RandomRange(3, 6) * U

                local v511 = math.max(2, new)

                new3 = H * RandomRange(0.05, 0.1)
                new = self:Bar(Cx + math.cos(v195) * S * 0.3, Cy + math.sin(v195) * S * 0.3, v511, new3, v195, self:Tint(t37), true, 18)
                v400 = H * RandomRange(0.45, 0.85)
                v363 = RandomRange(0.45, 0.75)
                Frame7 = {
                    BackgroundTransparency = 1
                }
                v368 = Cx + math.cos(v195) * v400
                v370 = Cy + math.sin(v195) * v400
                Frame7.Position = UDim2.fromOffset(v368, v370)
                v368 = v511 * 0.6
                v370 = new3 * RandomRange(1.6, 2.6)
                Frame7.Size = UDim2.fromOffset(v368, v370)
                v203 = Enum.EasingStyle.Quint
                TweenService:Create(new, TweenInfo.new(v363, v203 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame7):Play()
                self:Temp(new, v363)
            end

            new = 14 * I
            v361 = 8 + math.round(new)

            for _ = 1, v361 do
                v195 = RandomRange(0, 6.283185307179586)
                new3 = H * RandomRange(0.5, 1.1)
                v363 = math.cos(v195)

                local v512 = v363 * new3

                v363 = math.sin(v195) * new3
                Frame7 = H * 0.35

                local v513 = v363 - Frame7
                local v514 = self:Dot(Cx, Cy, RandomRange(5, 11) * U + 2, self:Tint(t37), 22)
                local v515 = Cx
                local v516 = Cy
                local v517 = RandomRange(0.9, 1.3)

                self:Every(function(p122, p123) -- line: 1422
                    -- upvalues: H (copy), v512 (ref), v513 (ref), v514 (copy), v515 (ref), v516 (ref), v517 (copy)
                    if v517 <= p122 then
                        v514:Destroy()

                        return false
                    end

                    local v519 = math.exp(-1.6 * p123)

                    v512 *= v519
                    v513 = v513 * v519 + H * 1.6 * p123
                    v515 += v512 * p123
                    v516 += v513 * p123

                    local v522 = v515
                    local v523 = v516

                    v514.Position = UDim2.fromOffset(v522, v523)
                    v514.BackgroundTransparency = (p122 / v517) ^ 2

                    return true
                end)
            end
        end

        local v524 = true

        if v103 then
            v361 = 0
        else
            v362 = 3 * I
            v361 = math.round(v362) + 3
        end

        for i = 1, v361 do
            local v525 = i / v361 * 6.283185307179586
            local v526 = S * RandomRange(0.6, 0.74)

            v400 = if i % 2 == 0 then -1 else 1

            local v527 = v400 * RandomRange(1.4, 2.2)
            local t73 = {}

            for j = 1, 4 do
                v368 = self:Dot(Cx, Cy, (9 - j * 1.6) * U + 2, if i % 2 == 0 then Accent else Color, 45)
                v368.BackgroundTransparency = 1
                t73[j] = v368
            end

            self:Every(function(p124) -- line: 1454
                -- upvalues: Cx (copy), Cy (copy), v524 (ref), v525 (copy), v526 (copy), v527 (copy), t73 (copy)
                local v529 = if v524 then math.min(p124 / 0.4, 1) else 0

                for v531, v532 in ipairs(t73) do
                    if v524 then
                        local v533 = v525 + (p124 - v531 * 0.05) * v527
                        local v534 = Cx + math.cos(v533) * v526
                        local v535 = Cy + math.sin(v533) * v526 * 0.92

                        v532.Position = UDim2.fromOffset(v534, v535)
                        v532.BackgroundTransparency = 1 - v529 * (1 - (v531 - 1) * 0.22)
                        continue
                    end

                    v532.BackgroundTransparency = math.min(v532.BackgroundTransparency + 0.08, 1)
                end

                return v524 or t73[1].BackgroundTransparency < 1
            end)
        end

        local n11 = 0

        self:Every(function(p125, p126) -- line: 1471
            -- upvalues: self (copy), Tier (copy), I (copy), S (copy), U (copy), Cx (copy), Cy (copy), Accent (copy), UIGradient (copy), v524 (ref), n11 (ref), RandomRange (copy), v4 (copy)
            local v537 = p125 % 1.5 / 1

            UIGradient.Offset = Vector2.new(if v537 <= 1 then -1 + 2 * v537 else 1, 0)

            if Tier.Rainbow then
                UIGradient.Rotation = p125 * 60 % 360
            end

            if v524 then
                n11 += p126 * (3 + 4 * I)

                while n11 >= 1 do
                    n11 -= 1

                    local v540 = RandomRange(0, 6.283185307179586)
                    local v541 = S * RandomRange(0.55, 1.1)

                    self:Star(Cx + math.cos(v540) * v541, Cy + math.sin(v540) * v541, RandomRange(22, 44) * U + 8, self:Tint({ Accent, v4 }), RandomRange(0.45, 0.7))
                end
            end

            return v524
        end)

        if Tier.Embers or v99 or v100 or v101 or v102 then
            local v546 = v99 or v100
            local v547 = v101 or v102
            local n12 = 0

            self:Every(function(_, p128) -- line: 1494
                -- upvalues: self (copy), Tier (copy), I (copy), S (copy), U (copy), H (copy), Cx (copy), Color (copy), Accent (copy), v98 (copy), v524 (ref), v546 (copy), v547 (copy), n12 (ref), RandomRange (copy)
                if not v524 then
                    return false
                end

                n12 += p128 * (if v546 then 10 + 10 * I elseif v547 then 14 + 10 * I else 26)

                while n12 >= 1 do
                    n12 -= 1

                    local v549 = if v546 then Cx + RandomRange(-1, 1) * S * 1.4 else RandomRange(0, self.W)
                    local v550 = if v547 then -10 else H + 10
                    local v551 = H * RandomRange(0.22, 0.45) * (if v547 then -1 else 1)
                    local v552 = RandomRange(1.6, 2.6)
                    local v553 = (if v546 then RandomRange(10, 22) else RandomRange(3, 7)) * U + 2
                    local v554

                    if v546 then
                        local t74 = {
                            Color,
                            v98
                        }

                        v554 = self:Ring(v549, v550, v553, t74[math.random(1, #t74)], math.max(1, 2 * U), 8)
                    else
                        v554 = self:Dot(v549, v550, v553, (if v547 or Tier.Galaxy and math.random() < 0.5 then v98 else Color):Lerp(Accent, math.random() * (Tier.Galaxy and 0.35 or 1)), 8)
                    end

                    local v560 = RandomRange(10, 30) * U
                    local v561 = RandomRange(2, 4)

                    self:Every(function(p129) -- line: 1514
                        -- upvalues: v551 (copy), v552 (copy), v554 (ref), v560 (copy), v561 (copy), v549 (copy), v550 (copy), v546 (copy)
                        if not (v552 <= p129) and v554.Parent then
                            local v562 = v550 - v551 * p129
                            local v563 = v554
                            local v565 = v549 + math.sin(p129 * v561) * v560

                            v563.Position = UDim2.fromOffset(v565, v562)

                            local v566 = p129 / v552

                            if v546 then
                                local UIStroke = v554:FindFirstChildOfClass("UIStroke")

                                if UIStroke then
                                    UIStroke.Transparency = 0.25 + 0.75 * v566 ^ 2
                                end
                            else
                                v554.BackgroundTransparency = 0.1 + 0.9 * v566
                            end

                            return true
                        end

                        if v554.Parent then
                            v554:Destroy()
                        end

                        return false
                    end)
                end

                return true
            end)
        end

        task.wait(v106)

        if not self.Alive then
            return
        end

        v524 = false
        v362 = {
            TextTransparency = 1
        }
        new3 = Cy - S * 0.85
        v362.Position = UDim2.fromOffset(Cx, new3)
        TweenService:Create(TextLabel2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            Transparency = 1
        }
        TweenService:Create(UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            TextTransparency = 1
        }
        new3 = Cy + S * 0.45
        v362.Position = UDim2.fromOffset(Cx, new3)
        TweenService:Create(TextLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            Transparency = 1
        }
        TweenService:Create(UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            ImageTransparency = 1
        }
        new3 = S * 1.6
        new = S * 1.6
        v362.Size = UDim2.fromOffset(new3, new)
        TweenService:Create(ImageLabel2, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            ImageTransparency = 1
        }
        TweenService:Create(ImageLabel3, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            BackgroundTransparency = 1
        }
        TweenService:Create(Frame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()
        v362 = {
            ImageTransparency = 1
        }
        TweenService:Create(ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v362):Play()

        for _, v568 in ipairs(t39) do
            v363 = {
                Size = UDim2.new(1, 0, 0, 0)
            }
            Frame7 = Enum.EasingStyle.Quint
            TweenService:Create(v568, TweenInfo.new(0.5, Frame7 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v363):Play()
        end

        local v569, v570, new4, v571

        if self.Twins then
            Frame = self.Twins
            self.Twins = nil

            for _, v572 in ipairs(Frame) do
                v363 = v572.Frame
                Frame7 = {
                    Rotation = 0,
                    Position = UDim2.fromOffset(Cx, Cy)
                }
                v203 = Enum.EasingStyle.Back
                v368 = Enum.EasingDirection.In
                TweenService:Create(v363, TweenInfo.new(0.32, v203 or Enum.EasingStyle.Quad, v368 or Enum.EasingDirection.Out), Frame7):Play()
                self:Temp(v572.Frame, 0.34)
            end

            task.wait(0.32)

            if not self.Alive then
                return
            end

            v142.ImageTransparency = 0
            self:Sound("Pop", 1.35, 0.6)
            v569, v570 = self:Ring(Cx, Cy, S * 0.5, Accent, H * 0.01, 16)

            local v573 = S * 1.3

            v363 = S * 1.3

            local t75 = {
                Size = UDim2.fromOffset(v573, v363)
            }

            new = Enum.EasingStyle.Quint
            new4 = TweenInfo.new
            v571 = new or Enum.EasingStyle.Quad
            TweenService:Create(v569, new4(0.4, v571, Enum.EasingDirection.Out), t75):Play()
            t75 = {
                Transparency = 1,
                Thickness = 1
            }
            new = Enum.EasingStyle.Quint
            TweenService:Create(v570, TweenInfo.new(0.4, new or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t75):Play()
            self:Temp(v569, 0.4)
        end

        v569 = self:HudButton()
        v570 = UIScale.Scale

        local Offset = Frame4.Position.X.Offset
        local Offset2 = Frame4.Position.Y.Offset
        local Rotation = Frame4.Rotation

        v143 = nil

        if not v569 then
            v363 = {
                Scale = 0
            }
            Frame7 = Enum.EasingStyle.Back
            new4 = Enum.EasingDirection.In
            TweenService:Create(UIScale, TweenInfo.new(0.4, Frame7 or Enum.EasingStyle.Quad, new4 or Enum.EasingDirection.Out), v363):Play()
            v363 = {
                Rotation = Rotation + 180
            }
            Frame7 = Enum.EasingStyle.Quad
            new4 = Enum.EasingDirection.In
            TweenService:Create(Frame4, TweenInfo.new(0.4, Frame7 or Enum.EasingStyle.Quad, new4 or Enum.EasingDirection.Out), v363):Play()
            task.wait(0.9)
        else
            v363 = {
                Scale = v570 * 1.12
            }
            Frame7 = Enum.EasingStyle.Sine
            TweenService:Create(UIScale, TweenInfo.new(0.14, Frame7 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v363):Play()
            task.wait(0.14)
            v363 = self.Frame.AbsolutePosition
            Frame7 = v569.AbsolutePosition + v569.AbsoluteSize / 2 - v363

            local X, Y = Frame7.X, Frame7.Y

            v571 = math.max(v569.AbsoluteSize.X, v569.AbsoluteSize.Y)

            local v574 = v571 / S
            local v575 = v570 * 1.12
            local v576 = lerp(Offset, X, 0.3)
            local v577 = math.min(Offset2, Y) - H * 0.22

            v570 = if Offset <= X then 1 else -1

            local n13 = 0
            local v578 = false
            local v579 = v570

            self:Every(function(p130, p131) -- line: 1607
                -- upvalues: self (copy), S (copy), Color (copy), v107 (copy), Frame4 (copy), UIScale (copy), Offset (copy), Offset2 (copy), Rotation (copy), X (copy), Y (copy), v574 (copy), v575 (copy), v576 (copy), v577 (copy), n13 (ref), v578 (ref), v579 (copy), TweenService (copy), lerp (copy), v4 (copy), v21 (copy)
                local v581 = math.min(p130 / 0.7, 1)
                local v582 = if v581 < 0.5 then v581 ^ 3 * 4 else 1 - (v581 * -2 + 2) ^ 3 / 2
                local v583 = 1 - v582
                local v584 = v583 * v583 * Offset + v583 * 2 * v582 * v576 + v582 * v582 * X
                local v585 = v583 * v583 * Offset2 + v583 * 2 * v582 * v577 + v582 * v582 * Y

                Frame4.Position = UDim2.fromOffset(v584, v585)
                UIScale.Scale = lerp(v575, v574, v582)
                Frame4.Rotation = Rotation + v579 * 360 * v582
                n13 += p131

                if n13 >= 0.022 and v581 < 0.97 then
                    n13 = 0

                    local v586 = S * UIScale.Scale
                    local t76 = {
                        BackgroundTransparency = 1,
                        ImageTransparency = 0.55,
                        ZIndex = 49,
                        AnchorPoint = v21,
                        Position = UDim2.fromOffset(v584, v585),
                        Size = UDim2.fromOffset(v586, v586),
                        Image = v107,
                        ImageColor3 = Color:Lerp(v4, 0.4),
                        Rotation = Frame4.Rotation
                    }
                    local Frame = self.Frame
                    local ImageLabel = Instance.new("ImageLabel")

                    for v587, v588 in pairs(t76) do
                        ImageLabel[v587] = v588
                    end

                    ImageLabel.Parent = Frame

                    local t77 = {
                        ImageTransparency = 1
                    }
                    local v589 = v586 * 0.7
                    local v590 = v586 * 0.7

                    t77.Size = UDim2.fromOffset(v589, v590)
                    TweenService:Create(ImageLabel, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t77):Play()
                    self:Temp(ImageLabel, 0.3)
                end

                if v581 >= 1 then
                    v578 = true

                    return false
                end

                return true
            end)

            local v591 = os.clock() + 0.7 + 0.5

            while not v578 and self.Alive and os.clock() < v591 do
                task.wait()
            end

            if not self.Alive then
                return
            end

            Frame4.Visible = false
            self:Sound("Land", 1, 0.8)

            local v593, v594 = self:Ring(X, Y, v571, Color, math.max(2, 5 * U), 70)
            local v595 = v571 * 2.8
            local v596 = v571 * 2.8
            local t78 = {
                Size = UDim2.fromOffset(v595, v596)
            }
            local Quint = Enum.EasingStyle.Quint

            TweenService:Create(v593, TweenInfo.new(0.45, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t78):Play()
            t78 = {
                Transparency = 1,
                Thickness = 1
            }
            Quint = Enum.EasingStyle.Quint
            TweenService:Create(v594, TweenInfo.new(0.45, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t78):Play()

            for _ = 1, 5 do
                local new = RandomRange(0, 6.283185307179586)
                local v597 = v571 * RandomRange(0.6, 1.3)

                self:Star(X + math.cos(new) * v597, Y + math.sin(new) * v597, RandomRange(16, 30) * U + 6, self:Tint({ Accent, v4, Color }), RandomRange(0.4, 0.6), 72)
            end

            self:PopChip(v569)
            task.wait(0.7)
        end
    end
end

function t11:PlayCurrent() -- line: 1666
    -- upvalues: TweenService (copy), RandomRange (copy), lerp (copy), v3 (copy), v4 (copy), v5 (copy), getLootIcons (copy), v21 (copy)
    local Kind, Tier = self.Kind, self.Tier
    local I = Tier.I
    local S, U, H, W = self.S, self.U, self.H, self.W
    local Cx, Cy, Color = self.Cx, self.Cy, self.Color
    local Accent, Deep = Tier.Accent, Tier.Deep
    local v598 = 1 + 1.5 * I
    local v599 = 1.7 + 0.9 * I
    local v600 = getLootIcons()
    local t79 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        BackgroundColor3 = v5,
        Size = UDim2.fromScale(1, 1)
    }
    local v601 = self.Frame
    local Frame = Instance.new("Frame")

    for v602, v603 in pairs(t79) do
        Frame[v602] = v603
    end

    Frame.Parent = v601
    v601 = {
        BackgroundTransparency = 1,
        Image = "rbxassetid://15958884095",
        ImageTransparency = 1,
        ZIndex = 2,
        ImageColor3 = Color,
        Size = UDim2.fromScale(1, 1)
    }

    local Frame2 = self.Frame
    local ImageLabel = Instance.new("ImageLabel")

    for v604, v605 in pairs(v601) do
        ImageLabel[v604] = v605
    end

    ImageLabel.Parent = Frame2
    v601 = {
        BackgroundTransparency = 0.74 - 0.12 * I
    }
    Frame2 = Enum.EasingStyle.Sine
    TweenService:Create(Frame, TweenInfo.new(v598, Frame2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v601):Play()
    v601 = {
        ImageTransparency = 0.5
    }
    Frame2 = Enum.EasingStyle.Sine
    TweenService:Create(ImageLabel, TweenInfo.new(v598, Frame2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v601):Play()

    local Label = Kind.Label
    local t80 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        ZIndex = 60,
        AnchorPoint = v21
    }
    local v606 = Cy + S * 0.14

    t80.Position = UDim2.fromOffset(Cx, v606)
    v606 = S * 1.9

    local v607 = S * 0.36

    t80.Size = UDim2.fromOffset(v606, v607)
    t80.FontFace = v3
    t80.Text = Label(self.Previous)
    t80.TextColor3 = v4

    local Frame3 = self.Frame
    local TextLabel = Instance.new("TextLabel")

    for v608, v609 in pairs(t80) do
        TextLabel[v608] = v609
    end

    TextLabel.Parent = Frame3
    Frame3 = {
        Thickness = 0.05,
        Transparency = 1,
        Color = Deep,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }

    local UIStroke = Instance.new("UIStroke")

    for v610, v611 in pairs(Frame3) do
        UIStroke[v610] = v611
    end

    UIStroke.Parent = TextLabel
    v606 = {
        Scale = 0.8
    }

    local UIScale = Instance.new("UIScale")

    for v612, v613 in pairs(v606) do
        UIScale[v612] = v613
    end

    UIScale.Parent = TextLabel
    v607 = {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color),
            ColorSequenceKeypoint.new(0.42, Color),
            ColorSequenceKeypoint.new(0.5, v4),
            ColorSequenceKeypoint.new(0.58, Color),
            ColorSequenceKeypoint.new(1, Color)
        }),
        Offset = Vector2.new(-1, 0)
    }

    local UIGradient = Instance.new("UIGradient")

    for v614, v615 in pairs(v607) do
        UIGradient[v614] = v615
    end

    UIGradient.Parent = TextLabel

    local t81 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 1,
        ZIndex = 60,
        AnchorPoint = v21
    }
    local TextLabel2 = Cy - S * 0.5

    t81.Position = UDim2.fromOffset(Cx, TextLabel2)
    TextLabel2 = S * 2.6

    local v616 = S * 0.24

    t81.Size = UDim2.fromOffset(TextLabel2, v616)
    t81.FontFace = v3
    t81.Text = Kind.Title
    t81.TextColor3 = v4

    local UIStroke2 = self.Frame

    TextLabel2 = Instance.new("TextLabel")

    for v617, v618 in pairs(t81) do
        TextLabel2[v617] = v618
    end

    TextLabel2.Parent = UIStroke2
    t81 = {
        Thickness = 0.06,
        Transparency = 1,
        Color = Deep,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Miter
    }
    UIStroke2 = Instance.new("UIStroke")

    for v619, v620 in pairs(t81) do
        UIStroke2[v619] = v620
    end

    UIStroke2.Parent = TextLabel2
    t81 = {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v4),
            ColorSequenceKeypoint.new(1, Accent)
        })
    }

    local UIGradient2 = Instance.new("UIGradient")

    for v621, v622 in pairs(t81) do
        UIGradient2[v621] = v622
    end

    UIGradient2.Parent = TextLabel2

    local t82 = {}
    local n14 = 0.5
    local elapsed
    local v623 = false
    local v624 = true

    local function spawnFind() -- line: 1727
        -- upvalues: self (copy), S (copy), H (copy), W (copy), Cy (copy), v600 (copy), t82 (copy), RandomRange (copy), v21 (copy)
        local v625 = math.random()
        local v626 = S * (0.13 + 0.17 * v625)
        local t83 = {
            BackgroundTransparency = 1,
            AnchorPoint = v21
        }
        local v627 = -v626

        t83.Position = UDim2.fromOffset(v627, Cy)
        t83.Size = UDim2.fromOffset(v626, v626)
        t83.Image = v600[math.random(1, #v600)]
        t83.ImageTransparency = 0.55 - 0.45 * v625
        t83.Rotation = RandomRange(-20, 20)
        t83.ScaleType = Enum.ScaleType.Fit
        t83.ZIndex = math.round(v625 * 4) + 18

        local Frame = self.Frame
        local ImageLabel = Instance.new("ImageLabel")

        for v629, v630 in pairs(t83) do
            ImageLabel[v629] = v630
        end

        ImageLabel.Parent = Frame
        table.insert(t82, {
            Mode = "Flow",
            Image = ImageLabel,
            X = -v626,
            Y = Cy + RandomRange(-1, 1) * H * 0.3,
            Size = v626,
            Speed = W * (0.22 + 0.38 * v625),
            Phase = RandomRange(0, 6.283185307179586),
            Spin = RandomRange(-40, 40)
        })
    end

    self:Every(function(_, p134) -- line: 1741
        -- upvalues: H (copy), W (copy), t82 (copy), n14 (ref), elapsed (ref)
        local v631 = if elapsed then math.exp(-(os.clock() - elapsed) * 3) * 2.5 + 1 else 1
        local n15 = 1

        while n15 <= #t82 do
            local v633 = t82[n15]
            local v634 = v633.Mode == "Flow"
            local v635

            if v634 then
                v633.X += v633.Speed * n14 * v631 * p134

                local Image, X = v633.Image, v633.X
                local v637 = v633.Y + math.sin(v633.X / W * 6.283185307179586 * 1.3 + v633.Phase) * H * 0.018

                Image.Position = UDim2.fromOffset(X, v637)
                v633.Image.Rotation += v633.Spin * p134
                v635 = v633.X > W + v633.Size
            end

            if not v634 or not v635 then
                n15 += 1
            else
                v633.Image:Destroy()
                t82[n15] = t82[#t82]
                t82[#t82] = nil
            end
        end

        return true
    end)

    local n16 = 0
    local n17 = 0

    self:Every(function(p135, p136) -- line: 1764
        -- upvalues: self (copy), I (copy), U (copy), H (copy), W (copy), Cy (copy), Color (copy), Accent (copy), v598 (copy), n14 (ref), v623 (ref), v624 (ref), spawnFind (copy), n16 (ref), n17 (ref), TweenService (copy), RandomRange (copy), lerp (copy), v4 (copy)
        if not v624 then
            return false
        end

        local v638 = if v623 then 1 else math.min(p135 / v598, 1)

        if not v623 then
            n14 = lerp(0.5, 1.4, v638 * v638)
        end

        n16 += p136 * (3 + 5 * I) * (v638 + 0.5)

        while n16 >= 1 do
            n16 -= 1
            spawnFind()
        end

        n17 += p136 * (10 + 14 * I) * (v638 + 0.5)

        while n17 >= 1 do
            n17 -= 1

            local v643 = H * RandomRange(0.06, 0.16)
            local v645 = math.max(2, RandomRange(2, 4) * U)
            local v646 = Cy + RandomRange(-1, 1) * H * 0.33999999999999997
            local v647 = self:Bar(-v643, v646, v645, v643, 0, self:Tint({ Color, Accent, v4 }), true, 17)

            v647.BackgroundTransparency = 0.35

            local v648 = RandomRange(0.5, 0.8) / (v638 * 0.8 + 0.6)
            local t85 = {
                BackgroundTransparency = 0.8
            }
            local v649 = W + v643

            t85.Position = UDim2.fromOffset(v649, v646)

            local Linear = Enum.EasingStyle.Linear

            TweenService:Create(v647, TweenInfo.new(v648, Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t85):Play()
            self:Temp(v647, v648)
        end

        return true
    end)
    self:Sound("Pop", 0.9, 1)
    self:After(0.15, function() -- line: 1794
        -- upvalues: TextLabel (copy), UIStroke (copy), TweenService (copy)
        local t86 = {
            TextTransparency = 0.1
        }

        TweenService:Create(TextLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t86):Play()

        local t87 = {
            Transparency = 0
        }

        TweenService:Create(UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t87):Play()
    end)

    local v650 = self:CountValues()

    for v651, v652 in ipairs(v650) do
        self:After(v598 * 0.86 * (v651 / (#v650 + 1)) ^ 0.65, function() -- line: 1800
            -- upvalues: self (copy), Label (copy), TextLabel (copy), UIScale (copy), v650 (copy), v651 (copy), v652 (copy), TweenService (copy)
            TextLabel.Text = Label(v652)
            UIScale.Scale = 1.12

            local t88 = {
                Scale = 0.85
            }

            TweenService:Create(UIScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t88):Play()
            self:Sound("Tick", 0.75 + 0.8 * (v651 / #v650), 0.9)
        end)
    end

    task.wait(v598)

    if self.Alive then
        v623 = true
        n14 = 1
        elapsed = os.clock()
        self:Flash(v4, 0.12, 0.42)
        self:After(0.09, function() -- line: 1818
            -- upvalues: self (copy), Color (copy)
            self:Flash(Color, 0.35, 0.55)
        end)
        self:Sound("Boom", 1.05 - 0.4 * I, 1)
        self:Sound("Prize", 1, 0.9, 0.05)
        self:Sound("Pop", 1.25, 0.8)

        local t89 = {
            BorderSizePixel = 0,
            ZIndex = 30,
            AnchorPoint = v21
        }
        local Frame2 = -W * 0.2

        t89.Position = UDim2.fromOffset(Frame2, Cy)
        Frame2 = W * 0.35

        local v654 = H * 1.4

        t89.Size = UDim2.fromOffset(Frame2, v654)
        t89.BackgroundColor3 = v4

        local v655 = self.Frame

        Frame2 = Instance.new("Frame")

        for v656, v657 in pairs(t89) do
            Frame2[v656] = v657
        end

        Frame2.Parent = v655
        t89 = {
            Color = ColorSequence.new(Color, Accent:Lerp(v4, 0.5)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.7, 0.75),
                NumberSequenceKeypoint.new(0.94, 0.45),
                NumberSequenceKeypoint.new(1, 1)
            })
        }
        v655 = Instance.new("UIGradient")

        for v658, v659 in pairs(t89) do
            v655[v658] = v659
        end

        v655.Parent = Frame2
        t89 = {}

        local In = W * 1.2

        t89.Position = UDim2.fromOffset(In, Cy)
        v655 = Enum.EasingStyle.Quad
        In = Enum.EasingDirection.In
        TweenService:Create(Frame2, TweenInfo.new(0.65, v655 or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), t89):Play()
        self:Temp(Frame2, 0.7)
        ImageLabel.ImageTransparency = 0.1
        t89 = {
            ImageTransparency = 0.42
        }
        v655 = Enum.EasingStyle.Sine
        TweenService:Create(ImageLabel, TweenInfo.new(0.9, v655 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t89):Play()
        TextLabel.Text = Label(self.Multiplier)
        TextLabel.TextTransparency = 0
        UIStroke.Transparency = 0
        UIScale.Scale = 1.75
        t89 = {
            Scale = 1
        }
        v655 = Enum.EasingStyle.Back
        TweenService:Create(UIScale, TweenInfo.new(0.5, v655 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t89):Play()
        t89 = {
            TextTransparency = 0
        }
        Frame2 = Cy - S * 0.3
        t89.Position = UDim2.fromOffset(Cx, Frame2)
        v655 = Enum.EasingStyle.Back
        TweenService:Create(TextLabel2, TweenInfo.new(0.4, v655 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t89):Play()
        t89 = {
            Transparency = 0
        }
        TweenService:Create(UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t89):Play()

        local v660 = true
        local n18 = 0

        self:Every(function(p137, p138) -- line: 1854
            -- upvalues: self (copy), I (copy), Accent (copy), UIGradient (copy), t82 (copy), v660 (ref), n18 (ref), RandomRange (copy), v4 (copy)
            local v661 = p137 % 1.5 / 1

            UIGradient.Offset = Vector2.new(if v661 <= 1 then -1 + 2 * v661 else 1, 0)

            if not v660 then
                return false
            end

            n18 += p138 * (3 + 4 * I)

            while n18 >= 1 and #t82 > 0 do
                n18 -= 1

                local v664 = t82[math.random(1, #t82)]

                self:Star(v664.X, v664.Y, v664.Size * 0.7, self:Tint({ Accent, v4 }), RandomRange(0.4, 0.6), 32)
            end

            return true
        end)
        task.wait(v599)

        if not self.Alive then
            return
        end

        v660 = false
        v624 = false
        Frame2 = {
            TextTransparency = 1
        }

        local v665 = Cy - S * 0.45

        Frame2.Position = UDim2.fromOffset(Cx, v665)
        TweenService:Create(TextLabel2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
        Frame2 = {
            Transparency = 1
        }
        TweenService:Create(UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
        Frame2 = {
            TextTransparency = 1
        }
        v665 = Cy + S * 0.3
        Frame2.Position = UDim2.fromOffset(Cx, v665)
        TweenService:Create(TextLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
        Frame2 = {
            Transparency = 1
        }
        TweenService:Create(UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
        Frame2 = {
            BackgroundTransparency = 1
        }
        TweenService:Create(Frame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()
        Frame2 = {
            ImageTransparency = 1
        }
        TweenService:Create(ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Frame2):Play()

        local v666 = self:BagButton()
        local t90 = {}

        if v666 then
            for _, v667 in ipairs(t82) do
                if v667.X > 0 and v667.X < W then
                    table.insert(t90, v667)
                end
            end

            table.sort(t90, function(p139, p140) -- line: 1892
                return p139.Size > p140.Size
            end)

            for i = #t90, 11, -1 do
                table.remove(t90, i)
            end
        end

        local v668, v669

        for _, v670 in ipairs(t82) do
            if not table.find(t90, v670) then
                v670.Mode = "Gone"
                v669 = v670.Image
                v668 = {
                    ImageTransparency = 1
                }
                TweenService:Create(v669, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v668):Play()
            end
        end

        if not v666 or #t90 == 0 then
            task.wait(0.6)
        else
            v654 = self.Frame.AbsolutePosition
            v665 = v666.AbsolutePosition + v666.AbsoluteSize / 2 - v654

            local X, Y = v665.X, v665.Y

            v669 = v666.AbsoluteSize.X
            v668 = v666.AbsoluteSize.Y

            local v671 = math.max(v669, v668)

            table.sort(t90, function(p141, p142) -- line: 1914
                -- upvalues: X (copy)
                return math.abs(p141.X - X) < math.abs(p142.X - X)
            end)

            local n19 = 0

            for v675, v676 in ipairs(t90) do
                v676.Mode = "Home"

                local Image = v676.Image
                local Offset = Image.Position.X.Offset
                local Offset2 = Image.Position.Y.Offset
                local v677 = Offset + W * 0.1
                local Size = v676.Size
                local Rotation, ImageTransparency = Image.Rotation, Image.ImageTransparency
                local v678 = 0.5 + (v675 - 1) * 0.06

                self:Every(function(p143) -- line: 1926
                    -- upvalues: self (copy), U (copy), Color (copy), Accent (copy), v666 (copy), t90 (copy), X (copy), Y (copy), v671 (copy), n19 (ref), Image (copy), Offset (copy), Offset2 (copy), v677 (copy), Size (copy), Rotation (copy), ImageTransparency (copy), v678 (copy), TweenService (copy), RandomRange (copy), lerp (copy), v4 (copy)
                    local v680 = math.min(p143 / v678, 1)
                    local v681 = v680 * v680 * (3 - v680 * 2)
                    local v682 = 1 - v681
                    local v683 = v682 * v682 * Offset + v682 * 2 * v681 * v677 + v681 * v681 * X
                    local v684 = v682 * v682 * Offset2 + v682 * 2 * v681 * Offset2 + v681 * v681 * Y

                    Image.Position = UDim2.fromOffset(v683, v684)

                    local v686 = lerp(Size, v671 * 0.6, v681)

                    Image.Size = UDim2.fromOffset(v686, v686)
                    Image.Rotation = Rotation + v681 * 220
                    Image.ImageTransparency = lerp(ImageTransparency, 0, (math.min(v680 * 3, 1)))

                    if v680 < 1 then
                        return true
                    end

                    Image:Destroy()
                    n19 += 1

                    if n19 == 1 then
                        self:Sound("Land", 1, 0.8)
                    end

                    if n19 == #t90 then
                        local v691, v692 = self:Ring(X, Y, v671, Color, math.max(2, 5 * U), 70)
                        local v693 = v671 * 2.8
                        local v694 = v671 * 2.8
                        local t91 = {
                            Size = UDim2.fromOffset(v693, v694)
                        }
                        local Quint = Enum.EasingStyle.Quint

                        TweenService:Create(v691, TweenInfo.new(0.45, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t91):Play()

                        local t92 = {
                            Transparency = 1,
                            Thickness = 1
                        }
                        local Quint2 = Enum.EasingStyle.Quint

                        TweenService:Create(v692, TweenInfo.new(0.45, Quint2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t92):Play()

                        for _ = 1, 5 do
                            local v696 = RandomRange(0, 6.283185307179586)
                            local v697 = v671 * RandomRange(0.6, 1.3)

                            self:Star(X + math.cos(v696) * v697, Y + math.sin(v696) * v697, RandomRange(16, 30) * U + 6, self:Tint({ Accent, v4, Color }), RandomRange(0.4, 0.6), 72)
                        end

                        self:PopChip(v666)
                    end

                    return false
                end)
            end

            v669 = os.clock() + 0.5 + #t90 * 0.06 + 0.5

            while #t90 > n19 and self.Alive and os.clock() < v669 do
                task.wait()
            end

            task.wait(0.7)
        end
    end
end

function t11.BagButton(_) -- line: 1966
    -- upvalues: Players (copy), isShown (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Footer = HUD and HUD:FindFirstChild("Footer")
    local Hotbar = Footer and Footer:FindFirstChild("Hotbar")
    local Inventory = Hotbar and Hotbar:FindFirstChild("Inventory")

    return if Inventory and Inventory:IsA("GuiObject") and isShown(Inventory) and Inventory.AbsoluteSize.X > 0 then Inventory else nil
end

function t11:HudButton() -- line: 1978
    -- upvalues: Players (copy), isShown (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Boosts = HUD and HUD:FindFirstChild("Boosts")
    local v698 = Boosts and Boosts:FindFirstChild(self.Kind.HudButton)

    return if v698 and v698:IsA("GuiObject") and isShown(v698) and v698.AbsoluteSize.X > 0 then v698 else nil
end

function t11.PopChip(_, p147) -- line: 1989
    -- upvalues: TweenService (copy)
    local UIScale = p147:FindFirstChildOfClass("UIScale")
    local UIScale2 = UIScale
    local v699 = UIScale == nil

    if not UIScale then
        local t93 = {
            Name = "__RevealPop"
        }

        UIScale = Instance.new("UIScale")

        for v700, v701 in pairs(t93) do
            UIScale[v700] = v701
        end

        UIScale.Parent = p147
        UIScale2 = UIScale
    end

    local v702 = if v699 then 1 else UIScale.Scale
    local t94 = {
        Scale = v702 * 1.45
    }

    TweenService:Create(UIScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t94):Play()
    task.delay(0.08, function() -- line: 1997
        -- upvalues: UIScale2 (ref), v702 (copy), v699 (copy), TweenService (copy)
        local UIScale = UIScale2
        local t95 = {
            Scale = v702
        }
        local Back = Enum.EasingStyle.Back
        local tween = TweenService:Create(UIScale, TweenInfo.new(0.45, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t95)

        tween:Play()

        if v699 then
            tween.Completed:Once(function() -- line: 2000
                -- upvalues: UIScale2 (ref)
                UIScale2:Destroy()
            end)
        end
    end)
end

local t96 = {
    Queue = {},
    Running = false,
    Gui = false,
    Sounds = {},
    Last = {}
}

local function currentOf(p148) -- line: 2018
    local Attribute = workspace:GetAttribute(p148.Attribute)

    if type(Attribute) ~= "number" or not (Attribute > 1) then
        return 1
    end

    return Attribute
end

function t96.PlayNow(p149, p150, p151, p152) -- line: 2023
    -- upvalues: t3 (copy), t11 (copy)
    local v703 = t3[p150]
    local v704 = v703 and (v703.Tier or v703.Tiers[p151])

    if not (v704 and p149.Gui) then
        return
    end

    local v705

    local function v706() -- line: 2032
        -- upvalues: p149 (copy), p151 (copy), p152 (copy), v703 (copy), v704 (copy), v705 (ref), t11 (copy)
        v705 = t11.new(p149.Gui, p149.Sounds, v703, v704, p151, p152)

        if v703.Style == "Current" then
            v705:PlayCurrent()
        else
            v705:Play()
        end
    end

    local ok, result = pcall(v706)

    if not ok then
        warn("[LuckEffect]", result)
    end

    if v705 then
        v705:Destroy()
    end
end

function t96.Play(p153, p154, p155, p156) -- line: 2050
    for _, v707 in ipairs(p153.Queue) do
        if v707.Kind == p154 then
            v707.Multiplier = math.max(v707.Multiplier, p155)

            return
        end
    end

    table.insert(p153.Queue, {
        Kind = p154,
        Multiplier = p155,
        Previous = p156 or 1
    })

    if p153.Running then
        return
    end

    p153.Running = true

    if p153.Gui then
        p153.Gui:SetAttribute("Busy", true)
    end

    task.spawn(function() -- line: 2067
        -- upvalues: p153 (copy)
        while #p153.Queue > 0 do
            local v708 = table.remove(p153.Queue, 1)

            p153:PlayNow(v708.Kind, v708.Multiplier, v708.Previous)
        end

        p153.Running = false

        if p153.Gui then
            p153.Gui:SetAttribute("Busy", false)
        end
    end)
end

function t96.TiersOf(_, p158) -- line: 2080
    -- upvalues: t3 (copy)
    local v709 = t3[p158]
    local t98 = {}

    for v710 in pairs(v709 and v709.Tiers or {}) do
        table.insert(t98, v710)
    end

    table.sort(t98)

    return t98
end

function t96.Init(p159) -- line: 2090
    -- upvalues: Players (copy), SoundService (copy), WaitFor (copy), t3 (copy), t10 (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local t99 = {
        Name = "BoostReveal",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 40,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local ScreenGui = Instance.new("ScreenGui")

    for v711, v712 in pairs(t99) do
        ScreenGui[v711] = v712
    end

    ScreenGui.Parent = PlayerGui
    p159.Gui = ScreenGui

    local LuckEffectUI = WaitFor.Child(PlayerGui, "LuckEffectUI")
    local v713 = LuckEffectUI

    if LuckEffectUI then
        v713 = LuckEffectUI:FindFirstChild("Clover")

        if LuckEffectUI:IsA("ScreenGui") then
            LuckEffectUI.Enabled = false
        end
    end

    for v714, v715 in pairs(t10) do
        local v716 = v713 and v713:FindFirstChild(v715)

        if v716 and v716:IsA("Sound") then
            p159.Sounds[v714] = v716
        end
    end

    local SoundPack = SoundService:FindFirstChild("SoundPack")
    local Magical_Pop = SoundPack and SoundPack:FindFirstChild("Magical_Pop")

    if Magical_Pop and Magical_Pop:IsA("Sound") then
        p159.Sounds.Land = Magical_Pop
    end

    for v717, v718 in pairs(t3) do
        if v718.Attribute then
            local Last = p159.Last
            local Attribute = workspace:GetAttribute(v718.Attribute)

            if type(Attribute) ~= "number" or not (Attribute > 1) then
                Attribute = 1
            end

            Last[v717] = Attribute
            workspace:GetAttributeChangedSignal(v718.Attribute):Connect(function() -- line: 2129
                -- upvalues: p159 (copy), v718 (copy), v717 (copy)
                local Attribute = workspace:GetAttribute(v718.Attribute)

                if type(Attribute) ~= "number" or not (Attribute > 1) then
                    Attribute = 1
                end

                local v719 = p159.Last[v717]

                p159.Last[v717] = Attribute

                if v719 < Attribute and v718.Tiers[Attribute] then
                    p159:Play(v717, Attribute, v719)
                end
            end)
        end
    end

    local LocalPlayer = Players.LocalPlayer

    for v720, v721 in pairs(t3) do
        local PlayerAttribute = v721.PlayerAttribute

        if PlayerAttribute then
            LocalPlayer:GetAttributeChangedSignal((string.gsub(PlayerAttribute, "Left$", "Grant"))):Connect(function() -- line: 2149
                -- upvalues: p159 (copy), LocalPlayer (copy), PlayerAttribute (copy), v720 (copy)
                local v722 = tonumber(LocalPlayer:GetAttribute(PlayerAttribute)) or 0

                if v722 > 0 then
                    p159:Play(v720, v722)
                end
            end)
        end
    end
end

return t96
