-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    ItemName = "Admin Lucky Chest",
    ModelName = "AdminLuckyChestSpawn",
    Attribute = "AdminChestAt",
    OneIn = 50,
    ReserveSeconds = 90,
    LateJoinSeconds = 2,
    Visual = {
        DropHeight = 450,
        AppearScale = 0.05,
        AppearTime = 1,
        SkyHoldTime = 0.7,
        SkyWobble = 6,
        FallTime = 1.5,
        FallSpinTurns = 2,
        FloatTime = 2,
        FloatDip = 14,
        FloatRock = 5,
        SinkTime = 2.6,
        SinkDepth = 90,
        SinkTilt = 18,
        BeamWidth = 8,
        BeamSleeve = 1.9,
        BeamInTime = 0.6,
        FootRippleRate = 1.8,
        FootGlintRate = 7,
        RingStartSize = 20,
        RingEndSize = 150,
        RingTime = 1.4,
        SprayCount = 90,
        SpraySize = 6,
        BubbleRate = 40,
        BeamColor = Color3.fromRGB(255, 215, 90),
        BeamSleeveColor = Color3.fromRGB(255, 240, 190),
        TrailColor = Color3.fromRGB(255, 225, 120),
        RingColor = Color3.fromRGB(255, 225, 120),
        SpraySpeed = NumberRange.new(60, 110)
    },
    Sounds = {
        Appear = "Magic_Logo",
        Fall = "Swoosh",
        Impact = "AdminChestImpact",
        Splash = "WaterDrop",
        Sink = "BubblePop"
    }
}

function t1.DropSeconds() -- line: 58
    -- upvalues: t1 (copy)
    local Visual = t1.Visual

    return Visual.AppearTime + Visual.SkyHoldTime + Visual.FallTime + Visual.FloatTime + Visual.SinkTime
end

return t1
