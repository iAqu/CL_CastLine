-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local t1 = {
    Bones = {
        Retriever = { "Neck" },
        Wolf = { "Neck" },
        Lion = { "Neck" },
        Gorilla = { "Neck" },
        Elephant = { "Neck" },
        Tiger = { "Neck" },
        Kitsune = { "Neck" },
        Dragon = { "Neck", "joint30", "joint33", "joint7", "joint24", "joint2", "joint19" }
    }
}
local v1 = Color3.fromRGB(120, 60, 255)
local v2 = Color3.fromRGB(255, 70, 180)
local v3 = Color3.fromRGB(150, 215, 255)

local function bump(p1) -- line: 45
    if p1 <= 0 or p1 >= 1 then
        return 0
    end

    return (math.sin(3.141592653589793 * p1))
end

local function plateau(p2, p3, p4) -- line: 53
    return (math.clamp(math.min(p2 / p3, (1 - p2) / p4), 0, 1))
end

local function backOut(p5) -- line: 57
    local v8 = p5 - 1

    return v8 * 2.70158 * v8 * v8 + 1 + v8 * 1.70158 * v8
end

local function flat(p6) -- line: 63
    return (Vector3.new(p6.X, 0, p6.Z))
end

local function homeOf(p7) -- line: 67
    return p7:Home()
end

local function at(p8, p9) -- line: 71
    return (Vector3.new(p8.X, p9, p8.Z))
end

local function emerge(_, _, p12, p13) -- line: 76
    return {
        Name = "Emerge",
        Time = p13,
        Enter = function(p14, p15) -- Enter | line: 80
            p14:Catch()

            if p15 then
                return
            end

            p14:Sound("Bite", 0.8, 1.05)
            p14:Sound("Pop", 0.9, 0.95)

            local Feet, WaterY = p14.Feet, p14.WaterY

            p14:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), p14.K, 0.65)

            local Feet2, WaterY2 = p14.Feet, p14.WaterY

            p14:FX("Bubbles", Vector3.new(Feet2.X, WaterY2, Feet2.Z), p14.K, 6)
        end,
        Update = function(p16, p17, p18) -- Update | line: 89
            -- upvalues: p12 (copy)
            local v9 = math.clamp(p17, 0, 1) - 1
            local v10 = v9 * 2.70158 * v9 * v9 + 1 + v9 * 1.70158 * v9
            local Feet = p16.Feet
            local v11 = p16.WaterY - p12 * (1 - v10)

            p16:Place(Vector3.new(Feet.X, v11, Feet.Z), p18, true)
            p16.PitchGoal = (if p17 <= 0 or p17 >= 1 then 0 else math.sin(3.141592653589793 * p17)) * 0.32
            p16:Bend("Neck", "Pitch", (if p17 <= 0 or p17 >= 1 then 0 else math.sin(3.141592653589793 * p17)) * 0.3141592653589793)
            p16:Gait(0)
        end
    }
end

local function under(_, p20, p21) -- line: 99
    local v16 = nil

    return {
        Name = "Under",
        Time = p21,
        Enter = function(p22) -- Enter | line: 104
            -- upvalues: v16 (ref)
            v16 = p22:Forward()
        end,
        Update = function(p23, p24, p25) -- Update | line: 107
            -- upvalues: p20 (copy), v16 (ref)
            local Feet = p23.Feet
            local v18 = v16
            local v17 = Feet + v18 * (0.6 * p23.K * p25)
            local v19 = p23.WaterY - p20

            p23:Place(Vector3.new(v17.X, v19, v17.Z), p25, true)
            p23.PitchGoal = -0.35 * (1 - p24)
            p23:Gait(0)
        end
    }
end

local function shake(p26, p27) -- line: 115
    return {
        Name = "Shake",
        Time = p26,
        Enter = function(p28, p29) -- Enter | line: 119
            if p29 then
                return
            end

            p28:FX("Shake", p28.Feet + Vector3.new(0, p28.State.Lift, 0), p28.K)
            p28:Sound("Drop", 0.7, 1.2)
        end,
        Update = function(p30, p31) -- Update | line: 125
            -- upvalues: p27 (copy)
            p30.Roll = p27 * math.sin(p31 * 6.283185307179586 * 4.5) * (if p31 <= 0 or p31 >= 1 then 0 else math.sin(3.141592653589793 * p31))
            p30.RollGoal = p30.Roll
            p30.RollHard = true
            p30:Bend("Neck", "Yaw", math.sin(p31 * 6.283185307179586 * 4.5 + 0.6) * 0.35 * (if p31 <= 0 or p31 >= 1 then 0 else math.sin(3.141592653589793 * p31)))
            p30:Gait(0)
        end
    }
end

local function waterStride(p32) -- line: 135
    return function(p33, p34, p35) -- line: 136
        -- upvalues: p32 (copy)
        local v28

        if p35 then
            p33:FX("Ripple", p34, p33.K, p32)
            v28 = p32 >= 0.7
        else
            p33:FX("Dust", p34, p33.K, 0.45)
        end

        if (not p35 or v28) and p35 then
            p33:FX("Kick", p34, -p33:Forward(), p33.K)
        end
    end
end

function t1.Retriever(p36, p37) -- line: 150
    -- upvalues: Smoothstep (copy), homeOf (copy), emerge (copy), under (copy), shake (copy)
    local K, Size = p36.K, p36.Size
    local v29 = p36:Offshore(8 + 3 * K, 6 + 2 * K)
    local v30 = 0.55 * Size
    local t5 = {}

    table.insert(t5, p37.Hold(p36, {
        Name = "Perk",
        Time = 0.55,
        Enter = function(p38, p39) -- Enter | line: 160
            if not p39 then
                p38:Sound("Bright", 0.4, 1.35)
            end
        end,
        Update = function(p40, p41) -- Update | line: 165
            -- upvalues: Size (copy), v29 (copy)
            p40:Face(v29)
            p40.Rise = p40.Rise - 0.05 * Size * (if p41 <= 0 or p41 >= 1 then 0 else math.sin(3.141592653589793 * p41))
            p40:Bend("Neck", "Pitch", (if p41 <= 0 or p41 >= 1 then 0 else math.sin(3.141592653589793 * p41)) * 0.2792526803190927)
        end
    }))

    local Go = p37.Go
    local t7 = {
        Name = "Out",
        Stretch = 0.5,
        Bob = 0.08,
        Stride = 2.4,
        To = v29,
        Speed = math.sqrt(K) * 13
    }
    local n1 = 0.8

    t7.OnStride = function(p42, p43, p44) -- line: 136
        -- upvalues: n1 (copy)
        local v36

        if p44 then
            p42:FX("Ripple", p43, p42.K, n1)
            v36 = n1 >= 0.7
        else
            p42:FX("Dust", p43, p42.K, 0.45)
        end

        if (not p44 or v36) and p44 then
            p42:FX("Kick", p43, -p42:Forward(), p42.K)
        end
    end

    table.insert(t5, Go(p36, t7))

    local Feet

    table.insert(t5, {
        Name = "Sniff",
        Time = 1.3,
        Stretch = 0.7,
        Enter = function(p45) -- Enter | line: 187
            -- upvalues: Feet (ref)
            Feet = p45.Feet
        end,
        Update = function(p46, p47, p48, p49) -- Update | line: 190
            -- upvalues: K (copy), Size (copy), Feet (ref), Smoothstep (copy)
            local v37 = p47 * 6.283185307179586 * 0.85
            local v38 = 0.5 * Size * Smoothstep(p47 / 0.2)
            local v41 = Vector3.new(math.cos(v37) - 1, 0, (math.sin(v37))) * v38
            local Feet2 = p46.Feet
            local v42 = Feet + v41
            local WaterY = p46.WaterY

            p46:Place(Vector3.new(v42.X, WaterY, v42.Z), p48)

            local v43 = p46.Feet - Feet2
            local v44 = Vector3.new(v43.X, 0, v43.Z)

            if v44.Magnitude > 0.001 then
                p46:Face(p46.Feet + v44)
            end

            p46:Gait(if p48 > 0 then v44.Magnitude / p48 else 0, 0.8)
            p46:Bend("Neck", "Pitch", math.clamp(math.min(p47 / 0.15, (1 - p47) / 0.15), 0, 1) * -0.4188790204786391)
            p46.PitchGoal = -0.08

            if not (math.floor(p49 / 0.45) > math.floor((p49 - p48) / 0.45)) then
                return
            end

            local Position = p46:MouthFrame().Position
            local WaterY2 = p46.WaterY

            p46:FX("Bubbles", Vector3.new(Position.X, WaterY2, Position.Z), K, 3)

            local WaterY3 = p46.WaterY

            p46:FX("Ripple", Vector3.new(Position.X, WaterY3, Position.Z), K, 0.35)
        end
    })
    table.insert(t5, p37.Hold(p36, {
        Name = "Crouch",
        Time = 0.35,
        Update = function(p50, p51) -- Update | line: 213
            -- upvalues: Size (copy), Smoothstep (copy)
            p50.Rise -= 0.1 * Size * Smoothstep(p51)
            p50.PitchGoal = -0.18 * Smoothstep(p51)
            p50:Bend("Neck", "Pitch", -0.17453292519943295)
        end
    }))
    table.insert(t5, p37.Leap(p36, {
        Name = "Pounce",
        Time = 0.75,
        NoseDive = true,
        To = function(p52) -- To | line: 221
            -- upvalues: Size (copy), v30 (copy)
            local v51 = p52.Feet + p52:Forward() * (1.1 * Size)
            local v52 = p52.WaterY - v30

            return (Vector3.new(v51.X, v52, v51.Z))
        end,
        Height = 1.1 * Size,
        OnTakeoff = function(p53) -- OnTakeoff | line: 227
            -- upvalues: K (copy)
            p53:FX("Ripple", p53.Feet, K, 1)
            p53:Sound("Swoosh", 0.5, 1.25)
        end,
        OnLand = function(p54) -- OnLand | line: 231
            -- upvalues: K (copy)
            local Feet, WaterY = p54.Feet, p54.WaterY

            p54:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 1.2)
            p54:Sound("Splash", 0.9, 1.1)
        end
    }))
    table.insert(t5, (under(p36, v30, 0.4)))
    table.insert(t5, (emerge(p36, p37, v30, 0.5)))
    table.insert(t5, p37.Hold(p36, {
        Name = "Proud",
        Time = 0.45,
        Stretch = 0.4,
        Update = function(p55, p56) -- Update | line: 242
            -- upvalues: Size (copy), homeOf (copy)
            local Feet, WaterY = p55.Feet, p55.WaterY

            p55:Place(Vector3.new(Feet.X, WaterY, Feet.Z), 0)
            p55.Rise = p55.Rise + 0.28 * Size * (if p56 <= 0 or p56 >= 1 then 0 else math.sin(3.141592653589793 * p56))
            p55.RollGoal = math.sin(p56 * 6.283185307179586 * 2) * 0.12
            p55:Face(homeOf(p55))
        end
    }))

    local Go2 = p37.Go
    local t12 = {
        Name = "Back",
        Stretch = 0.7,
        Bob = 0.08,
        Stride = 2.4,
        To = homeOf,
        Speed = math.sqrt(K) * 13
    }
    local n2 = 0.8

    t12.OnStride = function(p57, p58, p59) -- line: 136
        -- upvalues: n2 (copy)
        local v59

        if p59 then
            p57:FX("Ripple", p58, p57.K, n2)
            v59 = n2 >= 0.7
        else
            p57:FX("Dust", p58, p57.K, 0.45)
        end

        if (not p59 or v59) and p59 then
            p57:FX("Kick", p58, -p57:Forward(), p57.K)
        end
    end

    table.insert(t5, Go2(p36, t12))
    table.insert(t5, (shake(0.7, 0.3)))
    table.insert(t5, p37.Deliver(p36))

    return t5
end

function t1.Wolf(p60, p61) -- line: 263
    -- upvalues: Smoothstep (copy), homeOf (copy), emerge (copy), under (copy), shake (copy)
    local K, Size = p60.K, p60.Size
    local v61 = p60:Offshore(9 + 3 * K, 7 + 2 * K)
    local v62 = 0.6 * Size
    local t13 = {}

    table.insert(t13, p61.Hold(p60, {
        Name = "Lower",
        Time = 0.5,
        Update = function(p62, p63) -- Update | line: 273
            -- upvalues: Size (copy), v61 (copy), Smoothstep (copy)
            p62:Face(v61)
            p62.Rise -= 0.09 * Size * Smoothstep(p63 / 0.6)
            p62:Bend("Neck", "Pitch", -0.20943951023931956 * Smoothstep(p63 / 0.6))
        end
    }))

    local Go = p61.Go
    local t15 = {
        Name = "Sneak",
        Stretch = 0.5,
        Low = 0.09,
        Bob = 0.02,
        Stride = 2,
        RateScale = 0.8,
        Pitch = -0.05,
        To = v61,
        Speed = math.sqrt(K) * 7,
        Curve = p60.Rng:NextNumber(-1, 1) * 3 * K
    }
    local n3 = 0.35

    t15.OnStride = function(p64, p65, p66) -- line: 136
        -- upvalues: n3 (copy)
        local v63

        if p66 then
            p64:FX("Ripple", p65, p64.K, n3)
            v63 = n3 >= 0.7
        else
            p64:FX("Dust", p65, p64.K, 0.45)
        end

        if (not p66 or v63) and p66 then
            p64:FX("Kick", p65, -p64:Forward(), p64.K)
        end
    end

    function t15.Each(p67) -- line: 291
        p67:Bend("Neck", "Pitch", -0.20943951023931956)
    end

    table.insert(t13, Go(p60, t15))
    table.insert(t13, p61.Hold(p60, {
        Name = "Howl",
        Time = 1.3,
        Stretch = 0.6,
        Enter = function(p68, p69) -- Enter | line: 299
            if not p69 then
                p68:Sound("Shimmer", 0.35, 0.55)
            end
        end,
        Update = function(p70, p71, p72, p73) -- Update | line: 304
            -- upvalues: K (copy), Size (copy)
            local v67 = math.clamp(math.min(p71 / 0.25, (1 - p71) / 0.2), 0, 1)

            p70.PitchGoal = v67 * 0.38
            p70.Rise += 0.08 * Size * v67
            p70:Bend("Neck", "Pitch", v67 * 0.5585053606381855)

            if math.floor(p73 / 0.4) > math.floor((p73 - p72) / 0.4) and p71 > 0.2 and p71 < 0.85 then
                local v71 = p70:MouthFrame()

                p70:FX("Puff", v71.Position, v71.LookVector + Vector3.new(0, 1.4, 0), K * 0.8)
            end
        end
    }))
    table.insert(t13, p61.Leap(p60, {
        Name = "Pounce",
        Time = 1,
        Spin = 6.283185307179586,
        NoseDive = true,
        To = function(p74) -- To | line: 317
            -- upvalues: Size (copy), v62 (copy)
            local v72 = p74.Feet + p74:Forward() * (1.6 * Size)
            local v73 = p74.WaterY - v62

            return (Vector3.new(v72.X, v73, v72.Z))
        end,
        Height = 2.2 * Size,
        OnTakeoff = function(p75) -- OnTakeoff | line: 324
            -- upvalues: K (copy)
            p75:FX("Splash", p75.Feet, K, 0.55)
            p75:Sound("Swoosh", 0.6, 0.95)
        end,
        OnLand = function(p76) -- OnLand | line: 328
            -- upvalues: K (copy)
            local Feet, WaterY = p76.Feet, p76.WaterY

            p76:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 1.4)
            p76:Sound("Splash", 1, 1)
        end
    }))
    table.insert(t13, (under(p60, v62, 0.35)))
    table.insert(t13, (emerge(p60, p61, v62, 0.5)))

    local Go2 = p61.Go
    local t18 = {
        Name = "Sprint",
        Stretch = 0.5,
        Bob = 0.06,
        Stride = 2.8,
        RateScale = 1.15,
        To = homeOf,
        Speed = math.sqrt(K) * 19
    }
    local n4 = 1

    t18.OnStride = function(p77, p78, p79) -- line: 136
        -- upvalues: n4 (copy)
        local v76

        if p79 then
            p77:FX("Ripple", p78, p77.K, n4)
            v76 = n4 >= 0.7
        else
            p77:FX("Dust", p78, p77.K, 0.45)
        end

        if (not p79 or v76) and p79 then
            p77:FX("Kick", p78, -p77:Forward(), p77.K)
        end
    end

    table.insert(t13, Go2(p60, t18))
    table.insert(t13, (shake(0.6, 0.26)))
    table.insert(t13, p61.Deliver(p60))

    return t13
end

function t1.Lion(p80, p81) -- line: 350
    -- upvalues: Smoothstep (copy), v3 (copy), homeOf (copy), shake (copy)
    local K, Size = p80.K, p80.Size
    local v78 = p80.Shore - p80.Axis * (0.25 * Size)
    local v79 = p80.Edge + p80.Axis * (1.1 * Size)
    local v80 = p80.WaterY - 0.35 * Size
    local v81 = Vector3.new(v79.X, v80, v79.Z)
    local t19 = {}
    local Go = p81.Go
    local t20 = {
        Name = "Prowl",
        Stretch = 0.3,
        Ease = "InOut",
        Bob = 0.03,
        Stride = 2.6,
        RateScale = 0.9,
        To = v78,
        Speed = math.sqrt(K) * 8
    }
    local n5 = 0.6

    t20.OnStride = function(p82, p83, p84) -- line: 136
        -- upvalues: n5 (copy)
        local v82

        if p84 then
            p82:FX("Ripple", p83, p82.K, n5)
            v82 = n5 >= 0.7
        else
            p82:FX("Dust", p83, p82.K, 0.45)
        end

        if (not p84 or v82) and p84 then
            p82:FX("Kick", p83, -p82:Forward(), p82.K)
        end
    end

    function t20.Each(p85) -- line: 367
        p85:Bend("Neck", "Pitch", 0.15707963267948966)
    end

    table.insert(t19, Go(p80, t20))

    local t21 = {}

    table.insert(t19, p81.Hold(p80, {
        Name = "Stalk",
        Time = 1.8,
        Stretch = 1,
        At = v78,
        Enter = function(p86) -- Enter | line: 378
            -- upvalues: K (copy), Size (copy), t21 (copy)
            local v83 = p86.Rng:NextNumber(-1, 1) * 5 * K
            local v84 = p86.Edge + p86.Axis * (11 * K) + p86.Right * v83
            local WaterY = p86.WaterY

            t21.From = Vector3.new(v84.X, WaterY, v84.Z)

            local v85 = p86.Edge + p86.Axis * (1.2 * Size)
            local WaterY2 = p86.WaterY

            t21.To = Vector3.new(v85.X, WaterY2, v85.Z)
        end,
        Update = function(p87, p88, p89, p90) -- Update | line: 383
            -- upvalues: K (copy), Size (copy), t21 (copy), Smoothstep (copy)
            local v89 = math.clamp(math.min(p88 / 0.2, (1 - p88) / 0.08), 0, 1)

            p87:Face(t21.To)
            p87.Rise -= 0.12 * Size * v89
            p87.PitchGoal = v89 * -0.07
            p87:Bend("Neck", "Pitch", v89 * -0.2792526803190927)
            p87:Bend("Neck", "Yaw", math.sin(p90 * 1.7) * 0.17453292519943295 * v89)

            if t21.From then
                if not (math.floor(p90 / 0.28) > math.floor((p90 - p89) / 0.28) and p88 > 0.12) then
                    return
                end

                local v94 = t21.From:Lerp(t21.To, Smoothstep(p88))

                p87:FX("Ripple", v94, K * 0.8, 0.45)
                p87:FX("Bubbles", v94, K * 0.7, 2)
            end
        end
    }))
    table.insert(t19, p81.Leap(p80, {
        Name = "Pounce",
        Time = 0.6,
        NoseDive = true,
        To = v81,
        Height = 0.8 * Size,
        OnTakeoff = function(p91) -- OnTakeoff | line: 403
            -- upvalues: K (copy)
            p91:FX("Dust", p91.Feet, K, 0.9)
            p91:Sound("Swoosh", 0.55, 1.1)
        end,
        OnLand = function(p92) -- OnLand | line: 407
            -- upvalues: K (copy), v3 (copy)
            local v95 = p92:MouthFrame()
            local Feet, WaterY = p92.Feet, p92.WaterY

            p92:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 1.15)
            p92:FX("Slash", CFrame.lookAt(v95.Position, v95.Position + p92:Forward()), K, v3, 3)
            p92:Sound("Splash", 0.9, 1.05)
        end
    }))
    table.insert(t19, {
        Name = "Bite",
        Time = 0.55,
        Enter = function(p93, p94) -- Enter | line: 417
            -- upvalues: K (copy)
            p93:Catch()

            if p94 then
                return
            end

            p93:Sound("Bite", 0.8, 0.95)

            local Position = p93:MouthFrame().Position
            local WaterY = p93.WaterY

            p93:FX("Splash", Vector3.new(Position.X, WaterY, Position.Z), K, 0.5)
        end,
        Update = function(p95, p96) -- Update | line: 424
            p95:Bend("Neck", "Yaw", math.sin(p96 * 6.283185307179586 * 3) * 0.4 * (if p96 <= 0 or p96 >= 1 then 0 else math.sin(3.141592653589793 * p96)))
            p95:Bend("Neck", "Pitch", (if p96 <= 0 or p96 >= 1 then 0 else math.sin(3.141592653589793 * p96)) * 0.20943951023931956)
            p95:Gait(0)
        end
    })
    table.insert(t19, p81.Hold(p80, {
        Name = "Turn",
        Time = 0.45,
        Update = function(p97) -- Update | line: 433
            -- upvalues: v78 (copy)
            p97.TurnRate = 9
            p97:Face(v78)
        end,
        Exit = function(p98) -- Exit | line: 437
            p98.TurnRate = p98.Fishing.Config.PetConfig.Follow.TurnSpeed
        end
    }))
    table.insert(t19, p81.Leap(p80, {
        Name = "Climb",
        Time = 0.55,
        NoseDive = true,
        PitchGain = 0.5,
        To = function(_) -- To | line: 443
            -- upvalues: p80 (copy)
            return p80.Shore
        end,
        Height = 0.7 * Size,
        OnTakeoff = function(p100) -- OnTakeoff | line: 450
            -- upvalues: K (copy)
            local Feet, WaterY = p100.Feet, p100.WaterY

            p100:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 0.6)
        end,
        OnLand = function(p101) -- OnLand | line: 453
            -- upvalues: K (copy)
            p101:FX("Dust", p101.Feet, K, 0.8)
        end
    }))
    table.insert(t19, (shake(0.6, 0.22)))

    local Go2 = p81.Go
    local t27 = {
        Name = "Strut",
        Stretch = 0.6,
        Bob = 0.03,
        Stride = 2.6,
        RateScale = 0.9,
        To = homeOf,
        Speed = math.sqrt(K) * 8.5
    }
    local n6 = 0.6

    t27.OnStride = function(p102, p103, p104) -- line: 136
        -- upvalues: n6 (copy)
        local v103

        if p104 then
            p102:FX("Ripple", p103, p102.K, n6)
            v103 = n6 >= 0.7
        else
            p102:FX("Dust", p103, p102.K, 0.45)
        end

        if (not p104 or v103) and p104 then
            p102:FX("Kick", p103, -p102:Forward(), p102.K)
        end
    end

    function t27.Each(p105) -- line: 467
        p105:Bend("Neck", "Pitch", 0.20943951023931956)
    end

    table.insert(t19, Go2(p80, t27))
    table.insert(t19, p81.Deliver(p80, {
        Pitch = 0.15
    }))

    return t19
end

function t1.Gorilla(p106, p107) -- line: 475
    -- upvalues: homeOf (copy)
    local K, Size = p106.K, p106.Size
    local v104 = p106.Edge + p106.Axis * (1.1 * Size)
    local WaterY = p106.WaterY
    local v105 = Vector3.new(v104.X, WaterY, v104.Z)
    local t29 = {}

    local function v106(p108, p109, p110) -- line: 481
        -- upvalues: K (copy)
        if p110 then
            p108:FX("Ripple", p109, K, 0.8)
        else
            p108:FX("Dust", p109, K, 0.7)
            p108:Sound("Thud", 0.12, 2.1, p109)
        end
    end

    table.insert(t29, p107.Go(p106, {
        Name = "Knuckle",
        Stretch = 0.3,
        Bob = 0.05,
        Stride = 2.6,
        RateScale = 0.9,
        To = p106.Edge,
        Speed = math.sqrt(K) * 8.5,
        OnStride = v106
    }))
    table.insert(t29, p107.Go(p106, {
        Name = "Wade",
        Wade = 0.3,
        Bob = 0.03,
        Stride = 2.2,
        RateScale = 0.8,
        To = v105,
        Speed = math.sqrt(K) * 5,
        OnStride = v106
    }))
    table.insert(t29, p107.Hold(p106, {
        Name = "ChestBeat",
        Time = 1.2,
        Stretch = 0.6,
        Update = function(p111, p112, p113, p114) -- Update | line: 514
            -- upvalues: K (copy), Size (copy)
            local v110 = math.clamp(math.min(p112 / 0.2, (1 - p112) / 0.15), 0, 1)

            p111.PitchGoal = v110 * 0.3
            p111.Rise += 0.1 * Size * v110
            p111.Roll = math.sin(p114 * 6.283185307179586 * 5) * 0.09 * v110
            p111.RollGoal = p111.Roll
            p111.RollHard = true
            p111:Bend("Neck", "Pitch", v110 * 0.3141592653589793)

            local v113 = math.floor(p114 / 0.22)

            if v110 > 0.6 and math.floor((p114 - p113) / 0.22) < v113 then
                p111:Sound("Thud", 0.3, 1.7)

                local Feet, WaterY = p111.Feet, p111.WaterY

                p111:FX("Ripple", Vector3.new(Feet.X, WaterY, Feet.Z), K, 0.9)
            end
        end
    }))

    local v115 = nil

    table.insert(t29, p107.Leap(p106, {
        Name = "Slam",
        Time = 0.8,
        AnimRate = 0.4,
        To = function(p115) -- To | line: 532
            return p115.Feet
        end,
        Height = 1.5 * Size,
        Each = function(p116, p117) -- Each | line: 538
            if p117 < 0.5 then
                p116.PitchGoal = 0.2 * (1 - p117 * 2)
            else
                p116.PitchGoal = -0.35 * (p117 - 0.5) * 2
            end

            p116.PitchHard = false
        end,
        OnLand = function(p118) -- OnLand | line: 542
            -- upvalues: K (copy), Size (copy), v115 (ref)
            local v116 = p118.Feet + p118:Forward() * (1.2 * Size)
            local WaterY = p118.WaterY

            v115 = Vector3.new(v116.X, WaterY, v116.Z)
            p118:FX("Geyser", v115, K)

            local Feet, WaterY2 = p118.Feet, p118.WaterY

            p118:FX("Splash", Vector3.new(Feet.X, WaterY2, Feet.Z), K, 1.4)
            p118:Sound("Thud", 0.9, 1)
            p118:Sound("Splash", 1, 0.85)
        end
    }))

    local v118 = p106.Rng:NextNumber(5, 9)

    table.insert(t29, {
        Name = "Catch",
        Time = 1.1,
        Stretch = 0.4,
        Enter = function(p119) -- Enter | line: 555
            -- upvalues: Size (copy), v115 (ref)
            local v119 = v115

            if not v119 then
                local v120 = p119.Feet + p119:Forward() * (1.2 * Size)
                local WaterY = p119.WaterY

                v119 = Vector3.new(v120.X, WaterY, v120.Z)
            end

            v115 = v119
        end,
        Update = function(p120, p121, _) -- Update | line: 558
            -- upvalues: Size (copy), v115 (ref), v118 (copy)
            local Position = p120:MouthFrame().Position
            local v121 = v115
            local v123 = v121 + Vector3.new(0, 3.4 * Size, 0)
            local v124 = 1 - p121
            local v126 = v115
            local v129 = v126 * (v124 * v124) + ((v123 + Position) / 2 + Vector3.new(0, 1.2 * Size, 0)) * (2 * v124 * p121) + Position * (p121 * p121)

            p120:FreeFish(CFrame.new(v129) * CFrame.Angles(v118 * p121 * 2, v118 * p121, 0))
            p120:Bend("Neck", "Pitch", 0.6283185307179586 * (1 - p121))
            p120.PitchGoal = 0.22 * (1 - p121)
            p120:Gait(0)
        end,
        Exit = function(p123, p124) -- Exit | line: 568
            p123:Catch()

            if not p124 then
                p123:Sound("Bite", 0.8, 0.85)
                p123:Sound("Bright", 0.5, 1.1)
            end
        end
    })
    table.insert(t29, p107.Go(p106, {
        Name = "WadeBack",
        Wade = 0.3,
        Bob = 0.03,
        Stride = 2.2,
        RateScale = 0.8,
        To = function(_) -- To | line: 578
            -- upvalues: p106 (copy)
            return p106.Shore
        end,
        Speed = math.sqrt(K) * 5,
        OnStride = v106
    }))
    table.insert(t29, p107.Go(p106, {
        Name = "Home",
        Stretch = 0.6,
        Bob = 0.05,
        Stride = 2.6,
        RateScale = 0.9,
        To = homeOf,
        Speed = math.sqrt(K) * 8.5,
        OnStride = v106
    }))
    table.insert(t29, p107.Deliver(p106, {
        Hop = 0.08
    }))

    return t29
end

function t1.Elephant(p126, p127) -- line: 602
    -- upvalues: homeOf (copy)
    local K, Size = p126.K, p126.Size
    local v130 = p126.Shore - p126.Axis * (0.15 * Size)
    local v131
    local v132 = nil
    local t38 = {}

    local function v133(p128, p129, p130) -- line: 608
        -- upvalues: K (copy)
        if p130 then
            p128:FX("Ripple", p129, K, 0.9)
        else
            p128:FX("Dust", p129, K, 0.9)
            p128:Sound("Thud", 0.15, 2, p129)
        end
    end

    table.insert(t38, p127.Go(p126, {
        Name = "Lumber",
        Stretch = 0.3,
        Bob = 0.035,
        Stride = 3,
        RateScale = 0.85,
        To = v130,
        Speed = math.sqrt(K) * 6.5,
        OnStride = v133
    }))
    table.insert(t38, p127.Hold(p126, {
        Name = "Dip",
        Time = 0.9,
        At = v130,
        Update = function(p131, p132, p133, p134) -- Update | line: 631
            -- upvalues: K (copy)
            local v137 = math.clamp(math.min(p132 / 0.35, (1 - p132) / 0.2), 0, 1)

            p131:Face(p131.Feet + p131.Axis)
            p131.PitchGoal = v137 * -0.12
            p131:Bend("Neck", "Pitch", v137 * -0.4537856055185257)

            if not (v137 > 0.8) or not (math.floor(p134 / 0.2) > math.floor((p134 - p133) / 0.2)) then
                return
            end

            local Position = p131:MouthFrame().Position
            local WaterY = p131.WaterY

            p131:FX("Bubbles", Vector3.new(Position.X, WaterY, Position.Z), K, 3)
        end
    }))
    table.insert(t38, p127.Hold(p126, {
        Name = "Spray",
        Time = 1.4,
        Stretch = 0.4,
        Enter = function(p135, p136) -- Enter | line: 645
            -- upvalues: K (copy), v131 (ref)
            if p136 then
                return
            end

            v131 = p135:Keep("Spray", K)
            p135:Sound("Splash", 0.45, 1.5)
            p135:Sound("Pop", 0.5, 0.7)
        end,
        Update = function(p137, p138) -- Update | line: 652
            -- upvalues: v131 (ref)
            local v144 = math.clamp(math.min(p138 / 0.25, (1 - p138) / 0.15), 0, 1)

            p137.PitchGoal = v144 * 0.09
            p137:Bend("Neck", "Pitch", v144 * 0.5235987755982988)

            if not v131 then
                return
            end

            local v145 = p137:MouthFrame()
            local v146 = p137:Forward() * 0.7880107536067219 + Vector3.new(0, 0.6156615, 0)

            v131.Move(v145.Position, v146)

            if not (p138 > 0.88) then
                return
            end

            p137:Drop(v131)
            v131 = nil
        end,
        Exit = function(p139, p140) -- Exit | line: 666
            -- upvalues: K (copy), Size (copy), v131 (ref), v132 (ref)
            if v131 then
                p139:Drop(v131)
                v131 = nil
            end

            local v149 = p139:MouthFrame().Position + p139:Forward() * (5.5 * Size)
            local WaterY = p139.WaterY

            v132 = Vector3.new(v149.X, WaterY, v149.Z)

            if p140 then
                return
            end

            local v150 = v132

            p139:FX("Geyser", v150, K * 0.9)
            p139:Sound("Splash", 0.8, 0.9, v132)
        end
    }))

    local v152 = p126.Rng:NextNumber(4, 7)

    table.insert(t38, {
        Name = "FishFlight",
        Time = 1.1,
        Stretch = 0.4,
        Update = function(p141, p142, _) -- Update | line: 683
            -- upvalues: Size (copy), v132 (ref), v152 (copy)
            local v153 = v132

            if not v153 then
                local v154 = p141.Feet + p141:Forward() * (6 * Size)
                local WaterY = p141.WaterY

                v153 = Vector3.new(v154.X, WaterY, v154.Z)
            end

            v132 = v153

            local Position = p141:MouthFrame().Position
            local v157 = (v132 + Position) / 2 + Vector3.new(0, 2.6 * Size, 0)
            local v158 = 1 - p142
            local v160 = v132
            local v159 = v160 * (v158 * v158) + v157 * (2 * v158 * p142) + Position * (p142 * p142)

            p141:FreeFish(CFrame.new(v159) * CFrame.Angles(v152 * p142, v152 * p142 * 0.5, 0))
            p141:Bend("Neck", "Pitch", 0.3490658503988659 * (1 - p142) + 0.13962634015954636)
            p141.PitchGoal = 0.05
            p141:Gait(0)
        end,
        Exit = function(p144, p145) -- Exit | line: 694
            p144:Catch()

            if not p145 then
                p144:Sound("Bite", 0.7, 0.8)
            end
        end
    })
    table.insert(t38, p127.Hold(p126, {
        Name = "Trumpet",
        Time = 0.6,
        Enter = function(p146, p147) -- Enter | line: 704
            -- upvalues: K (copy)
            if p147 then
                return
            end

            p146:FX("Puff", p146:MouthFrame().Position, Vector3.new(0, 1, 0) + p146:Forward() * 0.3, K)
            p146:Sound("Bright", 0.6, 0.8)
        end,
        Update = function(p148, p149) -- Update | line: 711
            p148.PitchGoal = (if p149 <= 0 or p149 >= 1 then 0 else math.sin(3.141592653589793 * p149)) * 0.16
            p148:Bend("Neck", "Pitch", (if p149 <= 0 or p149 >= 1 then 0 else math.sin(3.141592653589793 * p149)) * 0.5934119456780721)
        end
    }))
    table.insert(t38, p127.Go(p126, {
        Name = "Home",
        Stretch = 0.6,
        Bob = 0.035,
        Stride = 3,
        RateScale = 0.85,
        To = homeOf,
        Speed = math.sqrt(K) * 6.5,
        OnStride = v133
    }))
    table.insert(t38, p127.Deliver(p126, {
        Hop = 0.05
    }))

    return t38
end

function t1.Tiger(p150, p151) -- line: 730
    -- upvalues: Smoothstep (copy), v3 (copy), homeOf (copy)
    local K, Size = p150.K, p150.Size
    local v165 = p150:Offshore(11 + 3 * K, 9 + 2 * K)
    local v166
    local t46 = {}

    local function moveWake(p152) -- line: 736
        -- upvalues: v166 (ref)
        if v166 then
            if p152.OnWater then
                v166.Move(p152.Feet, -p152:Forward())
            else
                v166.Move(p152.Feet - Vector3.new(0, 400, 0))
            end
        end
    end

    table.insert(t46, p151.Hold(p150, {
        Name = "Crouch",
        Time = 0.45,
        Update = function(p153, p154) -- Update | line: 749
            -- upvalues: Size (copy), v165 (copy), Smoothstep (copy)
            local v167 = Smoothstep(p154 / 0.7)

            p153:Face(v165)
            p153.Rise -= 0.12 * Size * v167
            p153.PitchGoal = -0.12 * v167
            p153:Bend("Neck", "Pitch", -0.17453292519943295 * v167)
        end,
        Exit = function(p155, p156) -- Exit | line: 756
            -- upvalues: K (copy)
            if p156 then
                return
            end

            p155:Sound("Swoosh", 0.6, 0.85)
            p155:FX("Dust", p155.Feet, K, 1)
        end
    }))

    local Go = p151.Go
    local t48 = {
        Name = "Dash",
        MinTime = 0.6,
        Ease = "InOut",
        Bank = 0.22,
        Stride = 3,
        RateScale = 1.25,
        Pitch = -0.04,
        To = v165,
        Speed = math.sqrt(K) * 25,
        Curve = (p150.Rng:NextNumber() < 0.5 and -1 or 1) * 5 * K
    }
    local n7 = 0.9

    t48.OnStride = function(p157, p158, p159) -- line: 136
        -- upvalues: n7 (copy)
        local v168

        if p159 then
            p157:FX("Ripple", p158, p157.K, n7)
            v168 = n7 >= 0.7
        else
            p157:FX("Dust", p158, p157.K, 0.45)
        end

        if (not p159 or v168) and p159 then
            p157:FX("Kick", p158, -p157:Forward(), p157.K)
        end
    end

    function t48.Enter(p160, p161) -- line: 775
        -- upvalues: K (copy), v166 (ref)
        if not p161 then
            v166 = p160:Keep("Wake", K)
        end
    end

    t48.Each = moveWake
    table.insert(t46, Go(p150, t48))

    local Feet = nil
    local v169

    table.insert(t46, {
        Name = "Lunge",
        Time = 0.5,
        Enter = function(p162) -- Enter | line: 786
            -- upvalues: v166 (ref), Feet (ref), v169 (ref)
            if v166 then
                p162:Drop(v166)
                v166 = nil
            end

            Feet = p162.Feet
            v169 = nil
        end,
        Update = function(p163, p164, p165) -- Update | line: 794
            -- upvalues: K (copy), Size (copy), Feet (ref), v169 (ref), v3 (copy)
            local v171 = p163:Forward()
            local Feet2 = Feet
            local v172 = Feet2 + v171 * (0.9 * Size * (1 - (1 - p164) ^ 3))
            local WaterY = p163.WaterY

            p163:Place(Vector3.new(v172.X, WaterY, v172.Z), p165, true)
            p163.PitchGoal = (if p164 <= 0 or p164 >= 1 then 0 else math.sin(3.141592653589793 * p164)) * -0.25
            p163:Bend("Neck", "Pitch", (if p164 <= 0 or p164 >= 1 then 0 else math.sin(3.141592653589793 * p164)) * -0.3839724354387525)
            p163:Gait(0)

            if not v169 and p164 >= 0.4 then
                local v177 = p163:MouthFrame()
                local v178 = v177.Position + v171 * (0.7 * Size)
                local WaterY = p163.WaterY

                v169 = Vector3.new(v178.X, WaterY, v178.Z)
                p163:FX("Slash", CFrame.lookAt(v177.Position, v177.Position + v171), K, v3, 1)
                p163:FX("Splash", v169, K, 0.8)
                p163:Sound("Swoosh", 0.7, 1.4)
                p163:Sound("Splash", 0.6, 1.25)
            end

            if not v169 then
                return
            end

            local v180 = (p164 - 0.4) / 0.6
            local new = CFrame.new
            local v181 = v169

            p163:FreeFish(new(v181 + Vector3.new(0, 1.2 * Size * math.sin(v180 * 3.141592653589793 / 2), 0)) * CFrame.Angles(0, v180 * 4, v180 * 3))
        end
    })

    local v185 = false

    table.insert(t46, p151.Leap(p150, {
        Name = "Snap",
        Time = 0.5,
        NoseDive = true,
        PitchGain = 0.6,
        To = function(p166) -- To | line: 817
            -- upvalues: Size (copy)
            local v186 = p166.Feet + p166:Forward() * (0.7 * Size)
            local WaterY = p166.WaterY

            return (Vector3.new(v186.X, WaterY, v186.Z))
        end,
        Height = 0.95 * Size,
        Each = function(p167, p168) -- Each | line: 824
            -- upvalues: Size (copy), v169 (ref), v185 (ref), Smoothstep (copy)
            if not v185 and v169 and p168 < 0.5 then
                local Position = p167:MouthFrame().Position
                local v187 = v169
                local v189 = v187 + Vector3.new(0, 1.2 * Size, 0)

                p167:FreeFish(CFrame.new(v189:Lerp(Position, Smoothstep(p168 / 0.5))) * CFrame.Angles(0, p168 * 8, p168 * 6))
            else
                if v185 then
                    return
                end

                v185 = true
                p167:Catch()
                p167:Sound("Bite", 0.85, 1.1)
            end
        end,
        OnTakeoff = function(_) -- OnTakeoff | line: 835
            -- upvalues: v185 (ref)
            v185 = false
        end,
        OnLand = function(p170) -- OnLand | line: 838
            -- upvalues: K (copy), v185 (ref)
            if not v185 then
                v185 = true
                p170:Catch()
            end

            local Feet, WaterY = p170.Feet, p170.WaterY

            p170:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 0.75)
            p170:Sound("Pop", 0.7, 1.1)
        end
    }))

    local v190

    table.insert(t46, {
        Name = "Skid",
        Time = 0.55,
        Enter = function(p171, p172) -- Enter | line: 851
            -- upvalues: K (copy), v190 (ref)
            p171:Catch()
            v190 = p171:Forward() * (math.sqrt(K) * 6)

            if not p172 then
                p171:Sound("Splash", 0.5, 1.5)
            end
        end,
        Update = function(p173, p174, p175, p176) -- Update | line: 858
            -- upvalues: K (copy), v190 (ref), homeOf (copy)
            local v191 = v190

            v190 = v191 * math.exp(-5 * p175)

            local v193 = p173.Feet + v190 * p175
            local WaterY = p173.WaterY

            p173:Place(Vector3.new(v193.X, WaterY, v193.Z), p175, true)
            p173.TurnRate = 13
            p173:Face(homeOf(p173))
            p173.Roll = (if p174 <= 0 or p174 >= 1 then 0 else math.sin(3.141592653589793 * p174)) * -0.3
            p173.RollGoal = p173.Roll
            p173.RollHard = true
            p173:Gait(v190.Magnitude, 1.4)

            if not (math.floor(p176 / 0.1) > math.floor((p176 - p175) / 0.1)) then
                return
            end

            local v199 = p173:Forward():Cross((Vector3.new(0, 1, 0)))

            p173:FX("Kick", p173.Feet, v199 * (p173.Roll < 0 and 1 or -1), K * 1.2)
            p173:FX("Ripple", p173.Feet, K, 0.7)
        end,
        Exit = function(p177) -- Exit | line: 873
            p177.TurnRate = p177.Fishing.Config.PetConfig.Follow.TurnSpeed
        end
    })

    local Go2 = p151.Go
    local t52 = {
        Name = "DashBack",
        Stretch = 0.5,
        Bank = 0.22,
        Stride = 3,
        RateScale = 1.2,
        To = homeOf,
        Speed = math.sqrt(K) * 23
    }
    local n8 = 0.9

    t52.OnStride = function(p178, p179, p180) -- line: 136
        -- upvalues: n8 (copy)
        local v200

        if p180 then
            p178:FX("Ripple", p179, p178.K, n8)
            v200 = n8 >= 0.7
        else
            p178:FX("Dust", p179, p178.K, 0.45)
        end

        if (not p180 or v200) and p180 then
            p178:FX("Kick", p179, -p178:Forward(), p178.K)
        end
    end

    function t52.Enter(p181, p182) -- line: 886
        -- upvalues: K (copy), v166 (ref)
        if not p182 then
            v166 = p181:Keep("Wake", K)
        end
    end

    t52.Each = moveWake
    table.insert(t46, Go2(p150, t52))
    table.insert(t46, p151.Deliver(p150, {
        Pitch = 0.2,
        Each = function(p183) -- Each | line: 895
            -- upvalues: v166 (ref)
            if not v166 then
                return
            end

            p183:Drop(v166)
            v166 = nil
        end
    }))

    return t46
end

function t1.Kitsune(p184, p185) -- line: 905
    -- upvalues: Smoothstep (copy), v1 (copy), v2 (copy), homeOf (copy)
    local K, Size = p184.K, p184.Size
    local v202 = 1 + 0.25 * Size
    local v203 = p184:Offshore(9 + 3 * K, 6 + 2 * K)
    local v204, v205
    local t54 = {}

    local function orbit(p186) -- line: 912
        -- upvalues: Size (copy), v204 (ref)
        if not v204 then
            return
        end

        local v207 = p186.Feet + Vector3.new(0, p186.State.Lift + 0.15 * Size, 0)

        for i = 1, 3 do
            local v208 = p186.Clock * 2.3 + i * 6.283185307179586 / 3
            local v212 = 0.75 * Size + 0.12 * Size * math.sin(p186.Clock * 3 + i)

            v204.Move(i, v207 + Vector3.new(math.cos(v208) * v212, 0.25 * Size * math.sin(p186.Clock * 2 + i * 2), math.sin(v208) * v212))
        end
    end

    local function float(p187) -- line: 923
        -- upvalues: Size (copy)
        p187.Rise = p187.Rise + 0.12 * Size * math.sin(p187.Clock * 2.6)
    end

    local Feet
    local Hold = p185.Hold
    local t55 = {
        Name = "Rise",
        Time = 0.8,
        Enter = function(p188, p189) -- Enter | line: 931
            -- upvalues: K (copy), Size (copy), v204 (ref), Feet (ref), v1 (copy)
            Feet = p188.Feet

            if p189 then
                return
            end

            v204 = p188:Keep("Foxfire", K, v1, 3)
            p188:Sound("Magic", 0.6, 1.15)
            p188:FX("Sparkles", p188.Feet + Vector3.new(0, 0.5 * Size, 0), v1, K, 10)
        end,
        Update = function(p190, p191, p192) -- Update | line: 939
            -- upvalues: v202 (copy), v203 (copy), orbit (copy), Feet (ref), Smoothstep (copy)
            local Feet2 = Feet

            p190:Place(Feet2 + Vector3.new(0, v202 * Smoothstep(p191), 0), p192, true)
            p190:Face(v203)
            p190.PitchGoal = (if p191 <= 0 or p191 >= 1 then 0 else math.sin(3.141592653589793 * p191)) * 0.1
            orbit(p190)
        end
    }
    local t56 = {}

    table.insert(t54, Hold(p184, t55))
    table.insert(t54, p185.Go(p184, {
        Name = "Glide",
        Stretch = 0.4,
        Bank = 0.45,
        To = v203,
        Speed = math.sqrt(K) * 9,
        Hover = v202,
        Each = function(p193) -- Each | line: 953
            -- upvalues: Size (copy), orbit (copy)
            p193.Rise = p193.Rise + 0.12 * Size * math.sin(p193.Clock * 2.6)
            p193:Gait(0)
            p193.PitchGoal = 0.04
            orbit(p193)
        end
    }))

    local Yaw = nil

    table.insert(t54, p185.Hold(p184, {
        Name = "Enchant",
        Time = 1.6,
        Stretch = 1,
        At = v203,
        Enter = function(p194, p195) -- Enter | line: 966
            -- upvalues: K (copy), Yaw (ref), v2 (copy)
            Yaw = p194.Yaw

            if p195 then
                return
            end

            local Feet, WaterY = p194.Feet, p194.WaterY

            p194:FX("Rune", Vector3.new(Feet.X, WaterY, Feet.Z), v2, K)
            p194:Sound("Shimmer", 0.6, 1.1)
        end,
        Update = function(p196, p197, p198, p199) -- Update | line: 973
            -- upvalues: K (copy), Size (copy), orbit (copy), Yaw (ref), Smoothstep (copy), v2 (copy)
            local Yaw2 = Yaw

            p196.Yaw = Yaw2 + 6.283185307179586 * Smoothstep(p197)
            p196.YawGoal = p196.Yaw
            p196.Rise = p196.Rise + 0.12 * Size * math.sin(p196.Clock * 2.6)
            p196:Bend("Neck", "Pitch", math.clamp(math.min(p197 / 0.2, (1 - p197) / 0.2), 0, 1) * -0.3490658503988659)

            if math.floor(p199 / 0.5) > math.floor((p199 - p198) / 0.5) then
                local Feet = p196.Feet
                local v234 = p196.WaterY + 0.3

                p196:FX("Sparkles", Vector3.new(Feet.X, v234, Feet.Z), v2, K * 0.8, 6)

                local Feet2, WaterY = p196.Feet, p196.WaterY

                p196:FX("Ripple", Vector3.new(Feet2.X, WaterY, Feet2.Z), K, 0.4)
            end

            orbit(p196)
        end
    }))

    local v235

    table.insert(t54, p185.Hold(p184, {
        Name = "Summon",
        Time = 1.4,
        Enter = function(p200, p201) -- Enter | line: 989
            -- upvalues: K (copy), Size (copy), v205 (ref), v235 (ref), v2 (copy)
            local v236 = p200.Feet + p200:Forward() * (0.8 * Size)
            local v237 = p200.WaterY - 0.3

            v235 = Vector3.new(v236.X, v237, v236.Z)

            if p201 then
                return
            end

            v205 = p200:Keep("Aura", K * 0.7, v2)

            local v238 = v235
            local WaterY = p200.WaterY

            p200:FX("Splash", Vector3.new(v238.X, WaterY, v238.Z), K, 0.45)
            p200:FX("Bubbles", v235, K, 8)
            p200:Sound("Pop", 0.6, 1.2)
        end,
        Update = function(p202, p203, _) -- Update | line: 998
            -- upvalues: Size (copy), v205 (ref), orbit (copy), v235 (ref), Smoothstep (copy)
            local Position = p202:MouthFrame().Position
            local v240 = Smoothstep(p203)
            local v241 = (1 - v240) * 0.9 * Size
            local v242 = p203 * 6.283185307179586 * 1.5
            local v246 = v235:Lerp(Position, v240) + Vector3.new(math.cos(v242) * v241, 0, math.sin(v242) * v241)

            p202:FreeFish(CFrame.new(v246) * CFrame.Angles(0, p203 * 6, math.sin(p203 * 12) * 0.4))

            if v205 then
                v205.Move(v246)
            end

            p202.Rise = p202.Rise + 0.12 * Size * math.sin(p202.Clock * 2.6)
            p202:Bend("Neck", "Pitch", -0.24434609527920614 * (1 - p203))
            orbit(p202)
        end,
        Exit = function(p205, p206) -- Exit | line: 1012
            -- upvalues: K (copy), v205 (ref), v2 (copy)
            if v205 then
                p205:Drop(v205)
                v205 = nil
            end

            p205:Catch()

            if p206 then
                return
            end

            p205:Sound("Magic", 0.7, 1.45)
            p205:FX("Sparkles", p205:MouthFrame().Position, v2, K, 14)
        end
    }))
    table.insert(t54, p185.Go(p184, {
        Name = "GlideHome",
        Stretch = 0.6,
        Bank = 0.45,
        To = homeOf,
        Speed = math.sqrt(K) * 9,
        Hover = v202,
        Each = function(p207) -- Each | line: 1031
            -- upvalues: Size (copy), orbit (copy)
            p207.Rise = p207.Rise + 0.12 * Size * math.sin(p207.Clock * 2.6)
            p207:Gait(0)
            orbit(p207)
        end
    }))
    t56[1] = nil
    table.insert(t54, p185.Hold(p184, {
        Name = "Settle",
        Time = 0.55,
        Enter = function(p208) -- Enter | line: 1041
            -- upvalues: t56 (copy)
            t56[1] = p208.Feet
        end,
        Update = function(p209, p210, p211) -- Update | line: 1044
            -- upvalues: orbit (copy), t56 (copy), Smoothstep (copy)
            local v255 = p209:Home()

            p209:Place(t56[1]:Lerp(v255, Smoothstep(p210)), p211, true)
            orbit(p209)
        end,
        Exit = function(p212, p213) -- Exit | line: 1049
            -- upvalues: K (copy), Size (copy), v204 (ref), v1 (copy)
            if v204 then
                p212:Drop(v204)
                v204 = nil
            end

            if p213 then
                return
            end

            p212:FX("Sparkles", p212.Feet + Vector3.new(0, 0.4 * Size, 0), v1, K, 8)
        end
    }))
    table.insert(t54, p185.Deliver(p184, {
        Hop = 0.1
    }))

    return t54
end

function t1.Dragon(p214, p215) -- line: 1063
    -- upvalues: Smoothstep (copy)
    local K, Size, Axis = p214.K, p214.Size, p214.Axis
    local v258 = p214:Offshore(28 + 9 * K, 10 + 3 * K)
    local v259 = p214.WaterY + 9 * K
    local v260 = 6 * K
    local v261 = if p214.Rng:NextNumber() < 0.5 then 1 else -1
    local v264 = math.atan2(-Axis.Z, -Axis.X)

    local function onCircle(p216) -- line: 1074
        -- upvalues: v258 (copy), v259 (copy), v260 (copy)
        return (Vector3.new(v258.X + math.cos(p216) * v260, v259, v258.Z + math.sin(p216) * v260))
    end

    local function tangent(p217) -- line: 1077
        -- upvalues: v261 (copy)
        return Vector3.new(-math.sin(p217), 0, (math.cos(p217))) * v261
    end

    local v269 = v264 + v261 * 5.654866776461628
    local v272 = Vector3.new(-math.sin(v269), 0, (math.cos(v269))) * v261
    local v275 = Vector3.new(v258.X + math.cos(v269) * v260, v259, v258.Z + math.sin(v269) * v260) + v272 * (8 * K)
    local v276 = p214.WaterY - 0.04 * Size
    local v277 = Vector3.new(v275.X, v276, v275.Z)
    local v278 = v277 + v272 * (9 * K)
    local v279
    local t63 = {}

    local function flap(p218, p219, p220, p221) -- line: 1088
        -- upvalues: Size (copy)
        local v280 = p218.Clock * p219 * 6.283185307179586
        local v281 = p221 + p220 * math.sin(v280)

        p218:Bend("joint30", "Roll", v281 * 1)
        p218:Bend("joint33", "Roll", v281 * -1)
        p218.Rise = p218.Rise + 0.03 * Size * math.sin(v280 + 1.8849555921538759) * (p220 / 0.7)
    end

    local function tuck(p222, p223) -- line: 1095
        p222:Bend("joint7", "Pitch", p223 * -0.9)
        p222:Bend("joint24", "Pitch", p223 * -0.9)
        p222:Bend("joint2", "Pitch", p223 * -1.1)
        p222:Bend("joint19", "Pitch", p223 * -1.1)
    end

    local Hold = p215.Hold
    local t64 = {
        Name = "Crouch",
        Time = 0.55,
        Update = function(p224, p225) -- Update | line: 1105
            -- upvalues: Size (copy), v258 (copy), flap (copy), Smoothstep (copy)
            local v284 = Smoothstep(p225 / 0.8)

            p224:Face(v258)
            p224.Rise -= 0.08 * Size * v284
            p224.PitchGoal = -0.1 * v284
            flap(p224, 0, 0, -0.25 * v284)
        end
    }
    local t65 = {}

    table.insert(t63, Hold(p214, t64))
    table.insert(t63, p215.Fly(p214, {
        Name = "TakeOff",
        Time = 1.3,
        Ease = "In",
        Points = function(_, p227) -- Points | line: 1117
            -- upvalues: K (copy), v258 (copy)
            local v285 = v258 - p227
            local Unit = Vector3.new(v285.X, 0, v285.Z).Unit

            return p227 + Vector3.new(0, 1, 0) * (5 * K), p227 + Unit * (5 * K) + Vector3.new(0, 1, 0) * (9 * K), p227 + Unit * (13 * K) + Vector3.new(0, 1, 0) * (11 * K)
        end,
        Enter = function(p228, p229) -- Enter | line: 1121
            -- upvalues: K (copy)
            if p229 then
                return
            end

            p228:FX("Dust", p228.Feet, K, 1.6)
            p228:FX("Ripple", p228.Feet, K, 1)
            p228:Sound("Whoosh", 0.8, 0.8)
            p228:Sound("Thud", 0.35, 1.4)
        end,
        Each = function(p230, p231) -- Each | line: 1129
            -- upvalues: flap (copy), tuck (copy), Smoothstep (copy)
            flap(p230, 2.3, 0.75, 0.1)
            tuck(p230, Smoothstep(p231))
        end
    }))
    table.insert(t63, p215.Fly(p214, {
        Name = "Out",
        Speed = 30,
        Stretch = 0.2,
        Pitch = 0.5,
        Bank = 0.3,
        Points = function(_, p233) -- Points | line: 1140
            -- upvalues: K (copy), v258 (copy), v259 (copy), v260 (copy), v264 (copy), v261 (copy)
            local v288 = Vector3.new(v258.X + math.cos(v264) * v260, v259, v258.Z + math.sin(v264) * v260)
            local v291 = Vector3.new(-math.sin(v264), 0, (math.cos(v264))) * v261
            local v292 = v288 - p233

            return p233 + Vector3.new(v292.X, 0, v292.Z).Unit * (10 * K) + Vector3.new(0, 1, 0) * (2 * K), v288 - v291 * (8 * K), v288
        end,
        Each = function(p234) -- Each | line: 1145
            -- upvalues: flap (copy), tuck (copy)
            flap(p234, 1.6, 0.6, 0.15)
            tuck(p234, 1)
        end
    }))
    table.insert(t63, {
        Name = "Circle",
        Time = 2.4,
        Stretch = 1,
        Enter = function(p235, p236) -- Enter | line: 1154
            if not p236 then
                p235:Sound("Whoosh", 0.5, 0.65)
            end
        end,
        Update = function(p237, p238, p239) -- Update | line: 1159
            -- upvalues: K (copy), v258 (copy), v259 (copy), v260 (copy), v264 (copy), v261 (copy), flap (copy), tuck (copy)
            local v293 = v264 + v261 * 5.654866776461628 * p238

            p237:Place(Vector3.new(v258.X + math.cos(v293) * v260, v259, v258.Z + math.sin(v293) * v260) + Vector3.new(0, 1, 0) * (1.2 * K * math.sin(p238 * 6.283185307179586)), p239, true)

            local v301 = Vector3.new(-math.sin(v293), 0, (math.cos(v293))) * v261

            p237.YawGoal = math.atan2(-v301.X, -v301.Z)
            p237.RollGoal = v261 * 0.45
            p237.PitchGoal = 0
            p237:Bend("Neck", "Pitch", -0.3839724354387525)
            p237:Bend("Neck", "Yaw", v261 * 0.3141592653589793)

            local v304 = p238 > 0.3 and p238 < 0.65
            local v305 = if v304 then 0 else 1.3
            local v306 = if v304 then 0 else 0.55

            flap(p237, v305, v306, v304 and 0.12 or 0.15)
            tuck(p237, 1)
            p237:Gait(0)
        end
    })
    table.insert(t63, p215.Fly(p214, {
        Name = "Dive",
        Time = 1.1,
        Ease = "In",
        Pitch = 0.85,
        Bank = 0.25,
        Points = function(_, p241) -- Points | line: 1182
            -- upvalues: K (copy), v272 (copy), v277 (copy)
            return p241 + v272 * (6 * K), v277 - v272 * (7 * K) + Vector3.new(0, 1, 0) * (5 * K), v277
        end,
        Enter = function(p242, p243) -- Enter | line: 1185
            if not p243 then
                p242:Sound("Whoosh", 0.9, 1.15)
            end
        end,
        Each = function(p244, p245) -- Each | line: 1190
            -- upvalues: flap (copy), tuck (copy), Smoothstep (copy)
            flap(p244, 0.8, 0.1 * (1 - p245), 0.7 * Smoothstep(p245 * 1.5))
            tuck(p244, 1)
        end
    }))

    local v307 = false

    table.insert(t63, {
        Name = "Skim",
        Time = 0.8,
        Enter = function(p246, p247) -- Enter | line: 1199
            -- upvalues: K (copy), v279 (ref), v307 (ref)
            v307 = false

            if p247 then
                return
            end

            v279 = p246:Keep("Wake", K * 0.8)

            local Feet, WaterY = p246.Feet, p246.WaterY

            p246:FX("Splash", Vector3.new(Feet.X, WaterY, Feet.Z), K, 0.7)
        end,
        Update = function(p248, p249, p250) -- Update | line: 1206
            -- upvalues: K (copy), v272 (copy), v277 (copy), v278 (copy), v279 (ref), flap (copy), tuck (copy), v307 (ref)
            local v308 = v277:Lerp(v278, p249)

            p248:Place(v308, p250, true)
            p248.YawGoal = math.atan2(-v272.X, -v272.Z)
            p248.PitchGoal = 0.08
            flap(p248, 1.2, 0.25, 0.35)
            tuck(p248, 1 - (if p249 <= 0 or p249 >= 1 then 0 else math.sin(3.141592653589793 * p249)) * 0.6)
            p248:Bend("Neck", "Pitch", (if p249 <= 0 or p249 >= 1 then 0 else math.sin(3.141592653589793 * p249)) * -0.4886921905584123)
            p248:Gait(0)

            if v279 then
                local Move = v279.Move
                local WaterY = p248.WaterY

                Move(Vector3.new(v308.X, WaterY, v308.Z), -v272)
            end

            if v307 or not (p249 >= 0.45) then
                return
            end

            v307 = true
            p248:Catch()

            local Position = p248:MouthFrame().Position
            local WaterY = p248.WaterY

            p248:FX("Splash", Vector3.new(Position.X, WaterY, Position.Z), K, 1.2)
            p248:Sound("Splash", 1, 0.9)
            p248:Sound("Bite", 0.9, 0.8)
        end,
        Exit = function(p251) -- Exit | line: 1227
            -- upvalues: v279 (ref)
            if v279 then
                p251:Drop(v279)
                v279 = nil
            end

            p251:Catch()
        end
    })
    table.insert(t63, p215.Fly(p214, {
        Name = "Return",
        Speed = 28,
        Stretch = 0.8,
        Dynamic = true,
        Pitch = 0.5,
        Bank = 0.4,
        Points = function(p252, p253) -- Points | line: 1242
            -- upvalues: K (copy), Axis (copy), v272 (copy)
            local v316 = p252:Home()
            local v317 = v316 + Vector3.new(0, 1, 0) * (4.5 * K)
            local v318 = p253 - v316
            local v319 = Vector3.new(v318.X, 0, v318.Z)
            local v320 = if v319.Magnitude > 1 then v319.Unit else -Axis

            return p253 + v272 * (12 * K) + Vector3.new(0, 1, 0) * (7 * K), v317 + v320 * (12 * K) + Vector3.new(0, 1, 0) * (5 * K), v317
        end,
        Enter = function(p254, p255) -- Enter | line: 1249
            if not p255 then
                p254:Sound("Whoosh", 0.7, 0.9)
            end
        end,
        Each = function(p256, p257) -- Each | line: 1254
            -- upvalues: flap (copy), tuck (copy)
            flap(p256, p257 < 0.6 and 1.8 or 1.1, p257 < 0.6 and 0.65 or 0.35, 0.15)
            tuck(p256, 1)
        end
    }))
    t65[1] = nil
    table.insert(t63, {
        Name = "Land",
        Time = 1,
        Enter = function(p258) -- Enter | line: 1263
            -- upvalues: t65 (copy)
            t65[1] = p258.Feet
        end,
        Update = function(p259, p260, p261) -- Update | line: 1266
            -- upvalues: flap (copy), tuck (copy), t65 (copy), Smoothstep (copy)
            local v322 = p259:Home()
            local v323 = p259:Root()

            p259:Place(t65[1]:Lerp(v322, 1 - (1 - p260) ^ 2), p261, true)

            if v323 then
                p259:Face(v323.Position)
            end

            p259.PitchGoal = 0.28 * (1 - p260)
            flap(p259, 2.6, 0.85 * (1 - p260 * 0.7), 0.1)
            tuck(p259, 1 - Smoothstep(p260))
            p259:Gait(0)
        end,
        Exit = function(p262, p263) -- Exit | line: 1278
            -- upvalues: K (copy)
            if p263 then
                return
            end

            p262:FX("Dust", p262.Feet, K, 1.5)
            p262:Sound("Thud", 0.55, 1.2)
        end
    })
    table.insert(t63, p215.Deliver(p214, {
        Hop = 0.03,
        Pitch = 0.06
    }))

    return t63
end

return t1
