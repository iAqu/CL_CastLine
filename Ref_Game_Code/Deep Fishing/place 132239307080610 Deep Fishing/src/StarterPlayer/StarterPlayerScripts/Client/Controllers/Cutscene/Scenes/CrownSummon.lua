-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local Summon = require(ReplicatedStorage.Shared.Content.Item.Summon)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local lerp = math.lerp
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {
    "WhaleEventView"
}
local t2 = {
    ["Sunken Crown"] = 0.45,
    ["Glacier Heart"] = 3
}
local v1 = Color3.fromRGB(214, 244, 255)
local v2 = Color3.new(1, 1, 1)

local function ease(p1, p2, p3) -- line: 88
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p1, 0, 1), p2 or Enum.EasingStyle.Sine, p3 or Enum.EasingDirection.InOut)
end

local function chase(p4, p5, p6, p7) -- line: 92
    return p4 + (p5 - p4) * (1 - math.exp(-p6 * p7))
end

local function above(p8, p9) -- line: 98
    return (Vector3.new(p8.X, math.max(p8.Y, p9 + 15.57), p8.Z))
end

local function summonOf(p10) -- line: 102
    -- upvalues: Summon (copy)
    for v7, v8 in pairs(Summon.Items) do
        for _, v9 in ipairs(v8.Bosses or {}) do
            if v9.Boss == p10 then
                return v7, v8.Bosses[1].Boss
            end
        end
    end

    return "Sunken Crown", "Sunken"
end

local function tween(p11, p12, p13, p14, p15) -- line: 113
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p11, TweenInfo.new(p12, p14 or Enum.EasingStyle.Sine, p15 or Enum.EasingDirection.InOut), p13)

    tween:Play()

    return tween
end

local t3 = {
    King = {
        Beam = {
            -8, -90
        },
        Land = {
            110, 235, 18
        },
        Look = {
            0, -60, 90
        },
        LandFov = 50,
        Skip = 0.8,
        End = 17.6,
        {
            At = 0,
            Shot = function(p16) -- Shot | line: 141
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p17) -- line: 142
                    -- upvalues: p16 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p17 / 1.6, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p16.W(lerp(110, 100, Value), lerp(235, 222, Value), (lerp(18, 16, Value))), p16.W(0, -60, 90)), (lerp(50, 47, Value))
                end
            end,
            Do = function(p18) -- Do | line: 147
                p18.d:Sound("KrakenRumble", 0.9, 0.45)
            end
        },
        {
            At = 2.3,
            Shot = function(p19) -- Shot | line: 152
                -- upvalues: lerp (copy), ease (copy)
                local v11 = p19.Head()

                return function(p20, p21) -- line: 154
                    -- upvalues: p19 (copy), v11 (ref), lerp (copy), ease (copy)
                    local v12 = p19.Head()
                    local v13 = p19.Forward()
                    local v14 = v13:Cross((Vector3.new(0, 1, 0)))
                    local v17 = Vector3.new(v12.X, 28.57, v12.Z) + v14 * lerp(105, 85, ease(p20 / 1.3)) - v13 * 35
                    local v18 = v11

                    v11 = v18 + (Vector3.new(v12.X, 40.57, v12.Z) + v13 * 60 - v18) * (1 - math.exp(p21 * -8))

                    return CFrame.lookAt(v17, v11), 42
                end
            end,
            Do = function(p22) -- Do | line: 163
                p22.d:Sound("Swoosh", 0.6, 0.5)
            end
        },
        {
            At = 3.6,
            Shot = function(p23) -- Shot | line: 168
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p24) -- line: 169
                    -- upvalues: p23 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p24 / 1.8, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p23.W(lerp(75, 70, Value), lerp(255, 245, Value), 9), p23.W(0, -30, 105)), 44
                end
            end,
            Do = function(p25) -- Do | line: 174
                p25.Duck(true)
            end
        },
        {
            At = 4.65,
            Do = function(p26) -- Do | line: 177
                p26.d:Sound("TravelRiser", 1, 0.5)
            end
        },
        {
            At = 5.4,
            Shot = function(p27) -- Shot | line: 184
                -- upvalues: lerp (copy), ease (copy)
                local v22 = p27.W(-8, -150, 0)

                return function(p28, p29) -- line: 186
                    -- upvalues: p27 (copy), v22 (ref), lerp (copy), ease (copy)
                    local v23 = v22

                    v22 = v23 + (p27.Head():Lerp(p27.W(0, 0, 150), 0.3) - v23) * (1 - math.exp(p29 * -5))

                    return CFrame.lookAt(p27.W(-290, -70, 8), v22), lerp(62, 58, ease(p28 / 2)) + p27.Kick()
                end
            end
        },
        {
            At = 5.8,
            Do = function(p30) -- Do | line: 191
                p30.Duck(false)
                p30.AddKick(6)
                p30.d:Punch(0.16, 8, 0.5)
                p30.d:Shake(0.012, 2.5)
            end
        },
        {
            At = 6.85,
            Do = function(p31) -- Do | line: 197
                p31.Slow(0.35, 0.7)
            end
        },
        {
            At = 7.15,
            Shot = function(p32) -- Shot | line: 202
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p33) -- line: 203
                    -- upvalues: p32 (copy), TweenService (copy), lerp (copy)
                    local v28 = p33 / 1.2
                    local Quad = Enum.EasingStyle.Quad
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(v28, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p32.W(lerp(170, 160, Value), 250, 95), p32.W(0, 10, 60)), 56 + p32.Kick()
                end
            end
        },
        {
            At = 8,
            Do = function(p34) -- Do | line: 208
                p34.AddKick(6)
                p34.d:Punch(0.2, 10, 0.5)
                p34.d:Shake(0.03, 2)
                p34.d:Sound("Thunder", 0.6, 0.7)
            end
        },
        {
            At = 8.6,
            Shot = function(p35) -- Shot | line: 218
                -- upvalues: lerp (copy), ease (copy)
                local v29 = p35.W(0, 40, 30)

                return function(p36, p37) -- line: 220
                    -- upvalues: p35 (copy), v29 (ref), lerp (copy), ease (copy)
                    local v30 = v29
                    local v31 = p35.W(0, 40, 30)
                    local v32 = p35.Head()

                    v29 = v30 + (v31:Lerp(Vector3.new(v32.X, math.max(v32.Y, 25.57), v32.Z), ease((p36 - 0.6) / 1)) - v30) * (1 - math.exp(p37 * -4))

                    return CFrame.lookAt(p35.W(lerp(130, 115, ease(p36 / 1.6)), 300, 75), v29), 52
                end
            end
        },
        {
            At = 10.2,
            Shot = function(p38) -- Shot | line: 227
                local v37 = p38.Head()
                local v39 = Vector3.new(v37.X, math.max(v37.Y, 33.57), v37.Z)

                return function(_, p40) -- line: 229
                    -- upvalues: p38 (copy), v39 (ref)
                    local v40 = v39
                    local v41 = p38.Head()

                    v39 = v40 + (Vector3.new(v41.X, math.max(v41.Y, 33.57), v41.Z) + p38.Forward() * 45 - v40) * (1 - math.exp(p40 * -5))

                    return CFrame.lookAt(p38.W(-25, 348, 5), v39), 52
                end
            end
        },
        {
            At = 11.4,
            Do = function(p41) -- Do | line: 234
                p41.d:Sound("TravelWhoosh", 0.7, 0.6)
            end
        },
        {
            At = 13,
            Shot = function(p42) -- Shot | line: 239
                -- upvalues: TweenService (copy), lerp (copy)
                local v45 = p42.W(-250, 105, 5)
                local Unit = ((v45 - Vector3.new(-1244, 17.29, 89)) * Vector3.new(1, 0, 1)).Unit
                local v46 = Vector3.new(-1244, 17.29, 89) - Unit * 7.5 + Unit:Cross((Vector3.new(0, 1, 0))) * 3 + Vector3.new(0, 3.2, 0)

                return function(p43) -- line: 243
                    -- upvalues: v45 (copy), Unit (copy), v46 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p43 / 1.9, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(v46 + Unit * lerp(0, 0.8, Value), v45), (lerp(50, 46, Value))
                end
            end,
            Do = function(p44) -- Do | line: 248
                p44.Duck(true)
                p44.LookAt(p44.W(-250, 105, 5))
            end
        },
        {
            At = 13.8,
            Do = function(p45) -- Do | line: 252
                p45.d:Sound("TravelRiser", 1, 0.55)
            end
        },
        {
            At = 14.9,
            Shot = function(p46) -- Shot | line: 259
                -- upvalues: lerp (copy), ease (copy)
                local v48 = p46.W(-250, 95, 0)

                return function(p47, p48) -- line: 261
                    -- upvalues: p46 (copy), v48 (ref), lerp (copy), ease (copy)
                    local v49 = v48

                    v48 = v49 + (p46.Head() - Vector3.new(0, 15, 0) - v49) * (1 - math.exp(p48 * -5))

                    return CFrame.lookAt(p46.W(lerp(-345, -330, ease(p47 / 3)), -190, 5), v48), 52 + p46.Kick()
                end
            end
        },
        {
            At = 14.95,
            Do = function(p49) -- Do | line: 266
                p49.Duck(false)
                p49.AddKick(6)
                p49.d:Punch(0.18, 8, 0.5)
                p49.d:Shake(0.014, 2.5)
            end
        },
        {
            At = 15.65,
            Do = function(p50) -- Do | line: 272
                p50.Title()
                p50.Slow(0.3, 1.1)
            end
        },
        {
            At = 16.9,
            Shot = function(p51) -- Shot | line: 278
                -- upvalues: lerp (copy), ease (copy)
                local v53 = p51.Head()
                local v55 = Vector3.new(v53.X, math.max(v53.Y, 30.57), v53.Z)

                return function(p52, p53) -- line: 280
                    -- upvalues: p51 (copy), v55 (ref), lerp (copy), ease (copy)
                    local v56 = v55
                    local v57 = p51.Head()

                    v55 = v56 + (Vector3.new(v57.X, math.max(v57.Y, 30.57), v57.Z) - v56) * (1 - math.exp(p53 * -3))

                    return CFrame.lookAt(p51.W(-60, -210, (lerp(10, 48, ease(p52 / 2)))), v55), 50 + p51.Kick()
                end
            end
        },
        {
            At = 17.2,
            Do = function(p54) -- Do | line: 285
                p54.AddKick(3.5999999999999996)
                p54.d:Shake(0.02, 2)
                p54.d:Sound("Thunder", 0.75, 0.5)
            end
        },
        {
            At = 17.3,
            Do = function(p55) -- Do | line: 290
                p55.HideTitle(0.4)
            end
        }
    },
    Queen = {
        Beam = {
            0, 0
        },
        Land = {
            -120, 230, 20
        },
        Look = {
            0, 0, 60
        },
        LandFov = 52,
        Skip = 0.6,
        End = 17.7,
        {
            At = 0,
            Shot = function(p56) -- Shot | line: 305
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p57) -- line: 306
                    -- upvalues: p56 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p57 / 1.6, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p56.W(lerp(-120, -108, Value), lerp(230, 218, Value), 20), p56.W(0, 0, (lerp(60, 75, Value)))), (lerp(52, 49, Value))
                end
            end,
            Do = function(p58) -- Do | line: 311
                -- upvalues: TweenService (copy), v2 (copy)
                p58.d:Sound("Twinkle", 0.7, 0.5)

                if p58.d.GradeFx then
                    local GradeFx = p58.d.GradeFx
                    local t29 = {
                        Brightness = -0.03,
                        TintColor = v2:Lerp(p58.Tint, 0.14)
                    }

                    TweenService:Create(GradeFx, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t29):Play()
                end
            end
        },
        {
            At = 2.2,
            Shot = function(p59) -- Shot | line: 320
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p60) -- line: 321
                    -- upvalues: p59 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p60 / 3.4, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                    local v64 = 0.6 + p60 * 0.22

                    return CFrame.lookAt(p59.W(math.sin(v64) * 50, math.cos(v64) * 50, (lerp(250, 215, Value))), p59.W(0, 0, 0)), 80
                end
            end,
            Do = function(p61) -- Do | line: 327
                p61.d:Sound("TravelRiser", 0.45, 0.4)
            end
        },
        {
            At = 5.6,
            Shot = function(p62) -- Shot | line: 333
                -- upvalues: lerp (copy), ease (copy)
                return function(p63) -- line: 334
                    -- upvalues: p62 (copy), lerp (copy), ease (copy)
                    return CFrame.lookAt(p62.W(120, 290, 8), p62.W(255, 70, 25)), (lerp(48, 45, ease(p63 / 1)))
                end
            end,
            Do = function(p64) -- Do | line: 338
                p64.Duck(true)
            end
        },
        {
            At = 6.55,
            Shot = function(p65) -- Shot | line: 343
                local v67 = p65.W(255, 70, 25)

                return function(_, p67) -- line: 345
                    -- upvalues: p65 (copy), v67 (ref)
                    local v68 = v67
                    local v69 = p65.Head()

                    v67 = v68 + (Vector3.new(v69.X, math.max(v69.Y, 27.57), v69.Z) - v68) * (1 - math.exp(p67 * -7))

                    return CFrame.lookAt(p65.W(120, 290, 8), v67), 50 + p65.Kick()
                end
            end,
            Do = function(p68) -- Do | line: 350
                p68.Duck(false)
                p68.AddKick(6)
                p68.d:Sound("TravelWhoosh", 1.1, 0.6)
                p68.d:Sound("Twinkle", 1.3, 0.5)
            end
        },
        {
            At = 8.3,
            Shot = function(p69) -- Shot | line: 359
                local v73 = p69.W(-215, -120, 0)

                return function(_, p71) -- line: 361
                    -- upvalues: p69 (copy), v73 (ref)
                    local v74 = v73
                    local v75 = p69.Head()

                    v73 = v74 + (Vector3.new(v75.X, math.max(v75.Y, 15.57), v75.Z) - v74) * (1 - math.exp(p71 * -6))

                    return CFrame.lookAt(p69.W(-150, -340, 85), v73), 52
                end
            end,
            Do = function(p72) -- Do | line: 366
                p72.d:Sound("Swoosh", 0.8, 0.45)
            end
        },
        {
            At = 10.4,
            Shot = function(p73) -- Shot | line: 371
                local v79 = p73.W(240, 30, 0)

                return function(_, p75) -- line: 373
                    -- upvalues: p73 (copy), v79 (ref)
                    local v80 = v79
                    local v81 = p73.Head()

                    v79 = v80 + (Vector3.new(v81.X, math.max(v81.Y, 27.57), v81.Z) - v80) * (1 - math.exp(p75 * -7))

                    return CFrame.lookAt(p73.W(-35, 335, 5), v79), 50 + p73.Kick()
                end
            end,
            Do = function(p76) -- Do | line: 378
                p76.d:Sound("TravelWhoosh", 0.9, 0.6)
            end
        },
        {
            At = 12.45,
            Do = function(p77) -- Do | line: 381
                p77.AddKick(6)
                p77.d:Punch(0.14, 10, 0.5)
                p77.d:Sound("TravelSplash", 0.9, 0.8)
            end
        },
        {
            At = 12.55,
            Shot = function(p78) -- Shot | line: 388
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p79) -- line: 389
                    -- upvalues: p78 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p79 / 2, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p78.W(lerp(140, 120, Value), 210, (lerp(210, 175, Value))), p78.W(0, 0, 20)), 48
                end
            end,
            Do = function(p80) -- Do | line: 394
                p80.d:Sound("KrakenRumble", 0.8, 0.5)
                p80.Duck(true)
            end
        },
        {
            At = 14.3,
            Do = function(p81) -- Do | line: 398
                p81.d:Sound("TravelRiser", 1, 0.5)
            end
        },
        {
            At = 14.6,
            Shot = function(p82) -- Shot | line: 403
                -- upvalues: lerp (copy), ease (copy)
                local v86 = p82.W(0, 0, 10)

                return function(p83, p84) -- line: 405
                    -- upvalues: p82 (copy), v86 (ref), lerp (copy), ease (copy)
                    local v87 = v86
                    local v88 = p82.Head()

                    v86 = v87 + (Vector3.new(v88.X, math.max(v88.Y, 27.57), v88.Z) - Vector3.new(0, 15, 0) - v87) * (1 - math.exp(p84 * -5))

                    return CFrame.lookAt(p82.W(lerp(35, 20, ease(p83 / 3)), 325, 5), v86), 46 + p82.Kick()
                end
            end
        },
        {
            At = 15.47,
            Do = function(p85) -- Do | line: 410
                p85.Duck(false)
                p85.AddKick(6)
                p85.d:Punch(0.16, 8, 0.5)
            end
        },
        {
            At = 16.05,
            Do = function(p86) -- Do | line: 415
                p86.Title()
                p86.d:Sound("Twinkle", 1.1, 0.6)
                p86.Slow(0.35, 1.1)
            end
        },
        {
            At = 17,
            Shot = function(p87) -- Shot | line: 422
                local v93 = p87.Head()
                local v95 = Vector3.new(v93.X, math.max(v93.Y, 27.57), v93.Z)

                return function(_, p89) -- line: 424
                    -- upvalues: p87 (copy), v95 (ref)
                    local v96 = v95
                    local v97 = p87.Head()

                    v95 = v96 + (Vector3.new(v97.X, math.max(v97.Y, 27.57), v97.Z) - v96) * (1 - math.exp(p89 * -5))

                    return CFrame.lookAt(p87.W(-45, 362, 8), v95), 48
                end
            end
        },
        {
            At = 17.35,
            Do = function(p90) -- Do | line: 429
                p90.HideTitle(0.35)
            end
        }
    },
    Tyrant = {
        Beam = {
            -110, -40
        },
        Land = {
            60, 220, 34
        },
        Look = {
            -70, -30, 30
        },
        LandFov = 52,
        Skip = 0.3,
        End = 18.6,
        {
            At = 0,
            Shot = function(p91) -- Shot | line: 442
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p92) -- line: 443
                    -- upvalues: p91 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p92 / 3, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p91.W(lerp(60, 40, Value), lerp(220, 200, Value), (lerp(34, 46, Value))), p91.W(-70, -30, 20)), (lerp(52, 48, Value))
                end
            end,
            Do = function(p93) -- Do | line: 448
                p93.d:Sound("KrakenRumble", 0.8, 0.4)
            end
        },
        {
            At = 3.4,
            Shot = function(p94) -- Shot | line: 452
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p95) -- line: 453
                    -- upvalues: p94 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p95 / 2.8, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p94.W(lerp(-330, -310, Value), lerp(140, 120, Value), 14), p94.W(-160, -70, (lerp(20, 55, Value)))), 50
                end
            end,
            Do = function(p96) -- Do | line: 458
                p96.Duck(true)
            end
        },
        {
            At = 6.2,
            Shot = function(p97) -- Shot | line: 462
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p98) -- line: 463
                    -- upvalues: p97 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p98 / 1.4, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p97.W(lerp(-270, -250, Value), lerp(50, 35, Value), 60), p97.W(-162, -72, 45)), (lerp(42, 38, Value))
                end
            end,
            Do = function(p99) -- Do | line: 468
                p99.d:Sound("TravelRiser", 1, 0.5)
            end
        },
        {
            At = 7.55,
            Shot = function(p100) -- Shot | line: 472
                -- upvalues: lerp (copy), ease (copy)
                local v104 = p100.W(-150, -62, 80)

                return function(p101, p102) -- line: 474
                    -- upvalues: p100 (copy), v104 (ref), lerp (copy), ease (copy)
                    local v105 = v104

                    v104 = v105 + (p100.Head() - v105) * (1 - math.exp(p102 * -6))

                    return CFrame.lookAt(p100.W(lerp(-340, -330, ease(p101 / 1.6)), 110, 30), v104), 62 + p100.Kick()
                end
            end,
            Do = function(p103) -- Do | line: 479
                p103.Duck(false)
                p103.AddKick(6)
                p103.d:Punch(0.18, 10, 0.5)
                p103.d:Shake(0.02, 2.5)
                p103.d:Sound("Thunder", 0.6, 0.6)
            end
        },
        {
            At = 8.3,
            Do = function(p104) -- Do | line: 486
                p104.Slow(0.4, 0.6)
            end
        },
        {
            At = 9.3,
            Shot = function(p105) -- Shot | line: 490
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p106) -- line: 491
                    -- upvalues: p105 (copy), TweenService (copy), lerp (copy)
                    local v109 = p106 / 1.2
                    local Quad = Enum.EasingStyle.Quad
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(v109, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p105.W(lerp(170, 160, Value), 250, 95), p105.W(-10, 10, 60)), 56 + p105.Kick()
                end
            end
        },
        {
            At = 9.85,
            Do = function(p107) -- Do | line: 496
                p107.AddKick(6)
                p107.d:Punch(0.2, 10, 0.5)
                p107.d:Shake(0.03, 2)
                p107.d:Sound("Thunder", 0.6, 0.7)
            end
        },
        {
            At = 10.5,
            Shot = function(p108) -- Shot | line: 503
                -- upvalues: lerp (copy), ease (copy)
                local v110 = p108.W(0, 40, 30)

                return function(p109, p110) -- line: 505
                    -- upvalues: p108 (copy), v110 (ref), lerp (copy), ease (copy)
                    local v111 = v110
                    local v112 = p108.W(0, 40, 30)
                    local v113 = p108.Head()

                    v110 = v111 + (v112:Lerp(Vector3.new(v113.X, math.max(v113.Y, 25.57), v113.Z), ease((p109 - 0.6) / 1)) - v111) * (1 - math.exp(p110 * -4))

                    return CFrame.lookAt(p108.W(lerp(130, 115, ease(p109 / 1.6)), 300, 75), v110), 52
                end
            end
        },
        {
            At = 12.4,
            Shot = function(p111) -- Shot | line: 511
                local v118 = p111.Head()
                local v120 = Vector3.new(v118.X, math.max(v118.Y, 33.57), v118.Z)

                return function(_, p113) -- line: 513
                    -- upvalues: p111 (copy), v120 (ref)
                    local v121 = v120
                    local v122 = p111.Head()

                    v120 = v121 + (Vector3.new(v122.X, math.max(v122.Y, 33.57), v122.Z) + p111.Forward() * 45 - v121) * (1 - math.exp(p113 * -5))

                    return CFrame.lookAt(p111.W(-25, 348, 5), v120), 52
                end
            end
        },
        {
            At = 13.4,
            Do = function(p114) -- Do | line: 518
                p114.d:Sound("TravelWhoosh", 0.7, 0.6)
            end
        },
        {
            At = 14.5,
            Shot = function(p115) -- Shot | line: 522
                -- upvalues: TweenService (copy), lerp (copy)
                local v126 = p115.W(-240, 85, 5)
                local Unit = ((v126 - Vector3.new(-1244, 17.29, 89)) * Vector3.new(1, 0, 1)).Unit
                local v127 = Vector3.new(-1244, 17.29, 89) - Unit * 7.5 + Unit:Cross((Vector3.new(0, 1, 0))) * 3 + Vector3.new(0, 3.2, 0)

                return function(p116) -- line: 526
                    -- upvalues: v126 (copy), Unit (copy), v127 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p116 / 1.5, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(v127 + Unit * lerp(0, 0.8, Value), v126), (lerp(50, 46, Value))
                end
            end,
            Do = function(p117) -- Do | line: 531
                p117.Duck(true)
                p117.LookAt(p117.W(-240, 85, 5))
            end
        },
        {
            At = 14.85,
            Do = function(p118) -- Do | line: 535
                p118.d:Sound("TravelRiser", 1, 0.55)
            end
        },
        {
            At = 15.95,
            Shot = function(p119) -- Shot | line: 539
                -- upvalues: lerp (copy), ease (copy)
                local v129 = p119.W(-240, 95, 0)

                return function(p120, p121) -- line: 541
                    -- upvalues: p119 (copy), v129 (ref), lerp (copy), ease (copy)
                    local v130 = v129

                    v129 = v130 + (p119.Head() - Vector3.new(0, 15, 0) - v130) * (1 - math.exp(p121 * -5))

                    return CFrame.lookAt(p119.W(lerp(-335, -320, ease(p120 / 3)), -180, 5), v129), 52 + p119.Kick()
                end
            end
        },
        {
            At = 16.05,
            Do = function(p122) -- Do | line: 546
                p122.Duck(false)
                p122.AddKick(6)
                p122.d:Punch(0.18, 8, 0.5)
                p122.d:Shake(0.014, 2.5)
            end
        },
        {
            At = 16.7,
            Do = function(p123) -- Do | line: 552
                p123.Title()
                p123.Slow(0.3, 1.1)
            end
        },
        {
            At = 17.7,
            Shot = function(p124) -- Shot | line: 557
                -- upvalues: lerp (copy), ease (copy)
                local v134 = p124.Head()
                local v136 = Vector3.new(v134.X, math.max(v134.Y, 30.57), v134.Z)

                return function(p125, p126) -- line: 559
                    -- upvalues: p124 (copy), v136 (ref), lerp (copy), ease (copy)
                    local v137 = v136
                    local v138 = p124.Head()

                    v136 = v137 + (Vector3.new(v138.X, math.max(v138.Y, 30.57), v138.Z) - v137) * (1 - math.exp(p126 * -3))

                    return CFrame.lookAt(p124.W(-60, -200, (lerp(10, 48, ease(p125 / 2)))), v136), 50 + p124.Kick()
                end
            end
        },
        {
            At = 17.95,
            Do = function(p127) -- Do | line: 564
                p127.AddKick(3.5999999999999996)
                p127.d:Shake(0.02, 2)
                p127.d:Sound("Thunder", 0.75, 0.5)
            end
        },
        {
            At = 18.2,
            Do = function(p128) -- Do | line: 569
                p128.HideTitle(0.4)
            end
        }
    },
    Elder = {
        Beam = {
            0, 40
        },
        Land = {
            40, 330, 12
        },
        Look = {
            0, 40, 300
        },
        LandFov = 62,
        Skip = 0.4,
        End = 17.4,
        {
            At = 0,
            Shot = function(p129) -- Shot | line: 582
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p130) -- line: 583
                    -- upvalues: p129 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p130 / 1.6, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p129.W(lerp(40, 30, Value), lerp(330, 310, Value), (lerp(12, 16, Value))), p129.W(0, 40, (lerp(300, 380, Value)))), (lerp(62, 58, Value))
                end
            end,
            Do = function(p131) -- Do | line: 588
                p131.d:Sound("Twinkle", 0.7, 0.4)
            end
        },
        {
            At = 1.6,
            Shot = function(p132) -- Shot | line: 592
                -- upvalues: lerp (copy), ease (copy)
                local v144 = p132.Head()

                return function(p133, p134) -- line: 594
                    -- upvalues: p132 (copy), v144 (ref), lerp (copy), ease (copy)
                    local v145 = v144

                    v144 = v145 + (p132.Head() - v145) * (1 - math.exp(p134 * -5))

                    return CFrame.lookAt(p132.W(0, 40, (lerp(320, 150, ease(p133 / 7.6)))), v144), 60
                end
            end,
            Do = function(p135) -- Do | line: 599
                p135.d:Sound("TravelRiser", 0.45, 0.35)
            end
        },
        {
            At = 6,
            Do = function(p136) -- Do | line: 602
                p136.d:Sound("TravelWhoosh", 0.6, 0.45)
            end
        },
        {
            At = 9.2,
            Shot = function(p137) -- Shot | line: 606
                local v149 = p137.Head()
                local v151 = Vector3.new(v149.X, math.max(v149.Y, 27.57), v149.Z)

                return function(_, p139) -- line: 608
                    -- upvalues: p137 (copy), v151 (ref)
                    local v152 = v151
                    local v153 = p137.Head()

                    v151 = v152 + (Vector3.new(v153.X, math.max(v153.Y, 27.57), v153.Z) + p137.Forward() * 40 - v152) * (1 - math.exp(p139 * -5))

                    return CFrame.lookAt(p137.W(-30, 345, 6), v151), 52
                end
            end,
            Do = function(p140) -- Do | line: 613
                p140.d:Sound("TravelWhoosh", 0.8, 0.6)
            end
        },
        {
            At = 12.3,
            Shot = function(p141) -- Shot | line: 617
                -- upvalues: TweenService (copy), lerp (copy)
                local v157 = p141.W(-226, 25, 10)
                local Unit = ((v157 - Vector3.new(-1244, 17.29, 89)) * Vector3.new(1, 0, 1)).Unit
                local v158 = Vector3.new(-1244, 17.29, 89) - Unit * 7.5 + Unit:Cross((Vector3.new(0, 1, 0))) * 3 + Vector3.new(0, 3.2, 0)

                return function(p142) -- line: 621
                    -- upvalues: v157 (copy), Unit (copy), v158 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p142 / 1.5, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(v158 + Unit * lerp(0, 0.8, Value), v157), (lerp(50, 46, Value))
                end
            end,
            Do = function(p143) -- Do | line: 626
                p143.Duck(true)
                p143.LookAt(p143.W(-226, 25, 10))
            end
        },
        {
            At = 12.8,
            Do = function(p144) -- Do | line: 630
                p144.d:Sound("TravelRiser", 1, 0.5)
            end
        },
        {
            At = 13.8,
            Shot = function(p145) -- Shot | line: 634
                -- upvalues: lerp (copy), ease (copy)
                local v160 = p145.W(-226, 25, 20)

                return function(p146, p147) -- line: 636
                    -- upvalues: p145 (copy), v160 (ref), lerp (copy), ease (copy)
                    local v161 = v160

                    v160 = v161 + (p145.Head() - Vector3.new(0, 15, 0) - v161) * (1 - math.exp(p147 * -5))

                    return CFrame.lookAt(p145.W(lerp(-215, -200, ease(p146 / 3)), -250, 8), v160), 54 + p145.Kick()
                end
            end
        },
        {
            At = 14,
            Do = function(p148) -- Do | line: 641
                p148.Duck(false)
                p148.AddKick(6)
                p148.d:Punch(0.14, 8, 0.5)
            end
        },
        {
            At = 14.5,
            Do = function(p149) -- Do | line: 646
                p149.Title()
                p149.d:Sound("Twinkle", 1.1, 0.6)
                p149.Slow(0.35, 1.1)
            end
        },
        {
            At = 15.45,
            Shot = function(p150) -- Shot | line: 652
                -- upvalues: TweenService (copy), lerp (copy)
                return function(p151) -- line: 653
                    -- upvalues: p150 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p151 / 1.8, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

                    return CFrame.lookAt(p150.W(lerp(-60, -70, Value), lerp(-5, -15, Value), (lerp(140, 150, Value))), p150.W(-145, -60, 0)), 55 + p150.Kick()
                end
            end
        },
        {
            At = 15.62,
            Do = function(p152) -- Do | line: 658
                p152.AddKick(3.5999999999999996)
                p152.d:Shake(0.015, 2)
                p152.d:Sound("TravelSplash", 0.8, 0.7)
            end
        },
        {
            At = 16.6,
            Do = function(p153) -- Do | line: 663
                p153.HideTitle(0.4)
            end
        }
    }
}

return function(p154, p155) -- line: 668
    -- upvalues: TweenService (copy), BossEventConfig (copy), PrefabFolder (copy), Sea (copy), lerp (copy), Sequence (copy), t1 (copy), t2 (copy), v1 (copy), v2 (copy), ease (copy), summonOf (copy), t3 (copy)
    local BossEvent = p155.BossEvent
    local v166 = BossEventConfig.Events[p155.Boss]
    local BossEvents = PrefabFolder.Get("BossEvents")
    local v167 = v166 and BossEvents and BossEvents:FindFirstChild(v166.Prefab)
    local Summons = PrefabFolder.Get("Summons")
    local v168, v169 = summonOf(p155.Boss)
    local v170 = Summons and Summons:FindFirstChild(v168)
    local v171 = v166 and t3[v166.Choreography]

    if BossEvent then
        local Choreography = BossEvent.Choreography

        if v167 and v170 and v171 and Choreography then
            local v172 = Color3.fromHex(v166.Color)
            local v173 = Color3.fromHex(BossEventConfig.Events[v169].Color)
            local v174 = v167:GetPivot().Position * Vector3.new(1, 0, 1)
            local CAST_RIGHT = Sea.CAST_RIGHT
            local v175 = -Sea.CAST_AXIS

            local function W(p156, p157, p158) -- line: 687
                -- upvalues: v174 (copy), CAST_RIGHT (copy), v175 (copy)
                return v174 + CAST_RIGHT * p156 + v175 * p157 + Vector3.new(0, 1, 0) * (p158 + 15.57)
            end

            local Unit = (v174 - Vector3.new(-1244, 0, 89)).Unit
            local v176 = Unit:Cross((Vector3.new(0, 1, 0)))
            local v177 = p154:CloneRig(CFrame.lookAt(Vector3.new(-1244, 17.29, 89), Vector3.new(-1244, 17.29, 89) + Unit))
            local RodBack, v178

            if v177 then
                RodBack = v177.Model:FindFirstChild("RodBack")

                if RodBack then
                    RodBack:Destroy()
                end

                v178 = false
            else
                v178 = true
            end

            if not v178 then
                p154:HideOthers()
                p154:HideViews(t1)
                RodBack = Choreography.Specs[v166.Choreography]

                if RodBack and RodBack.Support then
                    Choreography.Support(BossEvent, p155.Boss)
                end

                local clone = v170:Clone()

                for _, descendant in ipairs(clone:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        descendant.CanCollide = false
                        descendant.CanQuery = false
                        descendant.CanTouch = false
                        descendant.CastShadow = false
                    end
                end

                clone:ScaleTo(t2[v168] or 0.45)

                local v179 = clone:FindFirstChild("CrownGem", true)

                v170 = clone.PrimaryPart or clone:FindFirstChildWhichIsA("BasePart", true)
                v168 = if v179 then clone:GetPivot():VectorToObjectSpace(v179.Position - clone:GetPivot().Position) else Vector3.new(0, 0, -1)

                local v180 = Unit + v176 * 0.4
                local v182 = math.atan2(v180.X, v180.Z) - math.atan2(v168.X, v168.Z)
                local v183 = Vector3.new(-1244, 17.29, 89) + Unit * 1.2
                local n1 = 3.1
                local n2 = 3.1
                local v184 = v182
                local n3 = 9
                local v185 = false
                local n4 = 0
                local v186 = v183 + Vector3.new(0, 1, 0) * 3.1
                local t71 = {}

                t71[1] = v186
                clone:PivotTo(CFrame.new(v186) * CFrame.Angles(0, v182, 0))
                clone.Parent = p154.Folder
                p154:OnStep(function(_, p160) -- line: 740
                    -- upvalues: clone (copy), v182 (copy), v183 (copy), n1 (ref), n2 (ref), v184 (ref), n3 (ref), v185 (ref), n4 (ref), t71 (copy)
                    n4 += p160
                    n1 += (n2 - n1) * (1 - math.exp(-5 * p160))

                    if v185 then
                        local v191 = v182 + 6.283185307179586 * math.round((v184 - v182) / 6.283185307179586)

                        v184 += (v191 - v184) * (1 - math.exp(-7 * p160))
                    else
                        v184 += n3 * p160
                    end

                    t71[1] = v183 + Vector3.new(0, 1, 0) * (n1 + math.sin(n4 * 2.2) * 0.12)

                    if clone.Parent then
                        clone:PivotTo(CFrame.new(t71[1]) * CFrame.Angles(0, v184, 0))
                    end
                end)

                local Attachment = Instance.new("Attachment")

                Attachment.Parent = v170

                local v198 = p154:Emitter(Attachment, {
                    Texture = "rbxassetid://122774206578249",
                    LightEmission = 1,
                    LightInfluence = 0,
                    Rate = 16,
                    FlipbookLayout = Enum.ParticleFlipbookLayout.None,
                    Color = ColorSequence.new(v2:Lerp(v173, 0.5)),
                    Size = Sequence({
                        { 0, 0 },
                        { 0.3, 0.8 },
                        { 1, 0 }
                    }),
                    Transparency = NumberSequence.new(0.15, 1),
                    Lifetime = NumberRange.new(0.6, 1.1),
                    Speed = NumberRange.new(0.5, 2.5),
                    SpreadAngle = Vector2.new(180, 180)
                })

                v198.Enabled = true

                local function flash(p161, p162, p163) -- line: 772
                    -- upvalues: p154 (copy), Sequence (copy)
                    local v199 = p154:Anchor(p161, 2)

                    local function burst() -- line: 774
                        -- upvalues: p162 (copy), p163 (copy), v199 (copy), p154 (copy), Sequence (copy)
                        if v199.Parent then
                            p154:Emitter(v199, {
                                Texture = "rbxassetid://6967022163",
                                LightEmission = 1,
                                LightInfluence = 0,
                                Color = ColorSequence.new(p163),
                                Size = Sequence({
                                    { 0, 0 },
                                    { 0.25, p162 },
                                    { 1, 0 }
                                }),
                                Rotation = NumberRange.new(0, 360),
                                Lifetime = NumberRange.new(0.3, 0.3),
                                Speed = NumberRange.new(0, 0)
                            }):Emit(1)
                        end
                    end

                    burst()
                    task.delay(0.09, burst)
                end

                local function setGem(p164) -- line: 793
                    -- upvalues: v179 (copy), v198 (copy), v2 (copy)
                    if v179 then
                        v179.Color = p164
                    end

                    v198.Color = ColorSequence.new(v2:Lerp(p164, 0.5))
                end

                local v200 = p154:Sound("TravelWaterBed", 1, 0.2)

                if v200 then
                    p154:Track(function() -- line: 802
                        -- upvalues: v200 (copy)
                        v200:Destroy()
                    end)
                end

                p154.FadeFrame.BackgroundTransparency = 0
                p154:Letterbox(true, 0.01)

                local v201 = if p155.Short then 0.7 else 1

                n2 = if p155.Short then 8.4 else 5.485
                p154:Shot(function(p165) -- line: 813
                    -- upvalues: Unit (copy), v176 (copy), v177 (copy), t71 (copy), v201 (copy), TweenService (copy), lerp (copy)
                    local v202 = p165 / v201
                    local Quad = Enum.EasingStyle.Quad
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(v202, 0, 1), Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)
                    local v203 = Vector3.new(-1244, 17.29, 89) + Unit * lerp(8.5, 7.4, Value) + v176 * 2.4 + Vector3.new(0, 1, 0) * lerp(3.4, 4.2, Value)

                    return CFrame.lookAt(v203, t71[1]:Lerp(v177.Head.Position, 0.35)), 46
                end)
                p154:Fade(1, 0.25)
                p154:Sound("Swoosh", 1.1, 0.6)
                p154:Sound("Twinkle", 1, 0.5)
                p154:Pose(v177.Neck, 0.4, 0, 0, 0.6, Enum.EasingStyle.Back)
                p154:Wait(v201)

                if p155.Short then
                    v185 = true

                    if v179 then
                        v179.Color = v172
                    end

                    v178 = false
                else
                    v178 = true
                end

                local Parent, v204

                if v178 then
                    n2 = 8.4
                    n3 = 3.5
                    Parent = p154:Anchor(Vector3.new(-1244, 15.57, 89) + Unit * 7).Parent
                    Parent.Size = Vector3.new(16, 0.4, 16)
                    v204 = p154:Emitter(Parent, {
                        Texture = "rbxassetid://16865903588",
                        LightEmission = 1,
                        LightInfluence = 0,
                        Acceleration = Vector3.new(0, 7, 0),
                        Rate = 34,
                        Color = ColorSequence.new(v1),
                        EmissionDirection = Enum.NormalId.Top,
                        Size = Sequence({
                            { 0, 0.25 },
                            { 0.5, 0.5 },
                            { 1, 0.15 }
                        }),
                        Transparency = Sequence({
                            { 0, 1 },
                            { 0.15, 0.2 },
                            { 0.8, 0.35 },
                            { 1, 1 }
                        }),
                        Lifetime = NumberRange.new(1.1, 1.7),
                        Speed = NumberRange.new(2, 5),
                        SpreadAngle = Vector2.new(6, 6)
                    })

                    local v205 = p154:Emitter(Parent, {
                        Texture = "rbxassetid://10439119562",
                        LightEmission = 1,
                        LightInfluence = 0,
                        Acceleration = Vector3.new(0, 10, 0),
                        Rate = 16,
                        Color = ColorSequence.new(v1, v2:Lerp(v173, 0.6)),
                        EmissionDirection = Enum.NormalId.Top,
                        Orientation = Enum.ParticleOrientation.VelocityParallel,
                        Size = Sequence({
                            { 0, 0.5 },
                            { 0.4, 1.6 },
                            { 1, 0 }
                        }),
                        Transparency = Sequence({
                            { 0, 1 },
                            { 0.2, 0.45 },
                            { 1, 1 }
                        }),
                        Lifetime = NumberRange.new(0.5, 0.9),
                        Speed = NumberRange.new(12, 20),
                        SpreadAngle = Vector2.new(4, 4)
                    })

                    v204.Enabled = true
                    v205.Enabled = true
                    p154:Shot(function(p166) -- line: 861
                        -- upvalues: Unit (copy), v176 (copy), v177 (copy), t71 (copy), TweenService (copy), lerp (copy)
                        local Value = TweenService:GetValue(math.clamp(p166 / 1.6, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                        local v208 = math.rad((lerp(38, -22, Value)))
                        local v209 = Vector3.new(-1244, 17.29, 89) + (Unit * math.cos(v208) + v176 * math.sin(v208)) * 8.5 + Vector3.new(0, 1, 0) * lerp(0.9, 1.6, Value)

                        return CFrame.lookAt(v209, v177.Head.Position:Lerp(t71[1], 0.6)), 50
                    end)
                    p154:Pose(v177.Neck, 0.6, 0, 0, 0.9)
                    p154:Sound("KrakenRumble", 1.2, 0.3)

                    for v210, v211 in ipairs({ 0.9, 1.1, 1.35 }) do
                        task.delay(0.3 + (v210 - 1) * 0.55, function() -- line: 871
                            -- upvalues: p154 (copy), v211 (copy)
                            if p154.Folder.Parent then
                                p154:Sound("WaterDrop", v211, 0.5)
                            end
                        end)
                    end

                    p154:Wait(1.6)
                    v185 = true
                    p154:Shot(function(p167) -- line: 881
                        -- upvalues: Unit (copy), v176 (copy), t71 (copy), TweenService (copy), lerp (copy)
                        local Value = TweenService:GetValue(math.clamp(p167 / 1.1, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                        local v213 = t71[1] + Unit * lerp(3.6, 3, Value) + v176 * 1.3 - Vector3.new(0, 0.5, 0)

                        return CFrame.lookAt(v213, t71[1]), 30
                    end)
                    p154:Sound("TravelRiser", 1.2, 0.35)
                    p154:Wait(0.4)

                    if v172 == v173 then
                        v178 = true
                    else
                        if v179 then
                            v179.Color = v173
                        end

                        v178 = false
                    end

                    if not v178 then
                        v198.Color = ColorSequence.new(v2:Lerp(v173, 0.5))

                        local v214 = p154:Anchor(t71[1], 2)
                        local n5 = 2.2

                        local function burst() -- line: 774
                            -- upvalues: p154 (copy), v173 (copy), v214 (copy), n5 (copy), Sequence (copy)
                            if v214.Parent then
                                p154:Emitter(v214, {
                                    Texture = "rbxassetid://6967022163",
                                    LightEmission = 1,
                                    LightInfluence = 0,
                                    Color = ColorSequence.new(v173),
                                    Size = Sequence({
                                        { 0, 0 },
                                        { 0.25, n5 },
                                        { 1, 0 }
                                    }),
                                    Rotation = NumberRange.new(0, 360),
                                    Lifetime = NumberRange.new(0.3, 0.3),
                                    Speed = NumberRange.new(0, 0)
                                }):Emit(1)
                            end
                        end

                        burst()
                        task.delay(0.09, burst)
                        p154:Sound("WaterDrop", 1.4, 0.5)
                        p154:Wait(0.22)

                        if v179 then
                            v179.Color = v172
                        end

                        v198.Color = ColorSequence.new(v2:Lerp(v172, 0.5))
                        p154:Wait(0.1)

                        if v179 then
                            v179.Color = v173
                        end

                        v198.Color = ColorSequence.new(v2:Lerp(v173, 0.5))
                        p154:Wait(0.1)
                    end

                    if v179 then
                        v179.Color = v172
                    end

                    v198.Color = ColorSequence.new(v2:Lerp(v172, 0.5))

                    local v215 = p154:Anchor(t71[1], 2)
                    local n6 = 4

                    local function burst() -- line: 774
                        -- upvalues: p154 (copy), v172 (copy), v215 (copy), n6 (copy), Sequence (copy)
                        if v215.Parent then
                            p154:Emitter(v215, {
                                Texture = "rbxassetid://6967022163",
                                LightEmission = 1,
                                LightInfluence = 0,
                                Color = ColorSequence.new(v172),
                                Size = Sequence({
                                    { 0, 0 },
                                    { 0.25, n6 },
                                    { 1, 0 }
                                }),
                                Rotation = NumberRange.new(0, 360),
                                Lifetime = NumberRange.new(0.3, 0.3),
                                Speed = NumberRange.new(0, 0)
                            }):Emit(1)
                        end
                    end

                    burst()
                    task.delay(0.09, burst)
                    p154:Punch(0.12, 6, 0.4)
                    p154:Sound("Twinkle", 1.25, 0.6)
                    v204.Enabled = false
                    v205.Enabled = false
                    p154:Wait(1.1 - (v172 == v173 and 0.4 or 0.82))
                else
                    v198.Color = ColorSequence.new(v2:Lerp(v172, 0.5))
                end

                n3 = 0.8
                Parent = v171.Beam[1]
                v204 = v171.Beam[2]

                local v217 = v174 + CAST_RIGHT * Parent + v175 * v204 + Vector3.new(0, 15.57, 0)

                Parent = Instance.new("Attachment")
                Parent.Parent = v170

                local v218 = p154:Anchor(v217)
                local Beam = Instance.new("Beam")

                Beam.Attachment0 = Parent
                Beam.Attachment1 = v218
                Beam.Texture = "rbxassetid://10171855090"
                Beam.TextureMode = Enum.TextureMode.Stretch
                Beam.Color = ColorSequence.new(v2:Lerp(v172, 0.35), v172)
                Beam.LightEmission = 1
                Beam.LightInfluence = 0
                Beam.FaceCamera = true
                Beam.Segments = 1
                Beam.Width0 = 1.4
                Beam.Width1 = 36
                Beam.Transparency = NumberSequence.new(0.1)
                Beam.Parent = v218.Parent

                local NumberValue = Instance.new("NumberValue")

                NumberValue.Value = 0.1
                NumberValue.Changed:Connect(function(p168) -- line: 932
                    -- upvalues: Beam (copy)
                    Beam.Transparency = NumberSequence.new(p168)
                end)
                p154:Track(NumberValue)
                task.delay(0.55, function() -- line: 936
                    -- upvalues: NumberValue (copy), TweenService (copy)
                    local t72 = {
                        Value = 1
                    }
                    local Quad = Enum.EasingStyle.Quad
                    local In = Enum.EasingDirection.In

                    TweenService:Create(NumberValue, TweenInfo.new(0.45, Quad or Enum.EasingStyle.Sine, In or Enum.EasingDirection.InOut), t72):Play()
                end)

                local v219 = Vector3.new(-1244, 17.29, 89) - Unit * 7 + v176 * 3.2 + Vector3.new(0, 3.4, 0)

                p154:Shot(function(p169) -- line: 941
                    -- upvalues: t71 (copy), v217 (copy), v219 (copy), TweenService (copy), lerp (copy)
                    local v220 = p169 / 0.22
                    local Exponential = Enum.EasingStyle.Exponential
                    local InOut = Enum.EasingDirection.InOut
                    local Value = TweenService:GetValue(math.clamp(v220, 0, 1), Exponential or Enum.EasingStyle.Sine, InOut or Enum.EasingDirection.InOut)

                    return CFrame.lookAt(v219, t71[1]:Lerp(v217, Value)), (lerp(55, 50, Value))
                end)

                local v221, BlurFx, v222, Out, TweenService2, new, v223

                if p154.BlurFx then
                    p154.BlurFx.Size = 14
                    BlurFx = p154.BlurFx
                    v222 = {
                        Size = 0
                    }
                    v221 = Enum.EasingStyle.Quad
                    Out = Enum.EasingDirection.Out
                    TweenService2 = TweenService
                    new = TweenInfo.new
                    v223 = v221 or Enum.EasingStyle.Sine
                    v178 = false
                else
                    v178 = true
                end

                if not v178 then
                    TweenService2:Create(BlurFx, new(0.32, v223, Out or Enum.EasingDirection.InOut), v222):Play()
                end

                local v224 = p154:Anchor(t71[1], 2)
                local n7 = 3

                local function burst() -- line: 774
                    -- upvalues: p154 (copy), v172 (copy), v224 (copy), n7 (copy), Sequence (copy)
                    if v224.Parent then
                        p154:Emitter(v224, {
                            Texture = "rbxassetid://6967022163",
                            LightEmission = 1,
                            LightInfluence = 0,
                            Color = ColorSequence.new(v172),
                            Size = Sequence({
                                { 0, 0 },
                                { 0.25, n7 },
                                { 1, 0 }
                            }),
                            Rotation = NumberRange.new(0, 360),
                            Lifetime = NumberRange.new(0.3, 0.3),
                            Speed = NumberRange.new(0, 0)
                        }):Emit(1)
                    end
                end

                burst()
                task.delay(0.09, burst)
                p154:Sound("TravelWhoosh", 1, 0.6)
                p154:Sound("Magic_Explosion", 1.1, 0.5)
                p154:Pose(v177.Neck, 0.1, 0, 0, 0.3)
                p154:Wait(0.22)
                BlurFx = v171.Land[1]
                v222 = v171.Land[2]
                v221 = v171.Land[3]

                local v225 = v174 + CAST_RIGHT * BlurFx + v175 * v222 + Vector3.new(0, 1, 0) * (v221 + 15.57)

                v222 = v171.Look[1]
                v221 = v171.Look[2]
                Out = v171.Look[3]

                local v226 = v174 + CAST_RIGHT * v222 + v175 * v221 + Vector3.new(0, 1, 0) * (Out + 15.57)

                p154:Shot(function(p170) -- line: 958
                    -- upvalues: v217 (copy), v219 (copy), v225 (copy), v226 (copy), v171 (copy), TweenService (copy), lerp (copy), ease (copy)
                    local v227 = p170 / 0.75
                    local Exponential = Enum.EasingStyle.Exponential
                    local InOut = Enum.EasingDirection.InOut
                    local Value = TweenService:GetValue(math.clamp(v227, 0, 1), Exponential or Enum.EasingStyle.Sine, InOut or Enum.EasingDirection.InOut)
                    local v230 = v219:Lerp(v225, Value) + Vector3.new(0, 1, 0) * math.sin(Value * 3.141592653589793) * 40

                    return CFrame.lookAt(v230, v217:Lerp(v226, ease(p170 / 0.75))), (lerp(50, v171.LandFov, Value))
                end)

                local BlurFx2, t73, In, TweenService3, new2, v232

                if p154.BlurFx then
                    BlurFx2 = p154.BlurFx
                    t73 = {
                        Size = 10
                    }
                    Out = Enum.EasingStyle.Quad
                    In = Enum.EasingDirection.In
                    TweenService3 = TweenService
                    new2 = TweenInfo.new
                    v232 = Out or Enum.EasingStyle.Sine
                    v178 = false
                else
                    v178 = true
                end

                if not v178 then
                    TweenService3:Create(BlurFx2, new2(0.375, v232, In or Enum.EasingDirection.InOut), t73):Play()
                    task.delay(0.375, function() -- line: 965
                        -- upvalues: p154 (copy), TweenService (copy)
                        if not (p154.BlurFx and p154.BlurFx.Parent) then
                            return
                        end

                        local BlurFx = p154.BlurFx
                        local t74 = {
                            Size = 0
                        }
                        local Quad = Enum.EasingStyle.Quad
                        local Out = Enum.EasingDirection.Out

                        TweenService:Create(BlurFx, TweenInfo.new(0.375, Quad or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut), t74):Play()
                    end)
                end

                p154:Sound("Swoosh", 0.7, 0.55)
                p154:Wait(0.75)
                p154:Emitter(p154:Anchor(v217 + Vector3.new(0, 0.6, 0)).Parent, {
                    Texture = "rbxassetid://10176632695",
                    LightEmission = 1,
                    LightInfluence = 0,
                    Color = ColorSequence.new(v2:Lerp(v172, 0.4)),
                    EmissionDirection = Enum.NormalId.Top,
                    Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                    Size = NumberSequence.new(30, 260),
                    Transparency = Sequence({
                        { 0, 0.2 },
                        { 0.6, 0.55 },
                        { 1, 1 }
                    }),
                    Lifetime = NumberRange.new(1.4, 1.4),
                    Speed = NumberRange.new(0.25, 0.25)
                }):Emit(1)
                p154:Sound("CastImpact", 0.6, 0.7)

                local v234 = BossEvent:Stage(p155.Boss)
                local v235 = v234 and v234.Swim

                if v235 and v171.Skip then
                    v235.T = v171.Skip
                end

                p154:OnStep(function() -- line: 995
                    -- upvalues: p154 (copy), BossEvent (copy), v234 (copy)
                    if v234 then
                        v234.TimeScale = p154.TimeScale
                    end

                    local Kraken = BossEvent.Views.Kraken

                    if Kraken and Kraken ~= v234 and not Kraken.Frozen then
                        Kraken.TimeScale = p154.TimeScale
                    end
                end)
                p154:Track(function() -- line: 1005
                    -- upvalues: BossEvent (copy), v234 (copy)
                    if v234 then
                        v234.TimeScale = nil
                    end

                    local Kraken = BossEvent.Views.Kraken

                    if Kraken then
                        Kraken.TimeScale = nil
                    end
                end)

                local n8 = 0

                p154:OnStep(function(p171) -- line: 1016
                    -- upvalues: n8 (ref)
                    n8 *= math.exp(-p171 / 0.13333333333333333)
                end)

                local v238
                local t75 = {
                    d = p154,
                    W = W,
                    Tint = v172,
                    Head = function() -- Head | line: 1025
                        -- upvalues: v174 (copy), CAST_RIGHT (copy), v175 (copy), v235 (copy)
                        return v235 and v235.Head or v174 + CAST_RIGHT * 0 + v175 * 0 + Vector3.new(0, 15.57, 0)
                    end
                }

                function t75.Forward() -- line: 1028
                    -- upvalues: v234 (copy)
                    local Yaw = v234 and v234.Yaw or 0

                    return (Vector3.new(math.sin(Yaw), 0, (math.cos(Yaw))))
                end

                function t75.Kick() -- line: 1032
                    -- upvalues: n8 (ref)
                    return n8
                end

                function t75.AddKick(p172) -- line: 1035
                    -- upvalues: n8 (ref)
                    n8 = p172
                end

                function t75.Duck(p173) -- line: 1038
                    -- upvalues: v200 (copy), TweenService (copy)
                    if not v200 then
                        return
                    end

                    local v241 = if p173 then 0.2 else 0.6
                    local t76 = {
                        Volume = p173 and 0.04 or 0.2
                    }

                    TweenService:Create(v200, TweenInfo.new(v241, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t76):Play()
                end

                function t75.LookAt(p174) -- line: 1043
                    -- upvalues: v177 (copy)
                    local Unit = ((p174 - v177.Root.Position) * Vector3.new(1, 0, 1)).Unit

                    v177.Model:PivotTo(CFrame.lookAt(v177.Root.Position, v177.Root.Position + Unit))
                end

                function t75.Slow(p175, p176) -- line: 1049
                    -- upvalues: p154 (copy)
                    p154:RampTimeScale(p175, 0.25)
                    p154:Wait(p176 + 0.25)
                    p154:RampTimeScale(1, 0.4)
                end

                function t75.Title() -- line: 1055
                    -- upvalues: p154 (copy), p155 (copy), v166 (copy), v172 (copy), v238 (ref), BossEventConfig (copy)
                    local v242 = if p155.Summoner then string.format("x%d Boss Luck", BossEventConfig.SummonerLuck) else nil

                    v238 = p154:Title(string.upper(v166.DisplayName), v242, v172, {
                        Slam = true
                    })
                    p154:Sound("Swoosh", 0.8, 0.5)
                end

                function t75.HideTitle(p177) -- line: 1060
                    -- upvalues: v238 (ref)
                    if v238 then
                        v238(p177)
                        v238 = nil
                    end
                end

                local function waitFor(p178) -- line: 1069
                    -- upvalues: p155 (copy), BossEvent (copy), v234 (copy), v235 (copy)
                    local elapsed = os.clock()

                    while v235 and BossEvent.Views[p155.Boss] == v234 and v234.State == "Spawning" and v235.T < p178 and os.clock() - elapsed < 8 do
                        task.wait()
                    end
                end

                if v235 then
                    for _, v243 in ipairs(v171) do
                        waitFor(v243.At)

                        if v243.Shot then
                            p154:Shot(v243.Shot(t75))
                        end

                        if v243.Do then
                            v243.Do(t75)
                        end
                    end

                    waitFor(v171.End)
                else
                    t75.Title()
                    p154:Wait(2)
                end

                p154:SetTimeScale(1)
                t75.HideTitle(0.4)
                t75.Duck(false)
                t75.LookAt(t75.Head())

                local Pivot = v177.Model:GetPivot()
                local v244 = -Pivot.LookVector
                local n9 = 0
                local v245

                v245 = p154:OnStep(function(_, p180) -- line: 1102
                    -- upvalues: v177 (copy), Pivot (copy), v244 (copy), n9 (ref), v245 (ref), TweenService (copy)
                    n9 += p180

                    local v246 = n9 / 0.45
                    local Back = Enum.EasingStyle.Back
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(v246, 0, 1), Back or Enum.EasingStyle.Sine, Out or Enum.EasingDirection.InOut)

                    v177.Model:PivotTo(Pivot + v244 * 1.1 * Value)

                    if n9 >= 0.45 then
                        v245()
                    end
                end)
                p154:Shot(function(p181) -- line: 1110
                    -- upvalues: v177 (copy), v244 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p181 / 0.9, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                    local HeadPosition = v177.Head.Position
                    local v248 = HeadPosition - v244 * lerp(5.6, 5.2, Value) + v244:Cross((Vector3.new(0, 1, 0))) * 1.6 + Vector3.new(0, 0.3, 0)

                    return CFrame.lookAt(v248, HeadPosition - Vector3.new(0, 0.4, 0)), 30
                end)
                p154:Pose(v177.Waist, 0.14, 0, 0, 0.3, Enum.EasingStyle.Back)
                p154:Pose(v177.Neck, 0.35, 0, 0, 0.3, Enum.EasingStyle.Back)
                p154:Sound("BubblePop", 1.1, 0.5)
                p154:Wait(0.49500000000000005)
                p154:Pose(v177.Waist, 0, 0, 0, 0.35)
                p154:Pose(v177.Neck, 0.1, 0, 0, 0.3, Enum.EasingStyle.Back)
                p154:Wait(0.405)
                p154:Shot(function(p182) -- line: 1125
                    -- upvalues: v174 (copy), CAST_RIGHT (copy), v175 (copy), t75 (copy), v244 (copy), TweenService (copy), lerp (copy)
                    local Value = TweenService:GetValue(math.clamp(p182 / 1.1, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                    local v250 = Vector3.new(-1244, 17.29, 89) + v244 * lerp(8, 8.8, Value) + v244:Cross((Vector3.new(0, 1, 0))) * 3 + Vector3.new(0, 1, 0) * lerp(3.4, 4.6, Value)

                    return CFrame.lookAt(v250, t75.Head():Lerp(v174 + CAST_RIGHT * 0 + v175 * 0 + Vector3.new(0, 55.57, 0), 0.5)), 50
                end)
                v198.Enabled = false
                v198:Emit(26)

                for _, descendant in ipairs(clone:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        local t77 = {
                            Transparency = 1
                        }
                        local Quad = Enum.EasingStyle.Quad
                        local Back = Enum.EasingDirection.In

                        TweenService:Create(descendant, TweenInfo.new(0.7, Quad or Enum.EasingStyle.Sine, Back or Enum.EasingDirection.InOut), t77):Play()
                    end
                end

                n2 = 9.9
                p154:Sound("Twinkle", 1.2, 0.5)
                p154:Sound("BubblePop", 0.9, 0.45)
                p154:Wait(0.6000000000000001)
                p154:Fade(0, 0.5).Completed:Wait()
            end
        end
    end
end
