-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local PolishConfig = require(ReplicatedStorage.Shared.Config.PolishConfig)
local t1 = {
    DefaultMinutes = 5,
    EncounterHoldSeconds = 7,
    Events = {
        Kraken = {
            DisplayName = "Kraken",
            Renderer = "BossEvent",
            Prefab = "CollosalKrakenModel",
            Color = "#B366FF",
            Info = "A Colossal Kraken has risen from the deep",
            HudInfo = "Cast past it for a rare chance to hook it!",
            Banner = "%s Rises!",
            Hint = "Cast past it. It might take your line!",
            Scheduled = {
                WindowSeconds = 10800,
                DurationSeconds = 300,
                MinGapSeconds = 3600
            },
            Encounter = {
                Fish = "Collosal Kraken",
                OneIn = 400,
                HoldSeconds = 6
            }
        },
        Sunken = {
            DisplayName = "Sunken King",
            Renderer = "BossEvent",
            Prefab = "SunkenKingModel",
            Choreography = "King",
            Color = "#4FCAE0",
            Info = "The Sunken King has risen from the deep",
            HudInfo = "Cast past it for a rare chance to hook it!",
            Banner = "%s Rises!",
            Hint = "Cast past it. It might take your line!",
            Encounter = {
                Fish = "Sunken King",
                OneIn = 250,
                HoldSeconds = 6.5
            }
        },
        SunkenQueen = {
            DisplayName = "Sunken Queen",
            Renderer = "BossEvent",
            Prefab = "SunkenQueenModel",
            Choreography = "Queen",
            Color = "#B478E6",
            Info = "The Sunken Queen has risen from the deep",
            HudInfo = "Cast past it for a rare chance to hook it!",
            Banner = "%s Rises!",
            Hint = "Cast past it. It might take your line!",
            Encounter = {
                Fish = "The Sunken Queen",
                OneIn = 750
            }
        },
        GlacierTyrant = {
            DisplayName = "Glacier Tyrant",
            Renderer = "BossEvent",
            Prefab = "GlacierTyrantModel",
            Choreography = "Tyrant",
            Color = "#7FD6FF",
            Info = "The Glacier Tyrant has risen from the deep",
            HudInfo = "Cast past it for a rare chance to hook it!",
            Banner = "%s Rises!",
            Hint = "Cast past it. It might take your line!",
            Encounter = {
                Fish = "Glacier Tyrant",
                OneIn = 250,
                HoldSeconds = 6.5
            }
        },
        AuroraElder = {
            DisplayName = "The Aurora Elder",
            Renderer = "BossEvent",
            Prefab = "AuroraElderModel",
            Choreography = "Elder",
            Color = "#7CFFC8",
            Info = "The Aurora Elder has risen from the northern lights",
            HudInfo = "Cast past it for a rare chance to hook it!",
            Banner = "%s Rises!",
            Hint = "Cast past it. It might take your line!",
            Encounter = {
                Fish = "The Aurora Elder",
                OneIn = 750
            }
        },
        Leviathan = {
            DisplayName = "Crownbreaker Leviathan",
            Renderer = "LeviathanEvent",
            Color = "#FFC53D",
            Info = "The Crownbreaker Leviathan has risen from the deep",
            HudInfo = "Cast far out for a rare chance to hook it!",
            Banner = "%s Rises!",
            Arrival = {
                Fish = "Crownbreaker Leviathan"
            }
        },
        EggDrop = {
            DisplayName = "Blossomisle Whale",
            Renderer = "WhaleEvent",
            Color = "#FF8FCB",
            Info = "The Blossomisle Whale dropped Pet Eggs into the sea. Fish them up!",
            HudName = "Pet Egg Drop",
            HudInfo = "Fish up the Pet Eggs!",
            LeadSeconds = 24,
            NotBoss = true,
            Scheduled = {
                WindowSeconds = 1800,
                Offset = 900,
                DurationSeconds = 324
            },
            Stay = {
                Chance = 0.1,
                After = 34,
                Leave = 8,
                Button = "WhaleBoss",
                DisplayName = "Blossomisle Whale Boss",
                Info = "The Blossomisle Whale stayed! Cast far out and it might take your line.",
                HudInfo = "It stayed! Cast far out for a rare chance to hook it!"
            },
            Encounter = {
                Fish = "Blossomisle Whale",
                OneIn = 250,
                MinReach = 350
            }
        },
        JackOLure = {
            DisplayName = "Jack O Lure Angler",
            Renderer = "JackEvent",
            Prefab = "JackOLureModel",
            Color = "#FF8A1F",
            Info = "The Jack O Lure Angler has risen from the deep. Cast far out!",
            HudInfo = "Cast far out for a rare chance to hook it!",
            Banner = "%s Rises!",
            Encounter = {
                Fish = "Jack O Lure Angler",
                OneIn = 250
            }
        },
        Wraithwhale = {
            DisplayName = "Cathedral Wraithwhale",
            Renderer = "WraithEvent",
            Prefab = "WraithwhaleModel",
            Color = "#B58CFF",
            Info = "The Cathedral Wraithwhale has risen from the deep. Cast when its bell tolls!",
            HudInfo = "Cast when its bell tolls for x2 Luck!",
            Banner = "%s Rises!",
            Encounter = {
                Fish = "Cathedral Wraithwhale",
                OneIn = 300
            },
            Bells = {
                First = 24,
                Every = 22,
                Window = 5,
                Grace = 0.75,
                Luck = 2,
                LeaveClear = 16
            }
        },
        RiptideSovereign = {
            DisplayName = "Riptide Sovereign",
            Renderer = "RaidEvent",
            Prefab = "RiptideSovereignModel",
            Color = "#3FA9FF",
            Info = "The Riptide Sovereign has risen. Catch fish together to feed it!",
            HudName = "Riptide Raid",
            HudInfo = "Catch fish together to feed it!",
            Banner = "%s Rises!",
            LeadSeconds = 60,
            Raid = true,
            Scheduled = {
                WindowSeconds = 7200,
                Offset = 1980,
                DurationSeconds = 660
            }
        }
    }
}

function t1.ShownIn(p1, p2) -- line: 208
    -- upvalues: t1 (copy)
    local v1 = t1.Events[p1]

    if not v1 then
        return false
    end

    if v1.World then
        return p2 == v1.World
    end

    for _, v2 in pairs(t1.Events) do
        if v2.World and v2.World == p2 then
            return false
        end
    end

    return true
end

function t1.ClientWorld() -- line: 224
    -- upvalues: WorldFolder (copy)
    local v3 = WorldFolder.Get()

    return v3 and v3.Name
end

function t1.ShownHere(p3) -- line: 229
    -- upvalues: t1 (copy)
    local v4 = t1.ClientWorld()

    if v4 then
        return t1.ShownIn(p3, v4)
    end

    return nil
end

function t1.DrawnHere(p4) -- line: 237
    -- upvalues: t1 (copy)
    local v5 = t1.ClientWorld()

    if not v5 then
        return nil
    end

    if v5 == "Pond" then
        return false
    end

    return (t1.ShownIn(p4, v5))
end

function t1.EndAttribute(p5) -- line: 245
    return "BossEvent_" .. p5
end

function t1.MaskAttribute(p6) -- line: 249
    return "BossEventMask_" .. p6
end

function t1.StartAttribute(p7) -- line: 253
    return "BossEventStart_" .. p7
end

function t1.StartedAt(p8, p9) -- line: 257
    -- upvalues: Time (copy), t1 (copy)
    p9 = p9 or Time.Now()

    local v7 = tonumber(workspace:GetAttribute(t1.EndAttribute(p8)))

    if not (v7 and p9 < v7) then
        return t1.ScheduledStartsAt(p8, p9)
    end

    return (tonumber(workspace:GetAttribute(t1.StartAttribute(p8))))
end

local function occurrenceStart(p10, p11) -- line: 266
    local WindowSeconds = p10.WindowSeconds

    if p10.Offset then
        return p11 * WindowSeconds + p10.Offset
    end

    if p10.Band then
        return p11 * WindowSeconds + Random.new(p11 + 7331):NextNumber(p10.Band[1], p10.Band[2])
    end

    local v8 = WindowSeconds - p10.DurationSeconds - p10.MinGapSeconds

    return p11 * WindowSeconds + Random.new(p11 + 7331):NextNumber(0, v8)
end

function t1.ScheduledEndsAt(p12, p13) -- line: 278
    -- upvalues: t1 (copy), occurrenceStart (copy)
    local v9 = t1.Events[p12]
    local v10 = v9 and v9.Scheduled

    if v10 then
        local v12 = occurrenceStart(v10, (math.floor(p13 / v10.WindowSeconds)))
        local v13 = v12 + v10.DurationSeconds

        if not (p13 < v12 or v13 <= p13) then
            local v14 = tonumber(workspace:GetAttribute(t1.MaskAttribute(p12)))
            local v15 = if v14 then math.abs(v14 - v13) < 1 else nil

            if not v14 or not v15 then
                return v13
            end
        end
    end

    return nil
end

function t1.ScheduledStartsAt(p14, p15) -- line: 298
    -- upvalues: t1 (copy)
    local v17 = t1.ScheduledEndsAt(p14, p15)

    return if v17 then v17 - t1.Events[p14].Scheduled.DurationSeconds else nil
end

function t1.NextScheduledStart(p16, p17) -- line: 303
    -- upvalues: t1 (copy), occurrenceStart (copy)
    local v18 = t1.Events[p16]
    local v19 = v18 and v18.Scheduled

    if not v19 then
        return nil
    end

    local v21 = math.floor(p17 / v19.WindowSeconds)
    local v22 = occurrenceStart(v19, v21)

    if p17 < v22 then
        return v22
    end

    return (occurrenceStart(v19, v21 + 1))
end

t1.LocalDone = {}

function t1.EndsAt(p18, p19) -- line: 320
    -- upvalues: Time (copy), t1 (copy)
    p19 = p19 or Time.Now()

    local v24 = tonumber(workspace:GetAttribute(t1.EndAttribute(p18)))

    if v24 and v24 <= p19 then
        v24 = nil
    end

    local v25 = t1.ScheduledEndsAt(p18, p19)
    local v26 = if not v24 or not v25 then v24 or v25 else math.max(v24, v25)

    return if not v26 or t1.LocalDone[p18] ~= v26 then v26 else nil
end

function t1.MarkDone(p20) -- line: 335
    -- upvalues: t1 (copy)
    local v27 = t1.EndsAt(p20)

    if v27 then
        t1.LocalDone[p20] = v27
    end
end

t1.StayCaught = {}

function t1.MarkStayCaught(p21) -- line: 344
    -- upvalues: t1 (copy)
    t1.StayCaught[p21] = t1.RunEndsAt(p21)
end

function t1.EventOfFish(p22) -- line: 348
    -- upvalues: t1 (copy)
    for v28, v29 in pairs(t1.Events) do
        if v29.Encounter and v29.Encounter.Fish == p22 then
            return v28
        end
    end

    return nil
end

function t1.BannerOf(p23) -- line: 357
    -- upvalues: PolishConfig (copy), t1 (copy)
    if not PolishConfig.W12.Enabled then
        return nil
    end

    for _, v30 in pairs(t1.Events) do
        if v30.Banner and v30.DisplayName == p23 then
            return string.format(v30.Banner, p23)
        end
    end

    return nil
end

function t1.TooltipOf(p24) -- line: 369
    -- upvalues: PolishConfig (copy)
    if p24.HudInfo then
        return p24.HudInfo
    end

    local Info = p24.Info

    if not (PolishConfig.W12.Enabled and p24.Hint) then
        return Info
    end

    return string.format(PolishConfig.W12.HintFormat, Info, p24.Hint)
end

function t1.HudNameOf(p25) -- line: 380
    return p25.HudName or p25.DisplayName
end

function t1.ArrivalOfFish(p26) -- line: 384
    -- upvalues: t1 (copy)
    for v31, v32 in pairs(t1.Events) do
        if v32.Arrival and v32.Arrival.Fish == p26 then
            return v31
        end
    end

    return nil
end

function t1.HoldSeconds(p27) -- line: 393
    -- upvalues: t1 (copy)
    local v33 = p27 and t1.EventOfFish(p27)
    local v34 = v33 and t1.Events[v33].Encounter

    return v34 and v34.HoldSeconds or t1.EncounterHoldSeconds
end

function t1.RunStartedAt(p28, p29) -- line: 399
    -- upvalues: Time (copy), t1 (copy)
    p29 = p29 or Time.Now()

    local v36 = t1.StartedAt(p28, p29)

    if v36 then
        return v36
    end

    local v37 = t1.EndsAt(p28, p29)
    local v38 = t1.Events[p28]
    local v39, v40

    if v38 and v38.Scheduled then
        local DurationSeconds = v38.Scheduled.DurationSeconds

        if DurationSeconds then
            v39 = DurationSeconds
            v40 = true
        else
            v40 = false
        end
    else
        v40 = false
    end

    if not v40 then
        v39 = t1.DefaultMinutes * 60
    end

    return if v37 then v37 - v39 else nil
end

function t1.BellPhase(p30, p31) -- line: 411
    -- upvalues: Time (copy), t1 (copy)
    local v41 = t1.Events[p30]
    local v42 = v41 and v41.Bells

    p31 = p31 or Time.Now()

    if not (v42 and t1.IsActive(p30, p31)) then
        return nil, nil
    end

    local v44 = t1.RunStartedAt(p30, p31)
    local v45 = t1.EndsAt(p30, p31)

    if not v44 or not v45 then
        return nil, nil
    end

    local v46 = p31 - v44

    if v46 < v42.First or v45 - v42.LeaveClear < p31 then
        return nil, nil
    end

    local v48 = math.floor((v46 - v42.First) / v42.Every)

    return v48, v46 - v42.First - v48 * v42.Every
end

function t1.BellLuck(p32, p33, p34) -- line: 431
    -- upvalues: Time (copy), t1 (copy)
    p33 = p33 or Time.Exact()

    for v50, v51 in pairs(t1.Events) do
        local Bells = v51.Bells

        if Bells and t1.ShownIn(v50, p32) then
            local _, v52 = t1.BellPhase(v50, p33)

            if v52 and v52 <= Bells.Window + (if p34 then Bells.Grace else 0) then
                return Bells.Luck
            end
        end
    end

    return 1
end

function t1.PreloadDue(p35, p36, p37) -- line: 446
    -- upvalues: t1 (copy)
    if not t1.DrawnHere(p35) then
        return false
    end

    if t1.IsActive(p35, p36) then
        return true
    end

    local v53 = t1.NextScheduledStart(p35, p36)

    return v53 ~= nil and v53 - p36 <= p37
end

function t1.IsActive(p38, p39) -- line: 457
    -- upvalues: t1 (copy)
    return t1.EndsAt(p38, p39) ~= nil
end

function t1.Remaining(p40) -- line: 461
    -- upvalues: Time (copy), t1 (copy)
    local v54 = Time.Now()
    local v55 = t1.EndsAt(p40, v54)

    if not v55 then
        return 0
    end

    return (math.max(v55 - v54, 0))
end

function t1.Open(p41, p42, p43) -- line: 467
    -- upvalues: t1 (copy)
    if p43 then
        workspace:SetAttribute(t1.StartAttribute(p41), p43)
    end

    workspace:SetAttribute(t1.EndAttribute(p41), p42)
end

function t1.Mask(p44, p45) -- line: 474
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.MaskAttribute(p44), p45)
end

function t1.Stop(p46, p47) -- line: 478
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.EndAttribute(p46), nil)
    workspace:SetAttribute(t1.StartAttribute(p46), nil)

    local v57 = t1.ScheduledEndsAt(p46, p47)

    if v57 then
        t1.Mask(p46, v57)
    end

    return v57
end

function t1.Reach(p48, p49, p50) -- line: 489
    -- upvalues: PrefabFolder (copy), t1 (copy)
    local v58 = t1.Events[p48]
    local v59 = v58 and PrefabFolder.Get("BossEvents", 5)
    local v60 = v59 and v59:FindFirstChild(v58.Prefab)

    if not (v60 and v60:IsA("Model")) then
        return nil
    end

    return (v60:GetPivot().Position - p49):Dot(p50)
end

function t1.Stays(p51, p52) -- line: 499
    -- upvalues: t1 (copy)
    local v61 = t1.Events[p51]
    local v62 = v61 and v61.Stay

    if not (v62 and p52) then
        return false
    end

    return Random.new(math.floor(p52) + 4241):NextNumber() < v62.Chance
end

function t1.RunEndsAt(p53, p54) -- line: 508
    -- upvalues: Time (copy), t1 (copy)
    p54 = p54 or Time.Now()

    local v64 = tonumber(workspace:GetAttribute(t1.EndAttribute(p53)))

    if v64 and p54 < v64 then
        return v64
    end

    return t1.ScheduledEndsAt(p53, p54)
end

function t1.Staying(p55, p56) -- line: 517
    -- upvalues: Time (copy), t1 (copy)
    p56 = p56 or Time.Now()

    local v66 = t1.RunEndsAt(p55, p56)

    if v66 and t1.Stays(p55, v66) then
        local Stay = t1.Events[p55].Stay
        local v67 = t1.StartedAt(p55, p56)

        if not (v67 and p56 < v67 + Stay.After) then
            return p56 < v66 - Stay.Leave
        end

        return false
    end

    return false
end

function t1.Eligible(p57, p58, p59, p60, p61) -- line: 531
    -- upvalues: t1 (copy)
    if not t1.IsActive(p57, p61) then
        return false
    end

    local v68 = t1.Events[p57]

    if v68.Stay then
        local v69 = v68.Encounter or {}

        return t1.Staying(p57, p61) and (v69.MinReach or 0) <= p58
    end

    local v70 = t1.Reach(p57, p59, p60)

    return v70 ~= nil and v70 <= p58
end

t1.SummonerLuck = 5
t1.Summoners = {}

function t1.SetSummoner(p62, p63, p64) -- line: 547
    -- upvalues: t1 (copy)
    t1.Summoners[p62] = {
        UserId = p63,
        EndsAt = p64
    }
end

function t1.RollEncounter(p65, p66) -- line: 551
    -- upvalues: t1 (copy)
    local v71 = t1.Events[p65]
    local v72 = v71 and v71.Encounter

    if not v72 then
        return false
    end

    local v73 = 1 / math.max(v72.OneIn, 1)
    local v74 = t1.Summoners[p65]

    if p66 and v74 and v74.UserId == p66 and v74.EndsAt == t1.EndsAt(p65) then
        v73 *= t1.SummonerLuck
    end

    local BossLuck = workspace:GetAttribute("BossLuck")

    if type(BossLuck) == "number" and BossLuck > 1 then
        v73 *= BossLuck
    end

    return math.random() < v73
end

t1.CommandNames = {
    Sunken = "SunkenKing"
}
t1.StayCommands = {
    BlossomisleWhale = "EggDrop"
}

return t1
