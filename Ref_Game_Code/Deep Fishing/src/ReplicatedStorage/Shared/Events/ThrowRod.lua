-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Arc = require(game.ReplicatedStorage.Shared.Modules.Fishing.Arc)
local FishSize = require(game.ReplicatedStorage.Shared.Modules.Fishing.FishSize)
local CatchFight = require(game.ReplicatedStorage.Shared.Modules.Fishing.CatchFight)
local WaitFor = require(game.ReplicatedStorage.Shared.Utils.Common.WaitFor)
local Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea)
local Tutorial = require(game.ReplicatedStorage.Shared.Events.Tutorial)
local HorsemanQuest = require(game.ReplicatedStorage.Shared.Events.HorsemanQuest)
local Trail = require(game.ReplicatedStorage.Shared.Modules.Items.Trail)
local BaitLoad = require(game.ReplicatedStorage.Shared.Modules.Items.BaitLoad)
local v1 = string.format("Bait loaded! Next <font color=\"#78EB78\">%d casts</font> are luckier", BaitLoad.THROWS_PER_BAIT)
local v2 = RaycastParams.new()

v2.FilterType = Enum.RaycastFilterType.Exclude
v2.CollisionGroup = "Player"
v2.RespectCanCollide = true

local function castsFromWater(p1, p2, p3, p4) -- line: 35
    -- upvalues: Sea (copy), v2 (copy)
    if p3 and p3.SeatPart or not Sea.SurfaceAt(p2.Position) then
        return false
    end

    local v3 = Sea.SurfaceY()

    if p2.Position.Y < v3 + 2 then
        return true
    end

    if not p4 then
        return false
    end

    v2.FilterDescendantsInstances = { p1 }

    local v6 = p2.Size.Y / 2 + math.max(if p3 then p3.HipHeight else 0, 2) + 8
    local v8 = workspace:Raycast(p2.Position, Vector3.new(0, -v6, 0), v2)

    return not v8 or v8.Position.Y < v3
end

local function visualOf(p5) -- line: 55
    local v9 = math.max(p5, 0)

    return (math.min(if v9 < 110 then v9 ^ 2 * 0.03540353338991906 else v9 ^ 0.975 * 4.38, 40546.68244059479))
end

local function logicalOf(p6) -- line: 63
    local v11 = math.max(p6, 0)

    if v11 < 428.38275401802065 then
        return (v11 / 0.03540353338991906) ^ 0.5
    end

    return (v11 / 4.38) ^ 1.0256410256410258
end

local function flightOf(p7) -- line: 79
    if p7 <= 11700 then
        local v12 = math.max(p7, 0)

        return (math.min(if v12 < 110 then v12 ^ 2 * 0.03540353338991906 else v12 ^ 0.975 * 4.38, 40546.68244059479))
    end

    local v15 = math.log(p7 / 11700)
    local v17 = (1 - math.exp(-v15 / 0.25)) * 0.09375

    return (math.min((v15 * 0.6 + 1 + v17) * 40546.68244059479, 90000))
end

local function flightLogicalOf(p8) -- line: 88
    if p8 <= 40546.68244059479 then
        local v19 = math.max(p8, 0)

        if v19 < 428.38275401802065 then
            return (v19 / 0.03540353338991906) ^ 0.5
        end

        return (v19 / 4.38) ^ 1.0256410256410258
    end

    local v20 = math.min(p8, 90000) / 40546.68244059479 - 1
    local v21 = v20 / 0.975

    for _ = 1, 12 do
        local v23 = math.exp(-v21 / 0.25)

        v21 -= (v21 * 0.6 + (1 - v23) * 0.09375 - v20) / (v23 * 0.375 + 0.6)
    end

    return math.exp(v21) * 11700
end

local function strikeFor(p9) -- line: 113
    local v25 = math.clamp((p9 / 11700 - 0.45) / 0.3, 0, 1)

    if v25 <= 0 then
        return 1
    end

    local v28 = math.min(-math.log(1 - math.random()), 12) - 1

    if v28 <= 0 then
        return 1
    end

    return (math.exp(v25 * 0.01 * v25 * (3 - v25 * 2) * v28))
end

local t1 = {
    Secret = true,
    Exotic = true,
    Divine = true,
    Exclusive = true
}
local t2 = {
    fight = true,
    won = true,
    hooked = true
}
local t3 = {
    fight = true,
    lost = true,
    won = true
}
local t4 = {
    SpeedMin = 0.4,
    SpeedMax = 1.15,
    ElevationMin = 0.017453292519943295,
    ElevationMax = 0.3490658503988659,
    TimeMax = 4.5,
    SpeedPreferred = 0.85,
    LoftFaith = 0.5
}

local function getDepth(p10, p11, p12) -- line: 220
    return math.log(p11 * p10 * (p12 / 100 + 1) / 60 + 1, 2) * 30 + 26
end

local function pickBait(p13, p14, p15) -- line: 225
    local ActiveBaits = p14.ActiveBaits

    if type(ActiveBaits) ~= "table" then
        return nil, 0, 0
    end

    local Settings = p14.Settings
    local v31 = type(Settings) == "table"
    local v32 = if v31 then type(Settings.BaitMode) == "string" else nil
    local v33 = if not v31 or not v32 then "Auto" else Settings.BaitMode

    if v33 == "None" then
        return nil, 0, 0
    end

    if v33 == "Auto" then
        v33 = nil
    end

    local n1 = -1
    local n2 = 0
    local v34

    for v35, v36 in pairs(ActiveBaits) do
        if (v33 == nil or v35 == v33) and type(v36) == "number" and v36 > 0 and not p13.Config.EventGearConfig.Cursed(v35, p15) then
            local v37 = p13.Content.Item.Bait:Get(v35, true)
            local v38 = v37 and v37.Luck or 0

            if n1 < v38 or v38 == n1 and v34 and v35 < v34 then
                n1 = v38
                n2 = v37 and v37.Weight or 0
                v34 = v35
            end
        end
    end

    if not v34 then
        n1 = 0
    end

    return v34, n1, n2
end

local function takeBestBait(p16, p17, p18) -- line: 250
    -- upvalues: pickBait (copy)
    local v39, v40, v41 = pickBait(p16, p17.Data, p18)

    if not v39 then
        return 0, 0, nil
    end

    local ActiveBaits = p17.Data.ActiveBaits

    if not p16.Modules.Items.Enchant.Chance(p17.Data, "BaitSave") then
        local v42 = ActiveBaits[v39] - 1

        if v42 <= 0 then
            ActiveBaits[v39] = nil
            p17:Replicate({
                ActiveBaits = {
                    [v39] = "__nil"
                }
            })
        else
            ActiveBaits[v39] = v42
            p17:Replicate({
                ActiveBaits = {
                    [v39] = v42
                }
            })
        end
    end

    return v40, v41, v39
end

local function autoLoadBait(p19, p20, p21, p22) -- line: 272
    -- upvalues: BaitLoad (copy), v1 (copy), pickBait (copy)
    if pickBait(p19, p21.Data, p22) then
        return
    end

    local v43, v44 = BaitLoad.BestInBag(p21.Data, p22, p19.Content.Item.Bait, p19.Config.EventGearConfig.Cursed)

    if v43 and p19.Services.Backpack:CanUseItem(p20, v43, {
        ExpectedType = "Bait"
    }) then
        BaitLoad.Bank(p21, v43, v44, 1)

        local Quest = p19.Server.Controllers.Progression.Quest

        if Quest then
            Quest:OnBaitUsed(p20, p21, 1)
        end

        local Analytics = p19.Server.Controllers.Analytics

        if Analytics then
            Analytics:BaitUsed(p20, p21, v44.Name, 1)
        end

        if p21.Data.BaitAutoHint ~= true then
            p21.Data.BaitAutoHint = true
            p21:Replicate({
                BaitAutoHint = true
            })
            p19.Utils.Messaging.Notification({
                Duration = 4,
                Player = p20,
                Text = v1
            })
        end
    end
end

local function classify(p23) -- line: 296
    if p23 >= 0.4 and p23 < 0.55 then
        return 2
    end

    if not (p23 >= 0.1 and p23 < 0.9) then
        return 1
    end

    return 1.5
end

local function findRodAttachment(p24) -- line: 306
    for _, descendant in ipairs(p24:GetDescendants()) do
        if descendant:IsA("Attachment") and descendant.Name == "RodAttachment" then
            return descendant
        end
    end

    return nil
end

local function buildBait(p25, p26) -- line: 315
    local Part = Instance.new("Part")

    Part.Name = "Bait"
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(1, 1, 1)
    Part.Color = Color3.fromRGB(240, 240, 240)
    Part.Material = Enum.Material.SmoothPlastic
    Part.CanCollide = false
    Part.Anchored = true
    Part.CastShadow = false

    local Part2 = Instance.new("Part")

    Part2.Name = "BobberCap"
    Part2.Shape = Enum.PartType.Ball
    Part2.Size = Vector3.new(0.92, 0.92, 0.92)
    Part2.Color = Color3.fromRGB(215, 45, 45)
    Part2.Material = Enum.Material.SmoothPlastic
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.Anchored = false
    Part2.Massless = true
    Part2.CastShadow = false

    local Weld = Instance.new("Weld")

    Weld.Part0 = Part
    Weld.Part1 = Part2
    Weld.C0 = CFrame.new(0, 0.18, 0)
    Weld.Parent = Part
    Part2.Parent = Part

    local v45 = if p26 then p25.Content.Item.Bait:GetInstance(p26) else nil

    if v45 then
        Part.Transparency = 1
        Part2.Transparency = 1
        v45:ScaleTo(2)
        v45:PivotTo(Part.CFrame)

        for _, descendant in ipairs(v45:GetDescendants()) do
            if descendant:IsA("WeldConstraint") or descendant:IsA("Motor6D") then
                descendant:Destroy()
            end
        end

        for _, descendant in ipairs(v45:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.Massless = true

                local Weld = Instance.new("Weld")

                Weld.Part0 = Part
                Weld.Part1 = descendant
                Weld.C0 = Part.CFrame:ToObjectSpace(descendant.CFrame)
                Weld.Parent = descendant
            end
        end

        v45.Parent = Part
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "BaitAttachment"
    Attachment.Orientation = Vector3.new(-90, 0, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "TrailA"
    Attachment2.Position = Vector3.new(0.3, 0, 0)
    Attachment2.Parent = Part

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Name = "TrailB"
    Attachment3.Position = Vector3.new(-0.3, 0, 0)
    Attachment3.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Name = "BaitTrail"
    Trail.Attachment0 = Attachment2
    Trail.Attachment1 = Attachment3
    Trail.Lifetime = 0.25
    Trail.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(160, 220, 255))
    Trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 1)
    })
    Trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0.2)
    })
    Trail.LightEmission = 0.3
    Trail.FaceCamera = true
    Trail.Enabled = false
    Trail.Parent = Part

    return Part, Attachment
end

local function buildBeam(p27, p28) -- line: 406
    local Beam = Instance.new("Beam")

    Beam.Attachment0 = p27
    Beam.Attachment1 = p28
    Beam.Width0 = 0.28
    Beam.Width1 = 0.28
    Beam.Color = ColorSequence.new(Color3.fromRGB(245, 245, 245))
    Beam.Transparency = NumberSequence.new(0)
    Beam.FaceCamera = true
    Beam.Segments = 10
    Beam.CurveSize0 = 0
    Beam.CurveSize1 = 0

    return Beam
end

local t6 = {}
local t5 = {}

function t5.ForceNext(p29, p30) -- line: 425
    -- upvalues: t6 (copy)
    p30.Amount = math.clamp(math.floor(p30.Amount or 1), 1, 56)
    t6[p29] = p30

    return p30.Amount
end

local t7 = {}

local function setItemRushLeft(p31, p32) -- line: 435
    -- upvalues: Players (copy), t7 (copy)
    t7[p31] = p32

    local PlayerByUserId = Players:GetPlayerByUserId(p31)

    if PlayerByUserId then
        PlayerByUserId:SetAttribute("ItemRushLeft", p32)
    end
end

function t5.SetItemRush(p33, p34) -- line: 443
    -- upvalues: Players (copy), t7 (copy)
    local v48 = if p34 > 0 then p34 else nil

    t7[p33] = v48

    local PlayerByUserId = Players:GetPlayerByUserId(p33)

    if PlayerByUserId then
        PlayerByUserId:SetAttribute("ItemRushLeft", v48)
    end

    local PlayerByUserId2 = Players:GetPlayerByUserId(p33)

    if PlayerByUserId2 and p34 > 0 then
        PlayerByUserId2:SetAttribute("ItemRushGrant", (tonumber(PlayerByUserId2:GetAttribute("ItemRushGrant")) or 0) + 1)
    end
end

local t8 = {}

function t5.ForceItems(p35, p36, p37) -- line: 455
    -- upvalues: t8 (copy)
    local v49 = t8[p35] or {}

    v49[p36] = math.clamp((v49[p36] or 0) + math.floor(p37), 1, 30)
    t8[p35] = v49

    return v49[p36]
end

function t5.ClearForcedItems(p38) -- line: 462
    -- upvalues: t8 (copy)
    t8[p38] = nil
end

local t9 = {}

function t5.ForceBounces(p39, p40) -- line: 469
    -- upvalues: t9 (copy)
    local v52 = math.clamp(math.floor(p40), 0, 10)

    t9[p39] = if v52 > 0 then v52 else nil

    return v52
end

function t5.RollSize(p41, p42) -- line: 475
    -- upvalues: FishSize (copy)
    local v54 = FishSize.Roll(p41)

    if p42 and p42 ~= 0 then
        v54 *= 1 + p42
    end

    return (math.min(v54, FishSize.Cap))
end

local function gearLuck(p43, p44) -- line: 483
    -- upvalues: Trail (copy)
    local Luck = p43.SkinBoostConfig.WornMultiplier(p44, "Luck")
    local Luck2 = p43.PetBoostConfig.EquippedMultiplier(p44, "Luck")
    local v55 = Trail.Luck(p44)

    return 1 + (Luck - 1) + (Luck2 - 1) + (v55 - 1), Luck, Luck2, v55
end

function t5.BaselineCast(p45, p46, p47, p48) -- line: 490
    -- upvalues: Trail (copy)
    p48 = p48 or p45.Config.WorldsConfig.ForPlayerData(p46)

    local v57 = p48.UpgradeEffect or 1
    local v58 = p45.Config.UpgradesConfig.LevelsFor(p46, p48.WorldNumber)
    local EventGearConfig = p45.Config.EventGearConfig
    local v59 = p45.Config.WorldsConfig.KeyFromUIName(p48.UIName)
    local v60 = EventGearConfig.RodFor(p46, v59)
    local v61 = p45.Content.Item.Rod:Get(v60, true)
    local Luck = v61 and v61.Luck or 0
    local Strength = v61 and v61.Strength or 0
    local v64 = p45.Config.WorldsConfig.RodFactor(math.max(p45.Config.WorldsConfig.HomeOf(v61 and v61.RequiredWorld), p45.Config.WorldsConfig.HomeOf(v61 and v61.FullPowerThrough)), p48.WorldNumber)
    local v65 = p47 * 25 * p45.Config.UpgradesConfig.StrengthMultiplier(v58.Strength or 0, v57) * (1 + Strength * v64 / 100) * (1 + p45.Modules.Items.Enchant.Add(p46, "Distance", v60))
    local v66 = Luck * v64 / 100 + p45.Config.LevelConfig.LuckForLevel(p46.Level or 1) / 100 + p45.Config.ReferralConfig.LuckFor(p46) + p45.Config.BigMouthConfig.LuckFor(p46) + p45.Modules.Items.Enchant.Add(p46, "Luck", v60)
    local Config = p45.Config
    local Luck2 = Config.SkinBoostConfig.WornMultiplier(p46, "Luck")
    local Luck3 = Config.PetBoostConfig.EquippedMultiplier(p46, "Luck")
    local v67 = Trail.Luck(p46)
    local v68 = 1 + (Luck2 - 1) + (Luck3 - 1) + (v67 - 1)
    local v69 = (1 + v66) * v68 * p45.Config.LuckConfig.MultiplierFor(p46.Gamepasses)

    return {
        Depth = math.log(v65 * p45.Config.UpgradesConfig.WeightMultiplier(v58.Weight or 0, v57) * 1 / 60 + 1, 2) * 30 + 26,
        LuckMulti = v69,
        World = p48.WorldNumber,
        DepthScale = p48.DepthScale
    }
end

function t5.Server(p49) -- line: 533
    -- upvalues: Exact (copy), RunService (copy), Players (copy), Arc (copy), CatchFight (copy), WaitFor (copy), Sea (copy), Tutorial (copy), HorsemanQuest (copy), Trail (copy), castsFromWater (copy), flightLogicalOf (copy), strikeFor (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), pickBait (copy), takeBestBait (copy), autoLoadBait (copy), findRodAttachment (copy), buildBait (copy), buildBeam (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy)
    local Replica = require(game.ServerScriptService.Modules.Replica)
    local Bait = Replica.Token("Bait")
    local v71 = WaitFor.Path(workspace, { "Water", "Water" })
    local BasePart = v71 and v71:FindFirstChildWhichIsA("BasePart")

    if not BasePart then
        workspace:SetAttribute("ThrowDisabled", true)
        warn("[ThrowRod] Water.Water missing -- server rod handling is disabled")

        return
    end

    workspace:SetAttribute("ThrowDisabled", false)

    local CAST_AXIS, CAST_RIGHT = Sea.CAST_AXIS, Sea.CAST_RIGHT
    local v72 = BasePart.Position.Y + BasePart.Size.Y / 2
    local t11 = {}

    local function throwAreaFor(p50) -- line: 551
        -- upvalues: p49 (copy), CAST_RIGHT (copy), t11 (copy)
        local v73 = p49.Config.WorldsConfig.KeyFromUIName(p50.World or "")

        if v73 then
            local v74 = t11[v73]

            if v74 and v74.Area.Parent then
                return v74
            end

            local v75 = p49.Modules.World.WorldFolder.ForKey(v73)
            local Interactable = v75 and v75:FindFirstChild("Interactable")
            local Throw = Interactable and Interactable:FindFirstChild("Throw")

            if Throw then
                local BoundingBox, BoundingBox2 = Throw:GetBoundingBox()
                local t12 = {
                    Area = Throw,
                    CFrame = BoundingBox,
                    HalfWidth = math.abs((CAST_RIGHT:Dot(BoundingBox.RightVector))) * BoundingBox2.X / 2 + math.abs((CAST_RIGHT:Dot(BoundingBox.UpVector))) * BoundingBox2.Y / 2 + math.abs((CAST_RIGHT:Dot(BoundingBox.LookVector))) * BoundingBox2.Z / 2
                }

                t11[v73] = t12

                return t12
            end

            t11[v73] = nil
        end

        return nil
    end

    local t13 = {}
    local t14 = {}
    local v81
    local t15 = {}
    local t16 = {}
    local t17 = {}
    local n3 = 0
    local DoubleSpeedConfig = p49.Config.DoubleSpeedConfig
    local t18 = {}

    local function castSpeed(p51) -- line: 590
        -- upvalues: DoubleSpeedConfig (copy), t18 (copy)
        return DoubleSpeedConfig.Scale(t18[p51])
    end

    local function castTargetSpeed(p52) -- line: 594
        -- upvalues: DoubleSpeedConfig (copy), t18 (copy)
        return DoubleSpeedConfig.Target(t18[p52])
    end

    p49.Events.Server("DoubleSpeed"):Connect(function(p53, p54) -- line: 598
        -- upvalues: p49 (copy), DoubleSpeedConfig (copy), t18 (copy)
        local v82 = t18[p53]

        if not v82 then
            v82 = DoubleSpeedConfig.New()
            t18[p53] = v82
        end

        local v83 = p54 == true

        if v83 == v82.Enabled then
            return
        end

        if v83 then
            local Profile = p49.Server.ProfileStore:GetProfile(p53, nil, true)

            if not Profile or not Profile.Data.IsInGroup then
                return
            end
        end

        DoubleSpeedConfig.Flip(v82, v83)
    end)

    local function rodPower(p55, p56) -- line: 617
        -- upvalues: p49 (copy)
        local Luck = p55 and p55.Luck or 0
        local Strength = p55 and p55.Strength or 0

        return Luck, Strength, (p49.Config.WorldsConfig.RodFactor(math.max(p49.Config.WorldsConfig.HomeOf(p55 and p55.RequiredWorld), p49.Config.WorldsConfig.HomeOf(p55 and p55.FullPowerThrough)), p56))
    end

    local function standingLuck(p57, p58, p59, p60, p61, p62) -- line: 630
        -- upvalues: p49 (copy), Trail (copy)
        local v86 = p60 / 100
        local v87 = p49.Config.LevelConfig.LuckForLevel(p58.Data.Level) / 100
        local v88 = p49.Config.ReferralConfig.LuckFor(p58.Data)
        local v89 = p49.Config.BigMouthConfig.LuckFor(p58.Data)
        local v90 = p49.Server.Controllers.Social.Party:LuckBonus(p57)
        local Luck = p49.Modules.Items.Enchant.Add(p58.Data, "Luck")
        local v91 = p59 + v86
        local v92 = p58.Data.Gamepasses or {}
        local v93 = v91 + v87 + v88 + v89 + v90 + Luck
        local Config = p49.Config
        local Data = p58.Data
        local Luck2 = Config.SkinBoostConfig.WornMultiplier(Data, "Luck")
        local Luck3 = Config.PetBoostConfig.EquippedMultiplier(Data, "Luck")
        local v94 = Trail.Luck(Data)
        local v95 = 1 + (Luck2 - 1) + (Luck3 - 1) + (v94 - 1)
        local Luck4 = p49.Config.StreakConfig.Multiplier(p61, "Luck")
        local v96 = p49.Config.LuckConfig.MultiplierFor(v92)
        local v97 = p49.Config.PotionConfig.LuckBonus(p58.Data)
        local v98 = workspace:GetAttribute("ServerLuck") or 1
        local v99 = ((v93 + 1) * v95 * Luck4 * v96 + v97) * v98

        if p62 then
            local n4 = 1

            local function step(p63, p64) -- line: 655
                -- upvalues: p62 (copy), n4 (ref)
                n4 = p64
                table.insert(p62, {
                    p63,
                    p64
                })
            end

            n4 = 1
            table.insert(p62, {
                "Base",
                1
            })

            local v100 = n4 + p59

            n4 = v100
            table.insert(p62, {
                "Rod",
                v100
            })

            local v101 = n4 + v86

            n4 = v101
            table.insert(p62, {
                "Bait",
                v101
            })

            local v102 = n4 + v87

            n4 = v102
            table.insert(p62, {
                "Level",
                v102
            })

            local v103 = n4 + v88

            n4 = v103
            table.insert(p62, {
                "Referral",
                v103
            })

            local v104 = n4 + v89

            n4 = v104
            table.insert(p62, {
                "BigMouth",
                v104
            })

            local v105 = n4 + v90

            n4 = v105
            table.insert(p62, {
                "Party",
                v105
            })

            local v106 = n4 + Luck

            n4 = v106
            table.insert(p62, {
                "Enchant",
                v106
            })

            local v107 = n4
            local v108 = v107 * Luck2

            n4 = v108
            table.insert(p62, {
                "Skin",
                v108
            })

            local v109 = v107 * (Luck2 + Luck3 - 1)

            n4 = v109
            table.insert(p62, {
                "Pet",
                v109
            })

            local v110 = v107 * v95

            n4 = v110
            table.insert(p62, {
                "Trail",
                v110
            })

            local v111 = n4 * Luck4

            n4 = v111
            table.insert(p62, {
                "Streak",
                v111
            })

            local v112 = n4 * v96

            n4 = v112
            table.insert(p62, {
                "Passes",
                v112
            })

            local v113 = n4 + v97

            n4 = v113
            table.insert(p62, {
                "Potion",
                v113
            })
            n4 = v99
            table.insert(p62, {
                "Server",
                v99
            })
        end

        return v99
    end

    local v114 = false

    local function publishLuck(p65) -- line: 681
        -- upvalues: p49 (copy), rodPower (copy), standingLuck (copy), v114 (ref), pickBait (copy)
        local function v115() -- line: 682
            -- upvalues: p65 (copy), p49 (copy), rodPower (copy), standingLuck (copy), pickBait (copy)
            local Profile = p49.Server.ProfileStore:GetProfile(p65, nil, true)

            if not Profile then
                return
            end

            local Data = Profile.Data
            local v116 = p49.Config.WorldsConfig.ForPlayerData(Data)
            local v117 = p49.Config.WorldsConfig.KeyFromUIName(Data.World or "") or "World 1"
            local v119, _, v120 = rodPower(p49.Content.Item.Rod:Get(Data.RodEquipped or "Wooden Rod", true), v116.WorldNumber)

            if p49.Config.EventGearConfig.CursedHere(Data, Data.RodEquipped or "Wooden Rod") then
                v119 = 0
            end

            local _, v121 = pickBait(p49, Data, v117)
            local v122 = p49.Server.Controllers.Progression.Streak:Get(p65)
            local t35 = {}
            local v123 = standingLuck(p65, Profile, v119 * v120 / 100, v121, v122, t35)

            for _, v124 in ipairs(t35) do
                if v124[1] == "Potion" then
                    v123 = v124[2]
                end
            end

            p65:SetAttribute("TotalLuck", math.round(v123 * 100) / 100)

            local t36 = {}
            local n5 = 0

            for _, v126 in ipairs(t35) do
                local v128 = math.round(v126[2] * 100)

                if v128 ~= n5 then
                    table.insert(t36, string.format("%s:%d", v126[1], v128 - n5))
                end

                n5 = v128
            end

            p65:SetAttribute("TotalLuckParts", table.concat(t36, ";"))
        end

        local ok, result = pcall(v115)

        if not ok and not v114 then
            v114 = true
            warn(string.format("total_luck_publish_failed: %s", (tostring(result))))
        end
    end

    task.spawn(function() -- line: 723
        -- upvalues: publishLuck (copy), Players (copy)
        while true do
            task.wait(3)

            for _, player in ipairs(Players:GetPlayers()) do
                publishLuck(player)
            end
        end
    end)

    local function refuse(p66, p67) -- line: 732
        -- upvalues: p49 (copy), t17 (copy)
        p49.Modules.Fishing.ThrowCodes.Report("server", p67, {
            Key = p66.UserId
        })
        p49.Events.Server("ThrowRod"):Fire(true, p66, "Refused", p67, t17[p66])
    end

    local ThrowSuspect = require(game.ServerScriptService.Modules.ThrowSuspect)
    local PlayerFlags = require(game.ServerScriptService.Modules.PlayerFlags)
    local RareRejects = require(game.ServerScriptService.Modules.RareRejects)

    local function suspect(p68, p69) -- line: 741
        -- upvalues: ThrowSuspect (copy)
        ThrowSuspect.Report(p68, p69)
    end

    local function inGrace(p70, p71) -- line: 745
        local v132 = math.clamp(p70:GetNetworkPing() * 2 + 0.25, 1, 2)

        return p71.windowClosedAt ~= nil and os.clock() - p71.windowClosedAt <= v132
    end

    local function hookWindowOpen(p72, p73, p74) -- line: 750
        if p74.collectAll or p73.windowOpen then
            return true
        end

        local v134 = math.clamp(p72:GetNetworkPing() * 2 + 0.25, 1, 2)

        return p73.windowClosedAt ~= nil and os.clock() - p73.windowClosedAt <= v134
    end

    local function rareTrail(p75, p76) -- line: 757
        -- upvalues: p49 (copy), t1 (copy)
        local v135 = type(p76) == "number" and p75.names[p76]

        if not v135 then
            return nil
        end

        if p75.boss ~= p76 then
            local v136 = p49.Content.Item.Fish.Items[v135]

            if not v136 or not t1[v136.Rarity] then
                return nil
            end
        end

        p75.rare = p75.rare or {}

        local v137 = p75.rare[p76]

        if not v137 then
            v137 = {
                Steps = {}
            }
            p75.rare[p76] = v137
        end

        return v137
    end

    local function rareStep(p77, p78, p79, p80) -- line: 777
        -- upvalues: rareTrail (copy)
        local v138 = rareTrail(p77, p78)

        if v138 and not (v138.Settled or #v138.Steps >= 12) then
            table.insert(v138.Steps, p79)

            if p80 and not v138.Detail then
                v138.Detail = string.sub(p80, 1, 200)
            end
        end
    end

    local function phaseName(p81) -- line: 788
        -- upvalues: t3 (copy)
        if p81 == nil then
            return "plain"
        end

        if t3[p81] then
            return p81
        end

        return "other"
    end

    local function writeRare(p82, p83, p84) -- line: 798
        -- upvalues: p49 (copy), RareRejects (copy), t2 (copy)
        if p83 and p83.rare then
            local Profile = p49.Server.ProfileStore:GetProfile(p82, nil, true)

            for v139, v140 in pairs(p83.rare) do
                local v141 = p83.claimed[v139] and p83.granted

                if not v140.Settled then
                    if v141 then
                        if v140.LeftBag then
                            v140.Settled = true

                            local v142 = v140.LeftBag

                            if not v142 then
                                for _, v143 in ipairs(v140.Steps) do
                                    if not t2[v143] then
                                        v142 = v143
                                        break
                                    end
                                end
                            end

                            if not v142 then
                                v142 = p84 or (if table.find(v140.Steps, "fight") and not table.find(v140.Steps, "won") then "won_missing" elseif v140.InClaim then "claim_skipped" else "claim_missing")
                            end

                            local v144 = p83.names[v139]
                            local v145 = p49.Content.Item.Fish.Items[v144]

                            RareRejects.Record(p82, Profile, {
                                Throw = p83.throwId,
                                Fish = v144,
                                Rarity = if p83.boss == v139 then "Exclusive" else v145 and v145.Rarity,
                                World = p83.roll and p83.roll.worldNumber,
                                Reason = v142,
                                Steps = v140.Steps,
                                Detail = v140.Detail,
                                Errors = v140.Errors
                            })
                        end
                    else
                        v140.Settled = true

                        local v146

                        for _, v147 in ipairs(v140.Steps) do
                            if not t2[v147] then
                                v146 = v147
                                break
                            end
                        end

                        if not v146 then
                            v146 = p84 or (if table.find(v140.Steps, "fight") and not table.find(v140.Steps, "won") then "won_missing" elseif v140.InClaim then "claim_skipped" else "claim_missing")
                        end

                        local v148 = p83.names[v139]
                        local v149 = p49.Content.Item.Fish.Items[v148]

                        RareRejects.Record(p82, Profile, {
                            Throw = p83.throwId,
                            Fish = v148,
                            Rarity = if p83.boss == v139 then "Exclusive" else v149 and v149.Rarity,
                            World = p83.roll and p83.roll.worldNumber,
                            Reason = v146,
                            Steps = v140.Steps,
                            Detail = v140.Detail,
                            Errors = v140.Errors
                        })
                    end
                end
            end
        end
    end

    local function settleRare(p85, p86, p87) -- line: 844
        -- upvalues: writeRare (copy)
        local ok, result = pcall(writeRare, p85, p86, p87)

        if not ok then
            warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p85.Name, (tostring(result))))
        end
    end

    local function rareError(p88, p89, p90, p91, p92) -- line: 851
        -- upvalues: RareRejects (copy), rareTrail (copy), writeRare (copy)
        local v150 = tostring(p91)

        RareRejects.Error(p90, v150)

        if not p89 then
            return
        end

        if p92 ~= nil then
            local v151 = p90 .. "_error"
            local v152 = rareTrail(p89, p92)

            if v152 and not v152.Settled and not (#v152.Steps >= 12) then
                table.insert(v152.Steps, v151)
            end
        end

        local v154 = string.sub(string.format("%s: %s", p90, string.split(v150, "\n")[1]), 1, 200)

        for v155, v156 in pairs(p89.rare or {}) do
            if not v156.Settled and (p92 == nil or v155 == p92) then
                v156.Errors = v156.Errors or {}

                if #v156.Errors < 3 then
                    table.insert(v156.Errors, v154)
                end
            end
        end

        if p89.claimDone and (p90 == "claim" or p90 == "settle") then
            local claim_error, claim_error2 = pcall(writeRare, p88, p89, "claim_error")

            if not claim_error then
                warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p88.Name, (tostring(claim_error2))))
            end
        end
    end

    local function setCasting(p93, p94) -- line: 875
        -- upvalues: p49 (copy)
        local Fishing = p49.Server.Controllers.Fishing.Fishing

        if Fishing and Fishing.SetCasting then
            Fishing:SetCasting(p93, p94)
        end

        p49.Server.Controllers.Boat:SetCasting(p93, p94, true)
    end

    local function clear(p95) -- line: 883
        -- upvalues: p49 (copy), t13 (copy)
        local v157 = t13[p95]

        if not v157 then
            return
        end

        t13[p95] = nil

        local Fishing = p49.Server.Controllers.Fishing.Fishing

        if Fishing and Fishing.SetCasting then
            Fishing:SetCasting(p95, false)
        end

        p49.Server.Controllers.Boat:SetCasting(p95, false, true)

        if v157.replica then
            local function v158() -- line: 892
                -- upvalues: v157 (copy)
                v157.replica:Destroy()
            end

            pcall(v158)
        end

        if v157.bait and v157.bait.Parent then
            v157.bait:Destroy()
        end
    end

    local t39 = {}
    local t40 = {}

    Players.PlayerRemoving:Connect(function(p96) -- line: 904
        -- upvalues: t14 (copy), t15 (copy), t16 (copy), t17 (copy), t18 (copy), writeRare (copy), clear (copy), t39 (copy), t40 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy)
        clear(p96)

        local v159 = t14[p96]

        if v159 and not v159.claimDone then
            local player_left, player_left2 = pcall(writeRare, p96, v159, "player_left")

            if not player_left then
                warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p96.Name, (tostring(player_left2))))
            end
        end

        t14[p96] = nil
        t15[p96] = nil
        t16[p96] = nil
        t17[p96] = nil
        t39[p96.UserId] = nil
        t40[p96.UserId] = nil
        t6[p96.UserId] = nil
        t7[p96.UserId] = nil
        t8[p96.UserId] = nil
        t9[p96.UserId] = nil
        t18[p96] = nil
    end)

    local function showcaseHold(p97, p98, p99) -- line: 923
        -- upvalues: p49 (copy)
        local RareShowcaseConfig = p49.Config.RareShowcaseConfig

        if not (p98.hooked and p99 and p99.names) then
            return 0
        end

        local Profile = p49.Server.ProfileStore:GetProfile(p97, nil, true)

        Profile = Profile and Profile.Data.Settings and Profile.Data.Settings.RareCutscene

        local n6 = 0
        local v160

        for v161 in pairs(p98.hooked) do
            local v162 = p49.Content.Item.Fish:Get(p99.names[v161], true)
            local v163 = if p99.boss == v161 then "Exclusive" else v162 and v162.Rarity
            local v164 = v163 and RareShowcaseConfig.Hold[v163]

            if v164 and n6 < v164 then
                v160 = v163
                n6 = v164
            end
        end

        if n6 <= 0 or not RareShowcaseConfig.Shows(Profile, v160) then
            return 0
        end

        return (math.min(n6 + RareShowcaseConfig.ServerMargin, RareShowcaseConfig.MaxHold))
    end

    local function purchasePaused(p100, p101, p102) -- line: 947
        if p100:GetAttribute("PendingPurchase") ~= true then
            return false
        end

        local v166 = p101.purchaseHeld or 0

        if v166 >= 60 then
            return false
        end

        p101.purchaseHeld = v166 + p102

        return true
    end

    local function castFrame(p103, p104, p105, p106) -- line: 959
        -- upvalues: t14 (copy), DoubleSpeedConfig (copy), t18 (copy)
        if p103:GetAttribute("PendingPurchase") == true then
            local v167 = p104.purchaseHeld or 0

            if not (v167 >= 60) then
                p104.purchaseHeld = v167 + p105

                return 0
            end
        end

        if not p106 then
            return p105
        end

        local v168 = DoubleSpeedConfig.Scale(t18[p103])

        if v168 <= 1 then
            return p105
        end

        local v169 = t14[p103]

        if v169 then
            v169.timeSaved = (v169.timeSaved or 0) + p105 * (v168 - 1)
        end

        return p105 * v168
    end

    local function waitCast(p107, p108, p109, p110, p111) -- line: 977
        -- upvalues: t14 (copy), DoubleSpeedConfig (copy), t18 (copy), RunService (copy)
        local v170 = p109 or 0
        local elapsed = os.clock()

        while v170 > 0 and (not p111 or not p111()) do
            RunService.Heartbeat:Wait()

            local elapsed2 = os.clock()
            local v171 = elapsed2 - elapsed

            elapsed = elapsed2

            local v172

            if p107:GetAttribute("PendingPurchase") == true then
                local v173 = p108.purchaseHeld or 0

                if v173 >= 60 then
                    v172 = false
                else
                    v172 = true
                    p108.purchaseHeld = v173 + v171
                end
            else
                v172 = false
            end

            local v174

            if v172 then
                v174 = 0
            else
                v174 = v171

                if p110 then
                    local v175 = DoubleSpeedConfig.Scale(t18[p107])

                    if not (v175 <= 1) then
                        local v176 = t14[p107]

                        if v176 then
                            v176.timeSaved = (v176.timeSaved or 0) + v171 * (v175 - 1)
                        end

                        v174 = v171 * v175
                    end
                end
            end

            v170 -= v174
        end
    end

    local function lateFightPossible(p112, p113) -- line: 990
        if not p113 or not p113.fightRequired or p113.collectAll then
            return false
        end

        for v177 in pairs(p113.fightRequired) do
            if (not p112.hooked or not p112.hooked[v177]) and (not p113.fight or not p113.fight[v177]) then
                return true
            end
        end

        return false
    end

    local function lateFightGrace(p114) -- line: 1001
        local function v178() -- line: 1002
            -- upvalues: p114 (copy)
            return p114:GetNetworkPing()
        end

        local ok, result = pcall(v178)

        if not ok or type(result) ~= "number" then
            result = 0
        end

        return (math.clamp(result + 0.15, 0.2, 0.75))
    end

    local function runSequence(p115, p116, p117, p118) -- line: 1008
        -- upvalues: p49 (copy), t13 (copy), t14 (copy), v81 (ref), t15 (copy), showcaseHold (copy), waitCast (copy), lateFightPossible (copy), Exact (copy), RunService (copy)
        local function alive() -- line: 1009
            -- upvalues: p115 (copy), p116 (copy), p117 (copy), t13 (copy)
            if p116.bait ~= p117 or p117.Parent == nil then
                return false
            end

            return t13[p115] == p116
        end

        waitCast(p115, p116, p116.arcDuration + (p116.totalBounceTime or 0), true)

        if p116.bait ~= p117 or p117.Parent == nil or t13[p115] ~= p116 then
            return
        end

        local diveDuration = p116.diveDuration

        if not diveDuration then
            diveDuration = math.clamp(p118 / 70, 0.15, 1)
        end

        waitCast(p115, p116, diveDuration)

        if p116.bait ~= p117 or p117.Parent == nil or t13[p115] ~= p116 then
            return
        end

        if (p116.holdDuration or 0) > 0 then
            waitCast(p115, p116, p116.holdDuration)

            if p116.bait ~= p117 or p117.Parent == nil or t13[p115] ~= p116 then
                return
            end
        end

        local pullUpDuration = p116.pullUpDuration

        if not pullUpDuration then
            pullUpDuration = math.max(p118 / 10, 0.5)
        end

        p116.windowOpen = true
        p49.Events.Server("ThrowRod"):Fire(true, p115, "Catch", true)

        local elapsed = os.clock()
        local elapsed2 = elapsed
        local v182

        while true do
            local elapsed3, v183, v184, v185

            if p116.bait == p117 and p117.Parent ~= nil and t13[p115] == p116 then
                elapsed3 = os.clock()
                v183 = elapsed3 - elapsed2

                if p116.Reel then
                    v185 = true
                else
                    if p115:GetAttribute("PendingPurchase") == true then
                        local v186 = p116.purchaseHeld or 0

                        if v186 >= 60 then
                            v184 = false
                        else
                            v184 = true
                            p116.purchaseHeld = v186 + v183
                        end
                    else
                        v184 = false
                    end

                    v185 = false
                end
            else
                v185 = true
            end

            if v185 then
                break
            end

            local v187 = false
            local v188 = false
            local v189 = false
            local v190 = false
            local v191 = false
            local v192 = false
            local v193 = false

            if v184 then
                v188 = true
            else
                v187 = true
            end

            if v187 then
                if p116.fightUntil then
                    v189 = true
                else
                    v190 = true
                end
            end

            v187 = false

            if v189 then
                if elapsed3 < p116.fightUntil then
                    v187 = true
                else
                    v190 = true
                end
            end

            v189 = false

            if v187 then
                if (p116.fightHeld or 0) < 90 then
                    v189 = true
                else
                    v190 = true
                end
            end

            v187 = false

            local v194, v195

            if v190 then
                if pullUpDuration <= elapsed3 - elapsed then
                    v187 = true
                else
                    v194 = elapsed
                    v195 = v182
                    v193 = false
                end
            end

            v190 = false

            local v196

            if v187 then
                if v182 then
                    v196 = v182
                    v191 = true
                else
                    v190 = true
                end
            end

            v187 = false

            if v190 then
                if lateFightPossible(p116, t14[p115]) then
                    v187 = true
                else
                    v196 = v182
                    v191 = true
                end
            end

            v190 = false

            local result

            if v187 then
                local function v197() -- line: 1002
                    -- upvalues: p115 (copy)
                    return p115:GetNetworkPing()
                end

                local ok

                ok, result = pcall(v197)

                if ok then
                    v190 = true
                else
                    v192 = true
                end
            end

            v187 = false

            if v190 then
                if type(result) == "number" then
                    v187 = true
                else
                    v192 = true
                end
            end

            v190 = false

            local v198

            if v192 then
                v198 = 0
                v190 = true
            end

            if v187 then
                v198 = result
                v190 = true
            end

            if v190 then
                v196 = elapsed3 + math.clamp(v198 + 0.15, 0.2, 0.75)
                v191 = true
            end

            v190 = false

            if v191 then
                if v196 then
                    v190 = true
                else
                    v193 = true
                end
            end

            if v190 then
                if v196 <= elapsed3 then
                    v193 = true
                else
                    v194 = elapsed
                    v195 = v196
                    v193 = false
                end
            end

            if v189 then
                v194 = elapsed + v183
                p116.fightHeld = (p116.fightHeld or 0) + v183
                v195 = v182
                v193 = false
            end

            if v188 then
                v194 = elapsed + v183
                v195 = v182
                v193 = false
            end

            if v193 then
                break
            end

            v182 = v195
            RunService.Heartbeat:Wait()
            elapsed = v194
            elapsed2 = elapsed3
        end

        if p116.bait == p117 and p117.Parent ~= nil and t13[p115] == p116 then
            local v201 = math.clamp((os.clock() - elapsed) / pullUpDuration, 0, 1)
            local v202 = if p116.reelEarly then 90 else 70
            local v203 = p118 * (1 - v201) / v202

            p116.windowOpen = false
            p116.windowClosedAt = os.clock()
            p49.Events.Server("ThrowRod"):Fire(true, p115, "Catch", false, v203)

            if v203 > 0 then
                waitCast(p115, p116, v203)

                if p116.bait ~= p117 or p117.Parent == nil or t13[p115] ~= p116 then
                    return
                end
            end

            local v204 = showcaseHold(p115, p116, t14[p115])

            if v204 > 0 then
                waitCast(p115, p116, v204, nil, function() -- line: 1077
                    -- upvalues: p116 (copy)
                    return p116.showcaseSkip == true
                end)

                if p116.bait ~= p117 or p117.Parent == nil or t13[p115] ~= p116 then
                    return
                end
            end

            if p116.replica and p116.replica:IsActive() then
                p116.replica:SetValues({}, {
                    State = "Returning",
                    ReturnAt = Exact()
                })
            end

            waitCast(p115, p116, p116.returnDuration or 1)

            if p116.bait == p117 and p117.Parent ~= nil and t13[p115] == p116 then
                local v205 = t14[p115]

                if v205 and v205.throwId == p116.throwId then
                    v205.landedAt = os.clock()
                    task.delay(15, function() -- line: 1097
                        -- upvalues: p115 (copy), v205 (copy), t14 (copy), v81 (ref)
                        if t14[p115] == v205 then
                            v81(p115, v205)
                        end
                    end)
                end

                p49.Events.Server("ThrowRod"):Fire(true, p115, "Landed")

                local Profile = p49.Server.ProfileStore:GetProfile(p115, nil, true)
                local castDistance = p116.castDistance

                if Profile and (p116.bounceCount or 0) > 0 then
                    p49.Server.Controllers.Progression.Stats:Record(Profile, {
                        Bounces = p116.bounceCount
                    })
                end

                local v206 = t14[p115]

                if Profile then
                    if v206 and v206.ability then
                        p49.Server.Controllers.Progression.Stats:Record(Profile, {
                            AbilityCasts = 1
                        })
                    end

                    if castDistance then
                        local v207 = castDistance + (p116.boatSkip or 0)
                        local recordKey = p116.recordKey

                        if recordKey and v207 == v207 and v207 > 0 and v207 <= 90500 then
                            p49.Server.Controllers.Progression.Achievement:Throw(Profile, v207)

                            local WorldsConfig = p49.Config.WorldsConfig
                            local v208 = WorldsConfig.ThrowRecord(Profile.Data, recordKey)
                            local t41 = {}

                            if v208 < v207 then
                                t41.LongestThrow = v207
                                t41.LongestThrowByWorld = {
                                    [recordKey] = v207
                                }
                            end

                            if p116.ranked and WorldsConfig.RankedThrow(Profile.Data, recordKey) < v207 then
                                t41.RankedThrowByWorld = {
                                    [recordKey] = v207
                                }
                            end

                            if next(t41) then
                                p49.Server.Controllers.Progression.Stats:Record(Profile, nil, t41)
                            end

                            p49.Server.Controllers.Progression.Leaderboard:Throw(p115, Profile, recordKey, v207, v208, p116.ranked)

                            if v208 < v207 then
                                local ThrowRecord = p49.Events.Server("ThrowRecord")

                                for _, v209 in ipairs(p49.Server.Controllers.Islands:Sharing(p115)) do
                                    ThrowRecord:Fire(true, v209, p115, v207)
                                end

                                t15[p115] = 5
                            end
                        elseif recordKey then
                            warn(string.format("throw_record_rejected: %s %s", p115.Name, (tostring(v207))))
                        end
                    end
                end
            end
        end
    end

    function t5.CanApply(p119) -- line: 1147
        -- upvalues: t13 (copy), t14 (copy)
        local v210 = t13[p119]

        if v210 == nil or t14[p119] == nil or v210.replica == nil then
            return false
        end

        return (v210.replica:IsActive())
    end

    local function refundable(p120, p121) -- line: 1152
        p120.refundable = p120.refundable or {}
        p120.refundable[p121] = (p120.refundable[p121] or 0) + 1
    end

    function t5.ApplyProduct(p122, p123) -- line: 1157
        -- upvalues: p49 (copy), t13 (copy), t14 (copy), CatchFight (copy), t5 (copy)
        if not t5.CanApply(p122) then
            return false
        end

        local v211 = t14[p122]

        if p123 == "More Fish" then
            local roll = v211.roll

            if not roll then
                return false
            end

            local Fish = p49.Content.Item.Fish
            local v214 = Fish:RollSchool(math.max(1, (math.floor(v211.schoolCount * 0.3 + 0.5))), roll.luckMulti, roll.worldNumber, roll.depth, roll.depthScale)

            p49.Config.ThanksgivingConfig.Swap(v214, Fish.Items)

            if #v214 == 0 then
                return false
            end

            local v215 = v211.schoolCount + #(v211.specials or {}) + (v211.extraCount or 0)
            local Mutation = p49.Server.Controllers.Mutation
            local t42 = {
                names = {},
                sizes = {},
                mutations = {},
                from = v215
            }

            for v216, v217 in ipairs(v214) do
                local v218 = v215 + v216
                local v219 = Fish:Get(v217, true)
                local v220 = t5.RollSize(v219, roll.sizeEnchant)
                local v221 = Mutation and Mutation:Random(roll.mutationOdds) or nil
                local v222 = v221 and v221[1] or false

                if v222 and not Fish:CanMutate(v217) then
                    v222 = false
                end

                v211.names[v218] = v217
                v211.sizes[v218] = v220
                v211.mutations[v218] = v222

                local v223 = CatchFight.Required(v219)

                if v223 then
                    v211.fightRequired = v211.fightRequired or {}
                    v211.fightRequired[v218] = v223
                end

                local names, sizes, mutations = t42.names, t42.sizes, t42.mutations

                names[v216] = v217
                sizes[v216] = v220
                mutations[v216] = v222
            end

            v211.extraCount = (v211.extraCount or 0) + #v214
            v211.capBonus = (v211.capBonus or 0) + #v214
            v211.refundable = v211.refundable or {}
            v211.refundable[p123] = (v211.refundable[p123] or 0) + 1
            p49.Events.Server("ThrowRod"):Fire(true, p122, "MoreFish", t42)
        elseif p123 == "Collect All" then
            if v211.collectAll then
                return false
            end

            v211.collectAll = true
            v211.refundable = v211.refundable or {}
            v211.refundable[p123] = (v211.refundable[p123] or 0) + 1
            p49.Events.Server("ThrowRod"):Fire(true, p122, "CollectAll")
        elseif p123 == "Freeze Fish" then
            if v211.freeze then
                return false
            end

            v211.freeze = true
            v211.refundable = v211.refundable or {}
            v211.refundable[p123] = (v211.refundable[p123] or 0) + 1
            p49.Events.Server("ThrowRod"):Fire(true, p122, "FreezeFish")
        else
            if p123 ~= "Mutation Luck" then
                return false
            end

            local roll = v211.roll
            local Mutation = p49.Server.Controllers.Mutation

            if not (roll and Mutation) then
                return false
            end

            local v224 = t13[p122].hooked or {}
            local t43 = {}

            for v225, v226 in pairs(v211.names) do
                if not v224[v225] and v211.boss ~= v225 and not v211.mutations[v225] then
                    local v227 = Mutation:Random(roll.mutationOdds * 3)
                    local v228 = v227 and v227[1]

                    if v228 and p49.Content.Item.Fish:CanMutate(v226) then
                        v211.mutations[v225] = v228
                        table.insert(t43, {
                            v225,
                            v228
                        })
                    end
                end
            end

            if #t43 == 0 then
                local t45 = {}

                for v229, v230 in pairs(v211.names) do
                    if not v224[v229] and v211.boss ~= v229 and not v211.mutations[v229] and p49.Content.Item.Fish:CanMutate(v230) then
                        table.insert(t45, v229)
                    end
                end

                if #t45 > 0 then
                    local v231 = t45[math.random(#t45)]
                    local v232

                    for _ = 1, 60 do
                        local v233 = Mutation:Random(roll.mutationOdds * 3)

                        v232 = v233 and v233[1]

                        if v232 then
                            break
                        end
                    end

                    if not v232 then
                        local v234 = Mutation:Random(1E+06)

                        v232 = v234 and v234[1]
                    end

                    if v232 then
                        v211.mutations[v231] = v232
                        table.insert(t43, {
                            v231,
                            v232
                        })
                    end
                end
            end

            p49.Events.Server("ThrowRod"):Fire(true, p122, "Mutations", t43)
        end

        return true
    end

    function t5.ApplyCharge(p124, p125) -- line: 1272
        -- upvalues: t14 (copy), t5 (copy)
        local v235 = t14[p124]

        if not (v235 and t5.CanApply(p124)) then
            return false, nil
        end

        v235.chargesUsed = v235.chargesUsed or {}

        if v235.chargesUsed[p125] then
            return false, "Used"
        end

        if not t5.ApplyProduct(p124, p125) then
            return false, nil
        end

        v235.chargesUsed[p125] = true

        return true, nil
    end

    p49.Events.Server("ThrowRod"):Connect(function(p126, p127, p128) -- line: 1288
        -- upvalues: p49 (copy), Replica (copy), Bait (copy), CAST_AXIS (copy), CAST_RIGHT (copy), v72 (copy), throwAreaFor (copy), t13 (copy), t14 (copy), v81 (ref), t15 (copy), t16 (copy), t17 (copy), n3 (ref), DoubleSpeedConfig (copy), t18 (copy), rodPower (copy), standingLuck (copy), publishLuck (copy), refuse (copy), PlayerFlags (copy), writeRare (copy), rareError (copy), clear (copy), t39 (copy), t40 (copy), runSequence (copy), Exact (copy), Players (copy), Arc (copy), CatchFight (copy), Tutorial (copy), Trail (copy), castsFromWater (copy), flightLogicalOf (copy), strikeFor (copy), t4 (copy), takeBestBait (copy), autoLoadBait (copy), findRodAttachment (copy), buildBait (copy), buildBeam (copy), t5 (copy), t6 (copy), t7 (copy), t8 (copy), t9 (copy)
        t17[p126] = if type(p128) == "number" then p128 else nil

        local Character, Tool

        if type(p127) ~= "number" or p127 ~= p127 or p127 < 0 or p127 > 1 then
            refuse(p126, "bad_payload")
        else
            Character = p126.Character
            Tool = Character and Character:FindFirstChildOfClass("Tool")

            if Tool then
                local Profile = p49.Server.ProfileStore:GetProfile(p126)

                if Profile then
                    local v238 = Profile.Data.RodEquipped or "Wooden Rod"

                    if Tool.Name == v238 then
                        if p49.Config.EventGearConfig.CursedHere(Profile.Data, v238) then
                            refuse(p126, "wrong_rod")
                        else
                            local v239 = findRodAttachment(Tool)

                            if v239 then
                                local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
                                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                                local v240 = p49.Modules.World.WorldFolder.ForKey(p49.Config.WorldsConfig.KeyFromUIName(Profile.Data.World or "") or "World 1")
                                local WorldPosition = v240 ~= nil and v240:IsDescendantOf(workspace)

                                if not (HumanoidRootPart and castsFromWater(Character, HumanoidRootPart, Humanoid, WorldPosition)) then
                                    WorldPosition = p49.Server.Controllers.Fishing.Fishing
                                    v240 = p49.Server.Controllers.Boat

                                    local v241 = v240:CastBoat(p126)
                                    local v242 = 0

                                    if v241 then
                                        if not v240:IsStopped(v241) then
                                            refuse(p126, "boat_moving")

                                            return
                                        end

                                        v242 = v240:CastBonus(v241)
                                    elseif not WorldPosition.PlayersInThrowArea[p126] and not WorldPosition:IsInside(p126, p49.Modules.Fishing.ThrowArea.RELEASE_MARGIN) then
                                        refuse(p126, "left_area_on_release")

                                        return
                                    end

                                    if t13[p126] then
                                        refuse(p126, "already_active")
                                    else
                                        v240 = p49.Server.Controllers.Trade

                                        if not (v240 and v240.Sessions[p126]) then
                                            task.spawn(v81, p126, t14[p126])

                                            local function result() -- line: 1363
                                                -- upvalues: p126 (copy), p49 (copy)
                                                return p49.Services.Backpack:GetCap(p126)
                                            end

                                            local ok

                                            ok, result = pcall(result)

                                            if ok and result and result.Cap - result.Count <= 0 then
                                                refuse(p126, "bag_full")
                                            else
                                                result = throwAreaFor(Profile.Data)

                                                if result then
                                                    local _CFrame, v243 = result.CFrame, result.HalfWidth
                                                    local v244 = p49.Config.WorldsConfig.ForPlayerData(Profile.Data)
                                                    local v245 = p49.Config.WorldsConfig.KeyFromUIName(Profile.Data.World or "") or "World 1"
                                                    local v246 = v244.UpgradeEffect or 1
                                                    local v247 = p49.Config.UpgradesConfig.LevelsFor(Profile.Data, v245)
                                                    local v248 = p49.Config.UpgradesConfig.CapacityValue(v247.Capacity or 0, v246, v245) + p49.Modules.Items.Enchant.Add(Profile.Data, "HookSlots")
                                                    local v250 = math.floor((p49.Config.PotionConfig.Bonus(Profile.Data, "Capacity")))

                                                    v248 += v250

                                                    local v251, v252, v253 = rodPower(p49.Content.Item.Rod:Get(v238, true), v244.WorldNumber)
                                                    local v249 = t16[p126]
                                                    local v254 = v249 and v249[v244.WorldNumber]

                                                    if v249 then
                                                        v249[v244.WorldNumber] = nil
                                                    end

                                                    if v254 and t6[p126.UserId] then
                                                        v254 = nil
                                                    end

                                                    local ok, result2, v255

                                                    if v254 then
                                                        ok = v254.paid.baitLuck
                                                        result2 = v254.paid.baitWeight
                                                        v255 = v254.paid.baitName
                                                    else
                                                        if p49.Config.MomentsConfig.AutoLoadsBait(Profile.Data) then
                                                            ok, result2 = pcall(autoLoadBait, p49, p126, Profile, v245)

                                                            if not ok then
                                                                warn(string.format("bait_autoload_failed: %s", (tostring(result2))))
                                                            end
                                                        end

                                                        ok, result2, v255 = takeBestBait(p49, Profile, v245)
                                                    end

                                                    v249 = Profile.Data.Gamepasses or {}

                                                    local v256 = p49.Server.Controllers.Progression.Streak:Get(p126)
                                                    local v257 = standingLuck(p126, Profile, v251 * v253 / 100, ok, v256)

                                                    task.defer(publishLuck, p126)
                                                    v251 = if v254 then v254.golden else p49.Config.GoldenThrowConfig.NextIsGolden(Profile.Data)

                                                    if v251 then
                                                        v257 *= p49.Config.GoldenThrowConfig.MultiplierFor(Profile.Data)
                                                    end

                                                    local v258 = p49.Config.GoldenThrowConfig.NextIsSpike(Profile.Data)
                                                    local v259, v260

                                                    if v258 then
                                                        v259, v260 = p49.Config.GoldenThrowConfig.SpikeFor(Profile.Data)
                                                        v257 *= v260
                                                    end

                                                    v259 = if p49.Config.AbilityConfig.NextTriggers(Profile.Data) then p49.Config.AbilityConfig.Equipped(Profile.Data) else nil
                                                    v260 = p49.Config.AbilityConfig.Get(v259)

                                                    local Hooks = v260 and v260.Hooks or 0
                                                    local v261 = (Profile.Data.Tutorial or 0) == 6

                                                    if v261 then
                                                        v257 *= 2
                                                    end

                                                    local v262, v263 = p49.Config.BossRelicConfig.ThrowLuckBoost(Profile.Data)
                                                    local v264 = p49.Config.BossRelicConfig.ThrowDistance(v263)

                                                    if v254 then
                                                        v262 = v254.paid.relicLuck
                                                        v263 = nil
                                                        v264 = v254.paid.relicDistance or 1
                                                    end

                                                    v257 *= v262

                                                    if v263 then
                                                        Profile.Data.RelicCharges[v263] = p49.Config.BossRelicConfig.Charges(Profile.Data, v263) - 1
                                                        Profile:Replicate({
                                                            RelicCharges = Profile.Data.RelicCharges
                                                        })
                                                    end

                                                    if not v254 then
                                                        v257 = v257 * p49.Config.BossEventConfig.BellLuck(v245, nil, true) * p49.Server.Controllers.Raid:SurgeLuck(v245)
                                                    end

                                                    v263 = (if v249["More Mutation"] then 2 else 1) * (v260 and v260.MutationOdds or 1)
                                                    v249 = p49.Config.DayNightConfig

                                                    local v266 = if v249.At(Exact(), v244) == "Night" then v249.NightFishMultiplier else 1
                                                    local v265 = if p127 >= 0.4 and p127 < 0.55 then 2 elseif not (p127 >= 0.1 and p127 < 0.9) then 1 else 1.5

                                                    v249 = v265 >= 2
                                                    PlayerFlags.Throw(p126, Profile, p127, v249)

                                                    local v267 = p49.Modules.Items.Enchant.Best(Profile.Data, "QualityFloor")

                                                    if v267 then
                                                        v265 = math.max(v265, v267)
                                                    end

                                                    v267 = v247.Strength or 0

                                                    local v268 = v252 * v253
                                                    local v269 = p49.Config.UpgradesConfig.StrengthMultiplier(v267, v246)
                                                    local Distance = p49.Modules.Items.Enchant.Add(Profile.Data, "Distance")
                                                    local v270

                                                    if v241 then
                                                        v270 = 1
                                                    else
                                                        local v271 = WorldPosition:HitboxAt(p126, p49.Modules.Fishing.ThrowArea.RELEASE_MARGIN)

                                                        v270 = p49.Config.WorldGateConfig.ThrowBoost(v245, v271 and v271.Name)
                                                    end

                                                    WorldPosition = v265 * 25 * v269 * (1 + v268 / 100) * (1 + Distance) * v270 * v264 * (1 + (math.random() * 2 - 1) * 0.1)

                                                    if v261 then
                                                        WorldPosition *= 1.3
                                                    end

                                                    v269 = if not v249 or v261 then 1 else strikeFor(50 * v269 * (1 + v268 / 100) * (1 + Distance) * v270)
                                                    v268 = WorldPosition * v269
                                                    math.min(WorldPosition, 11700)

                                                    local ThrowBoost = Character:FindFirstChild("HumanoidRootPart")
                                                    local v273 = if ThrowBoost then ThrowBoost.Position.X else _CFrame.Position.X
                                                    local v272 = if ThrowBoost then ThrowBoost.Position.Z else _CFrame.Position.Z

                                                    v253 = Vector3.new(v273, v72, v272)

                                                    local n7 = 0
                                                    local v274

                                                    if ThrowBoost and not v241 then
                                                        v273 = (_CFrame.Position - v253):Dot(CAST_RIGHT)
                                                        v272 = v273 - v243
                                                        v274 = v273 + v243
                                                        n7 = math.clamp(0, v272, v274)
                                                    end

                                                    local v275 = CFrame.new(v253)

                                                    local function landingAt(p129) -- line: 1497
                                                        -- upvalues: n7 (ref), v275 (copy), CAST_AXIS (copy), CAST_RIGHT (copy)
                                                        return (v275 + CAST_RIGHT * n7 + CAST_AXIS * p129):PointToWorldSpace((Vector3.new(0, 1, 0)))
                                                    end

                                                    WorldPosition = v239.WorldPosition

                                                    local v276, v277

                                                    if v268 <= 11700 then
                                                        v273 = math.max(v268, 0)
                                                        v243 = math.min(if v273 < 110 then v273 ^ 2 * 0.03540353338991906 else v273 ^ 0.975 * 4.38, 40546.68244059479)
                                                    else
                                                        v276 = v268 / 11700
                                                        v273 = math.log(v276)
                                                        v277 = -v273 / 0.25
                                                        v276 = (1 - math.exp(v277)) * 0.09375
                                                        v274 = (v273 * 0.6 + 1 + v276) * 40546.68244059479
                                                        v243 = math.min(v274, 90000)
                                                    end

                                                    v273 = (((v275 + CAST_RIGHT * n7 + CAST_AXIS * v243):PointToWorldSpace((Vector3.new(0, 1, 0))) - WorldPosition) * Vector3.new(1, 0, 1)).Magnitude
                                                    v276 = 0.85 + math.random() * 0.35
                                                    v272, v274 = Arc.Solve(v273, Arc.APEX_RATIO * v276, Arc.APEX_FLOOR * v276)
                                                    v277 = workspace:FindFirstChild("Water")

                                                    local Water = v277 and v277:FindFirstChild("Water")

                                                    if Water then
                                                        local v279 = RaycastParams.new()

                                                        v279.FilterType = Enum.RaycastFilterType.Include
                                                        v279.FilterDescendantsInstances = { Water }
                                                        v279 = workspace:Raycast((v275 + CAST_RIGHT * n7 + CAST_AXIS * v243):PointToWorldSpace((Vector3.new(0, 1, 0))) + Vector3.new(0, 25, 0), Vector3.new(0, -100, 0), v279)
                                                        v273 = if v279 then v279.Position.Y else nil
                                                    else
                                                        v273 = nil
                                                    end

                                                    v277 = v247.Bounce or 0

                                                    local Interactions = p49.Config.WorldsConfig.ThrowRecord(Profile.Data)
                                                    local v280 = t15[p126] or 0
                                                    local v281, v282, v283, v284, v285

                                                    if v280 > 0 then
                                                        v284 = 0
                                                        v285 = 0
                                                        t15[p126] = v280 - 1
                                                    elseif Interactions > 0 then
                                                        local v286

                                                        if v242 > 0 then
                                                            v282 = flightLogicalOf(Interactions) / (v242 + 1)

                                                            if v282 <= 11700 then
                                                                v283 = math.max(v282, 0)
                                                                v281 = if v283 < 110 then v283 ^ 2 * 0.03540353338991906 else v283 ^ 0.975 * 4.38
                                                                v286 = math.min(v281, 40546.68244059479)
                                                            else
                                                                v281 = v282 / 11700
                                                                v283 = math.log(v281)
                                                                v281 = (1 - math.exp(-v283 / 0.25)) * 0.09375
                                                                v286 = math.min((v283 * 0.6 + 1 + v281) * 40546.68244059479, 90000)
                                                            end
                                                        else
                                                            v286 = Interactions
                                                        end

                                                        v285 = v286

                                                        if v243 < 40546.68244059479 then
                                                            v283 = (Interactions - (((v275 + CAST_RIGHT * n7 + CAST_AXIS * v243):PointToWorldSpace((Vector3.new(0, 1, 0))) - WorldPosition) * Vector3.new(1, 0, 1)).Magnitude) / Interactions
                                                            v284 = if v283 > 0 and v283 < 0.18 then 1 - v283 / 0.18 else 0
                                                        else
                                                            v284 = 0
                                                        end
                                                    else
                                                        v284 = 0
                                                        v285 = 0
                                                    end

                                                    Interactions = t9[p126.UserId]
                                                    v280 = Interactions ~= nil

                                                    if Interactions then
                                                        t9[p126.UserId] = nil
                                                    elseif v261 then
                                                        Interactions = 2
                                                    end

                                                    v282 = p49.Modules.Items.Enchant.Add(Profile.Data, "Bounces")

                                                    if v282 > 0 then
                                                        v281 = Interactions or 0
                                                        Interactions = math.max(v281, v282)
                                                    end

                                                    v282 = p49.Content.Item.Obstacle
                                                    v281 = {
                                                        MaxSpan = 90000,
                                                        Start = WorldPosition,
                                                        Landing = (v275 + CAST_RIGHT * n7 + CAST_AXIS * v243):PointToWorldSpace((Vector3.new(0, 1, 0))),
                                                        ArcHeight = v272,
                                                        ArcDuration = v274,
                                                        Origin = (v275 + CAST_RIGHT * n7 + CAST_AXIS * 0):PointToWorldSpace((Vector3.new(0, 1, 0))),
                                                        SwimAxis = CAST_AXIS,
                                                        WaterY = (v275 + CAST_RIGHT * n7 + CAST_AXIS * v243):PointToWorldSpace((Vector3.new(0, 1, 0))).Y,
                                                        SurfaceY = v273,
                                                        World = v245,
                                                        Quality = v265,
                                                        RecordBias = v284,
                                                        Record = v285,
                                                        BounceGain = p49.Config.UpgradesConfig.BounceGain(v277, v246),
                                                        DestroyChance = p49.Config.UpgradesConfig.DestroyChance(v277, v246)
                                                    }

                                                    if v261 then
                                                        v281.BackwardChance = 0
                                                    else
                                                        v281.BackwardChance = p49.Config.UpgradesConfig.BackwardChance(v277, v246)
                                                    end

                                                    v281.MinBounces = Interactions
                                                    v282 = v282:PlanCast(v281)
                                                    Interactions = v282.Interactions
                                                    v284 = if v265 >= 2 then 1 elseif v265 >= 1.5 then 0.5 else 0
                                                    v283 = p49.Config.UpgradesConfig.BounceChance(v277, v246) * v284

                                                    local t47 = {}
                                                    local v289, v290, v291, v292, v293, v294, v295, v296, v297, v298

                                                    if #Interactions == 0 and v283 > 0 and math.random() < v283 then
                                                        local v299 = p49.Config.UpgradesConfig.BounceGain(v277, v246)
                                                        local v300 = v268 * (1 + v299)

                                                        if v300 <= 11700 then
                                                            v295 = math.max(v300, 0)
                                                            v296 = if v295 < 110 then v295 ^ 2 * 0.03540353338991906 else v295 ^ 0.975 * 4.38
                                                            v289 = math.min(v296, 40546.68244059479)
                                                        else
                                                            v296 = v300 / 11700
                                                            v295 = math.log(v296)
                                                            v292 = -v295 / 0.25
                                                            v296 = (1 - math.exp(v292)) * 0.09375
                                                            v290 = (v295 * 0.6 + 1 + v296) * 40546.68244059479
                                                            v289 = math.min(v290, 90000)
                                                        end

                                                        if v243 < v289 then
                                                            v289 = p49.Content.Item.Obstacle
                                                            v297 = v243
                                                            v295 = v299
                                                            v296 = false

                                                            local v301

                                                            while true do
                                                                v290 = v268 * (1 + v295)

                                                                local v302, v303

                                                                if v290 <= 11700 then
                                                                    v292 = math.max(v290, 0)
                                                                    v291 = if v292 < 110 then v292 ^ 2 * 0.03540353338991906 else v292 ^ 0.975 * 4.38
                                                                    v303 = math.min(v291, 40546.68244059479)
                                                                else
                                                                    v302 = v290 / 11700
                                                                    v292 = math.log(v302)
                                                                    v293 = -v292 / 0.25
                                                                    v302 = (1 - math.exp(v293)) * 0.09375
                                                                    v303 = math.min((v292 * 0.6 + 1 + v302) * 40546.68244059479, 90000)
                                                                end

                                                                if v303 <= v297 then
                                                                    v301 = v297
                                                                else
                                                                    v302 = v303 - v297
                                                                    table.insert(t47, v302)
                                                                    v294 = not v296 and math.random() < 0.35

                                                                    local v305 = v294

                                                                    if v294 or v296 then
                                                                    elseif v289:Chase(v303, v285) then
                                                                        v296 = true
                                                                        v305 = true
                                                                    end

                                                                    if v305 then
                                                                        v297 = v303
                                                                        v295 += v299 * 0.025 * v289:Kick(0.15)
                                                                        continue
                                                                    end

                                                                    v301 = v303
                                                                end

                                                                break
                                                            end

                                                            v298 = v300
                                                            flightLogicalOf(v301)
                                                            v297 = v301
                                                        else
                                                            v298 = v268
                                                            v297 = v243
                                                        end
                                                    else
                                                        v298 = v268
                                                        v297 = v243
                                                    end

                                                    local t48 = {}

                                                    v277 = Interactions[#Interactions]

                                                    local Contact, InHeight, InDuration, v306, v307, Magnitude, v308, v309, result3, v310, v311, v312, v313, v314, v315, v316, v317

                                                    if v277 then
                                                        local v318, v319, v320

                                                        if v277.Type == "Knock" then
                                                            v268 = (v277.DropPoint - (v275 + CAST_RIGHT * n7 + CAST_AXIS * 0):PointToWorldSpace((Vector3.new(0, 1, 0)))) * Vector3.new(1, 0, 1)
                                                            v289 = v268:Dot(CAST_AXIS)
                                                            v295 = v268:Dot(CAST_RIGHT)
                                                            v319 = (v275 + CAST_RIGHT * n7 + CAST_AXIS * v289):PointToWorldSpace((Vector3.new(0, 1, 0))) + CAST_RIGHT * v295
                                                            v318 = math.max(v289, 1)
                                                            v320 = flightLogicalOf(v318)
                                                        else
                                                            v289 = (v282.Landing - (v275 + CAST_RIGHT * n7 + CAST_AXIS * 0):PointToWorldSpace((Vector3.new(0, 1, 0)))) * Vector3.new(1, 0, 1)
                                                            v295 = v289:Dot(CAST_AXIS)
                                                            v296 = v289:Dot(CAST_RIGHT)
                                                            v319 = (v275 + CAST_RIGHT * n7 + CAST_AXIS * v295):PointToWorldSpace((Vector3.new(0, 1, 0))) + CAST_RIGHT * v296
                                                            v318 = math.max(v295, 1)
                                                            flightLogicalOf(v318)
                                                            v320 = flightLogicalOf(v318 * (v282.EconomyShare or 1))
                                                        end

                                                        Contact = Interactions[1].Contact
                                                        InHeight = Interactions[1].InHeight
                                                        InDuration = Interactions[1].InDuration
                                                        v289 = #Interactions
                                                        v306 = 0

                                                        for i = 2, v289 do
                                                            v307 = Interactions[i - 1].Height
                                                            Magnitude = Interactions[i - 1].Duration
                                                            v312 = {
                                                                Impact = true,
                                                                Position = Interactions[i].Contact,
                                                                Duration = Magnitude,
                                                                Height = v307,
                                                                Destroy = Interactions[i].Destroyed,
                                                                Normal = Interactions[i].Normal,
                                                                Super = Interactions[i].Super,
                                                                Gain = Interactions[i - 1].Gain
                                                            }
                                                            table.insert(t48, v312)
                                                            v306 += Magnitude
                                                        end

                                                        v314 = {
                                                            Position = v319,
                                                            Duration = v277.Duration,
                                                            Height = v277.Height,
                                                            Gain = v277.Gain
                                                        }
                                                        table.insert(t48, v314)
                                                        v306 += v277.Duration

                                                        if v318 > 40546.68244059479 and v243 < v318 then
                                                            v289 = (v318 - math.max(v243, 40546.68244059479)) / (v318 - v243)
                                                            v311 = 1 - 0.49 * math.clamp(v289, 0, 1)
                                                            v285 = 0
                                                            v306 = 0

                                                            for _, v321 in ipairs(t48) do
                                                                v321.Duration *= v311
                                                                v285 += v321.Duration
                                                                v306 = v285
                                                            end
                                                        end

                                                        v315 = v318
                                                        v316 = v320
                                                        v317 = v319

                                                        if #t48 > 6 then
                                                            v285 = 0
                                                            v306 = 0

                                                            for v322, v323 in ipairs(t48) do
                                                                v317 = v319

                                                                if v322 > 6 then
                                                                    v292 = v323.Duration
                                                                    v312 = 0.85 ^ (v322 - 6)
                                                                    v323.Duration = v292 * math.max(v312, 0.45)
                                                                end

                                                                v285 += v323.Duration
                                                                v306 = v285
                                                                v315 = v318
                                                                v316 = v320
                                                            end
                                                        end
                                                    else
                                                        v295 = (v275 + CAST_RIGHT * n7 + CAST_AXIS * v297):PointToWorldSpace((Vector3.new(0, 1, 0)))

                                                        if #t47 > 0 then
                                                            local v324 = v295 - CAST_AXIS * (v297 - v243)

                                                            v311 = 8 * v272 / (v274 * v274)
                                                            v314 = (v324 - WorldPosition) * Vector3.new(1, 0, 1) / v274
                                                            v291 = (v324.Y - WorldPosition.Y - 4 * v272) / v274
                                                            v307 = v314 + Vector3.new(0, v291, 0)
                                                            Magnitude = v314.Magnitude
                                                            v314 = v297 > 40546.68244059479
                                                            v285 = 0
                                                            v289 = v324
                                                            InHeight = v272
                                                            InDuration = v274
                                                            v306 = 0
                                                            v315 = v297
                                                            v316 = v298
                                                            v317 = v295
                                                            Contact = v324

                                                            for v325, v326 in ipairs(t47) do
                                                                v289 += CAST_AXIS * v326

                                                                if v314 and v325 == 1 then
                                                                    v309 = 40546.68244059479 - v243
                                                                    v313 = math.max(v309, 0)
                                                                    v308 = math.min(v326, v313)
                                                                else
                                                                    v308 = v326
                                                                end

                                                                local v327 = Arc.Reflect(v307, Vector3.new(0, 1, 0), 0.55, 0.92)

                                                                v313 = (v327 * Vector3.new(1, 0, 1)).Magnitude

                                                                if v308 > 0 then
                                                                    v309 = Arc.Depart

                                                                    local Y = v327.Y

                                                                    v309 = v309(Magnitude, v308, 0, v311, math.atan2(Y, v313), t4)
                                                                else
                                                                    v309 = nil
                                                                end

                                                                if v309 then
                                                                    result3 = Arc.Sagitta(v311, v309)
                                                                elseif v308 > 0 then
                                                                    result3, v309 = Arc.Solve(v308, 0.003937007874015748, 0.5)
                                                                else
                                                                    result3 = nil
                                                                end

                                                                if v314 then
                                                                    if v325 == 1 then
                                                                        if not v309 then
                                                                            InHeight, InDuration = Arc.Solve(((v295 - WorldPosition) * Vector3.new(1, 0, 1)).Magnitude, Arc.APEX_RATIO * v276, Arc.APEX_FLOOR * v276)
                                                                            v306 = v285
                                                                            v315 = v297
                                                                            v316 = v298
                                                                            v317 = v295
                                                                            Contact = v295
                                                                            break
                                                                        end

                                                                        if not (v309 >= 0.8) then
                                                                            InHeight, InDuration = Arc.Solve(((v295 - WorldPosition) * Vector3.new(1, 0, 1)).Magnitude, Arc.APEX_RATIO * v276, Arc.APEX_FLOOR * v276)
                                                                            v306 = v285
                                                                            v315 = v297
                                                                            v316 = v298
                                                                            v317 = v295
                                                                            Contact = v295
                                                                            break
                                                                        end
                                                                    end

                                                                    result3 = Arc.Sagitta(v311, v309)
                                                                end

                                                                Contact = v324
                                                                v310 = {
                                                                    Normal = Vector3.new(0, 1, 0)
                                                                }

                                                                if v325 == #t47 then
                                                                    v310.Position = v295
                                                                else
                                                                    v310.Position = v289
                                                                end

                                                                v310.Duration = v309
                                                                v310.Height = result3
                                                                table.insert(t48, v310)
                                                                v285 += v309
                                                                InHeight = v272
                                                                InDuration = v274
                                                                v306 = v285
                                                                v315 = v297
                                                                v316 = v298
                                                                v317 = v295
                                                            end
                                                        else
                                                            Contact = v295
                                                            InHeight = v272
                                                            InDuration = v274
                                                            v306 = 0
                                                            v315 = v297
                                                            v316 = v298
                                                            v317 = v295
                                                        end
                                                    end

                                                    local v328, v329, v330, v331

                                                    if v242 > 0 then
                                                        v328 = flightLogicalOf(v315)
                                                        v329 = v328 * (v242 + 1)

                                                        if v329 <= 11700 then
                                                            Magnitude = math.max(v329, 0)
                                                            _CFrame = if Magnitude < 110 then Magnitude ^ 2 * 0.03540353338991906 else Magnitude ^ 0.975 * 4.38
                                                            v330 = math.min(_CFrame, 40546.68244059479)
                                                        else
                                                            v292 = v329 / 11700
                                                            Magnitude = math.log(v292)
                                                            v312 = -Magnitude / 0.25
                                                            v290 = (1 - math.exp(v312)) * 0.09375
                                                            v291 = (Magnitude * 0.6 + 1 + v290) * 40546.68244059479
                                                            v330 = math.min(v291, 90000)
                                                        end

                                                        v311 = v330 - v315
                                                        v331 = math.max(v311, 0)

                                                        if workspace:GetAttribute("ThrowTrace") == true then
                                                            v289 = print
                                                            v311 = string.format
                                                            Magnitude = v242 * 100 + 0.5
                                                            v289(v311("[Throw] boat +%d%%: flight %.0f -> logical %.0f (skip %.0f visual)", math.floor(Magnitude), v328, v329, v331))
                                                        end
                                                    else
                                                        v331 = 0
                                                    end

                                                    v329 = v315 + v331 >= 89999
                                                    v311 = v316 * (v242 + 1) / v269
                                                    v328 = math.min(v311, 11700)
                                                    v316 = v247.Weight or 0
                                                    v293 = v328 * p49.Config.UpgradesConfig.WeightMultiplier(v316, v246) * (result2 / 100 + 1) / 60 + 1
                                                    v311 = 26 + 30 * math.log(v293, 2) + p49.Modules.Items.Enchant.Add(Profile.Data, "Depth")
                                                    Magnitude = math.max((v248 + Hooks) * 1.5, (v311 - 26) / 5.5) * v266 + 0.5
                                                    v330 = math.clamp(math.floor(Magnitude), 3, 56)

                                                    if v254 then
                                                        v238 = v254.rodName
                                                        v248 = v254.hookCap
                                                        v250 = v254.potionCap or 0
                                                        Magnitude = v254.depth
                                                        v311 = math.max(v311, Magnitude)
                                                    end

                                                    if type(Profile.Data.BadLuck) ~= "table" then
                                                        Profile.Data.BadLuck = {}
                                                    end

                                                    v314 = p49.Config.UpgradesConfig.KeyForData(Profile.Data)
                                                    v316 = Profile.Data.BadLuck[v314]

                                                    if type(v316) ~= "table" then
                                                        v316 = {
                                                            Secret = 0,
                                                            Exotic = 0,
                                                            Divine = 0
                                                        }
                                                        Profile.Data.BadLuck[v314] = v316
                                                    end

                                                    if p49.Config.UpgradesConfig.IsMastered(Profile.Data, v314) then
                                                        v296 = table.clone(v316)
                                                        v296.Mastery = true
                                                    else
                                                        v296 = v316
                                                    end

                                                    v314 = p49.Config.PotionConfig.RarityBoosts(Profile.Data)

                                                    for v332, v333 in pairs(p49.Config.LuckConfig.RarityBoostsFor(Profile.Data.Gamepasses)) do
                                                        v314[v332] = (v314[v332] or 1) * v333
                                                    end

                                                    local v334, v335

                                                    if next(v314) ~= nil then
                                                        v334 = if v296 == v316 then table.clone(v316) else v296
                                                        v335 = v334
                                                        v334.Boost = v314
                                                    else
                                                        v335 = v296
                                                    end

                                                    if v254 then
                                                        v328 = table.clone(v254.names)
                                                    else
                                                        v328 = p49.Content.Item.Fish:RollSchool(v330, v257, v244.WorldNumber, v311, v244.DepthScale, v335)

                                                        local t49 = {}

                                                        for _, v336 in ipairs(v328) do
                                                            v247 = p49.Content.Item.Fish.Items[v336]

                                                            if v247 then
                                                                t49[v247.Rarity] = true
                                                            end
                                                        end

                                                        v330 = p49.Content.Item.Fish:RarityShares(v257, v244.WorldNumber, v311, v244.DepthScale)

                                                        for _, v337 in ipairs({ "Secret", "Exotic", "Divine" }) do
                                                            if t49[v337] then
                                                                v316[v337] = 0
                                                            else
                                                                v316[v337] = (v316[v337] or 0) + (v330[v337] or 0) * #v328
                                                            end
                                                        end

                                                        p49.Config.ThanksgivingConfig.Swap(v328, p49.Content.Item.Fish.Items)
                                                    end

                                                    v330 = p49.Content.Item.Fish:DepthFactor(p49.Config.FishEventConfig.MinDepthRarity, v311, v244.DepthScale)
                                                    v330 = p49.Config.FishEventConfig.Roll(v257, v330)

                                                    if not v330 or v254 then
                                                        v294 = nil
                                                    elseif #v328 > 0 then
                                                        v294 = math.random(#v328)
                                                        v328[v294] = v330
                                                    else
                                                        v294 = nil
                                                    end

                                                    v307 = t6[p126.UserId]

                                                    if v307 then
                                                        t6[p126.UserId] = nil
                                                        Magnitude = v307.Amount

                                                        for i = 1, Magnitude do
                                                            v328[i] = v307.Name
                                                        end
                                                    else
                                                        Magnitude = 0
                                                    end

                                                    v291 = t7[p126.UserId]

                                                    local UserId, v338, v339

                                                    if v254 then
                                                        if v254.rush then
                                                            v339 = table.clone(v254.specials or {})
                                                        end

                                                        v291 = v254.boss
                                                    else
                                                        if v291 and not v307 and Tutorial.IsDone(Profile.Data.Tutorial) then
                                                            UserId = p126.UserId

                                                            if v291 > 1 then
                                                                v338 = v291 - 1
                                                            end

                                                            t7[UserId] = v338
                                                            v293 = Players:GetPlayerByUserId(UserId)

                                                            if v293 then
                                                                v293:SetAttribute("ItemRushLeft", v338)
                                                            end

                                                            v339 = {}
                                                            UserId = p49.Content.FishingObjects.RushItemsPerThrow

                                                            for _ = 1, UserId do
                                                                v308 = p49.Content.FishingObjects:RollRushItem(v311)

                                                                if v308 then
                                                                    table.insert(v339, v308)
                                                                end
                                                            end
                                                        end

                                                        if v307 and (p49.Config.BossEventConfig.EventOfFish(v307.Name) or p49.Config.BossEventConfig.ArrivalOfFish(v307.Name)) then
                                                            v291 = 1
                                                            UserId = nil
                                                        elseif Magnitude < #v328 then
                                                            v338 = (v317 - WorldPosition):Dot(CAST_AXIS) + v331
                                                            v293 = p49.Config.BossEventConfig
                                                            v312 = nil
                                                            v291 = nil
                                                            UserId = nil

                                                            for v340, v341 in pairs(v293.Events) do
                                                                if v293.ShownIn(v340, v245) then
                                                                    result3 = t39[p126.UserId]

                                                                    if not result3 or result3.Name ~= v340 or result3.EndsAt ~= v293.EndsAt(v340) then
                                                                        v310 = Profile.Data.BossCaught
                                                                        result3 = type(v310) == "table" and Profile.Data.BossCaught[v340]

                                                                        if (not result3 or result3 ~= v293.EndsAt(v340)) and v341.Encounter then
                                                                            if v341.Stay then
                                                                                if v293.Eligible(v340, v338, WorldPosition, CAST_AXIS) and v293.RollEncounter(v340, p126.UserId) then
                                                                                    v291 = #v328
                                                                                    v328[v291] = v341.Encounter.Fish
                                                                                    UserId = v312
                                                                                    break
                                                                                end
                                                                            elseif v293.IsActive(v340) and v338 < (v293.Reach(v340, WorldPosition, CAST_AXIS) or 0) then
                                                                                v312 = v312 or v340
                                                                            elseif v293.Eligible(v340, v338, WorldPosition, CAST_AXIS) and v293.RollEncounter(v340, p126.UserId) then
                                                                                v291 = #v328
                                                                                v328[v291] = v341.Encounter.Fish
                                                                                UserId = v312
                                                                                break
                                                                            end
                                                                        end
                                                                    end
                                                                end

                                                                UserId = v312
                                                                v291 = nil
                                                            end
                                                        else
                                                            v291 = nil
                                                            UserId = nil
                                                        end
                                                    end

                                                    if not v291 and v294 and Magnitude < v294 and p49.Config.BossEventConfig.ArrivalOfFish(v330) then
                                                        v291 = v294
                                                    end

                                                    v316 = p49.Config.LuckFloorConfig
                                                    v338 = Profile.Data.Experiments
                                                    v293 = Tutorial.IsDone(Profile.Data.Tutorial)

                                                    local Magnitude2, v342, Rarities, Pending, Rarity, v343, v344

                                                    if v316.Enabled and not v254 and (v293 or v316.StepEntry(Profile.Data.Tutorial)) and type(v338) == "table" and v338.RiggedFirstCatch == true then
                                                        v342 = v316.State(Profile.Data)
                                                        v309 = Profile.Data.Stats
                                                        Rarities = type(v309) == "table" and Profile.Data.Stats.Rarities or {}

                                                        if v293 then
                                                            v316.CountCast(v342, Rarities)
                                                        end

                                                        table.clear(v342.Pending)
                                                        v313 = v316.Due
                                                        result3 = v244.WorldNumber

                                                        if not v293 then
                                                            Magnitude2 = Profile.Data.Tutorial
                                                        end

                                                        v313 = v313(v342, Rarities, result3, Magnitude2)

                                                        if v313 then
                                                            Rarities = v316.Species(p49.Content.Item.Fish.Items, v313.Rarity, v244.WorldNumber)

                                                            if Rarities and not v307 and not v330 and not v339 and not v291 then
                                                                v309 = p49.Config.RarityConfig
                                                                v344 = v309.GetOrder(v313.Rarity) or 0
                                                                result3 = nil
                                                                Magnitude2 = 1e999
                                                                v310 = false

                                                                for v345, v346 in ipairs(v328) do
                                                                    local v347 = p49.Content.Item.Fish.Items[v346]
                                                                    local v348

                                                                    if v347 then
                                                                        v348 = v309.GetOrder(v347.Rarity) or 0

                                                                        if v347.Rarity == v313.Rarity then
                                                                            v310 = true
                                                                        end
                                                                    else
                                                                        v348 = 0
                                                                    end

                                                                    if v348 < v344 and v348 < Magnitude2 then
                                                                        Magnitude2 = v348
                                                                        result3 = v345
                                                                    end
                                                                end

                                                                if result3 and not v310 then
                                                                    v328[result3] = Rarities
                                                                    Pending = v342.Pending
                                                                    Rarity = v313.Rarity

                                                                    local t50 = {
                                                                        Id = v313.Id
                                                                    }

                                                                    v343 = p49.Content.Item.Fish:DepthFactor(v313.Rarity, v311, v244.DepthScale) <= 0
                                                                    t50.Deep = v343
                                                                    Pending[Rarity] = t50
                                                                end
                                                            end
                                                        end
                                                    end

                                                    v342 = p49.Server.Controllers.Progression.Stats
                                                    v309 = {
                                                        Casts = 1
                                                    }

                                                    if v254 or not (v265 >= 2) then
                                                        v309.PerfectCasts = 0
                                                    else
                                                        v309.PerfectCasts = 1
                                                    end

                                                    if v254 then
                                                        v309.FishSeen = 0
                                                    else
                                                        v309.FishSeen = #v328
                                                    end

                                                    v342:Record(Profile, v309, {
                                                        BestDistance = v315,
                                                        DeepestDepth = v311
                                                    })

                                                    if not v254 then
                                                        Rarities = p49.Server.Controllers.Analytics.SyncThrows
                                                        v313 = p49.Server.Controllers.Analytics
                                                        pcall(Rarities, v313, p126, Profile)
                                                    end

                                                    v293 = p49.Server.Controllers.Progression.Quest

                                                    local ok2

                                                    if v293 and not v254 then
                                                        ok2 = v265 >= 2
                                                        v293:OnCast(p126, Profile, ok2, v251)
                                                    end

                                                    n3 += 1
                                                    v338 = n3

                                                    if v254 then
                                                        v330 = table.clone(v254.sizes)
                                                    else
                                                        v330 = {}
                                                    end

                                                    for i = #v330 + 1, #v328 do
                                                        v309 = p49.Content.Item.Fish:Get(v328[i], true)

                                                        local FishSize = p49.Modules.Items.Enchant.Add(Profile.Data, "FishSize")
                                                        local v349 = t5.RollSize(v309, FishSize)

                                                        if v260 and v260.BiggerSize then
                                                            Magnitude2 = t5.RollSize
                                                            v349 = math.max(v349, Magnitude2(v309, FishSize))
                                                        end

                                                        v330[i] = v349
                                                    end

                                                    v342 = p49.Server.Controllers.Mutation
                                                    Rarities = (1 + p49.Modules.Items.Enchant.Add(Profile.Data, "Mutation")) * p49.Config.SkinBoostConfig.WornMultiplier(Profile.Data, "Mutation") * p49.Config.PetBoostConfig.EquippedMultiplier(Profile.Data, "Mutation") * (1 + p49.Config.PotionConfig.Bonus(Profile.Data, "Mutation"))

                                                    if v254 then
                                                        v313 = table.clone(v254.mutations)
                                                    else
                                                        v313 = {}
                                                    end

                                                    result3 = #v313 + 1

                                                    local v350, v351

                                                    for i = result3, #v328 do
                                                        if v342 then
                                                            v350 = v342:Random(v263 * Rarities)
                                                        end

                                                        Magnitude2 = if not v342 or not v350 then nil else v350

                                                        if Magnitude2 then
                                                            v351 = Magnitude2[1]
                                                        end

                                                        if not Magnitude2 or not v351 then
                                                            v313[i] = false
                                                        else
                                                            v313[i] = v351
                                                        end
                                                    end

                                                    if v307 then
                                                        for i = 1, Magnitude do
                                                            v313[i] = v307.Mutation or false

                                                            if v307.Size then
                                                                v330[i] = v307.Size
                                                            end
                                                        end
                                                    end

                                                    for v352, v353 in ipairs(v328) do
                                                        if v313[v352] and not p49.Content.Item.Fish:CanMutate(v353) then
                                                            v313[v352] = false
                                                        end
                                                    end

                                                    v342 = t14[p126]

                                                    local v354

                                                    if v342 and not v342.claimDone then
                                                        v354 = if v342.landedAt then "never_claimed" else "never_landed"
                                                        ok2, result3 = pcall(writeRare, p126, v342, v354)

                                                        if not ok2 then
                                                            warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p126.Name, (tostring(result3))))
                                                        end
                                                    end

                                                    ok2 = {
                                                        hookCount = 0,
                                                        throwId = v338,
                                                        names = v328,
                                                        sizes = v330,
                                                        mutations = v313,
                                                        claimed = {},
                                                        hooked = {},
                                                        hookCap = v248,
                                                        potionCap = v250,
                                                        rodName = v238,
                                                        paid = {
                                                            baitLuck = ok,
                                                            baitWeight = result2,
                                                            baitName = v255,
                                                            relicLuck = v262,
                                                            relicDistance = v264
                                                        },
                                                        streakXP = p49.Config.StreakConfig.Multiplier(v256, "XP"),
                                                        boss = v291,
                                                        golden = v251,
                                                        patience = v258,
                                                        ability = v259
                                                    }

                                                    if Hooks > 0 then
                                                        ok2.capBonus = Hooks
                                                    else
                                                        ok2.capBonus = nil
                                                    end

                                                    if not (v260 and v260.Freeze) then
                                                        ok2.freeze = nil
                                                    else
                                                        ok2.freeze = true
                                                    end

                                                    if not (v260 and v260.GrabAll) then
                                                        ok2.collectAll = nil
                                                    else
                                                        ok2.collectAll = true
                                                    end

                                                    ok2.schoolCount = #v328
                                                    ok2.roll = {
                                                        luckMulti = v257,
                                                        worldNumber = v244.WorldNumber,
                                                        depth = v311,
                                                        depthScale = v244.DepthScale,
                                                        mutationOdds = v263 * Rarities,
                                                        sizeEnchant = p49.Modules.Items.Enchant.Add(Profile.Data, "FishSize")
                                                    }
                                                    t14[p126] = ok2

                                                    local t51 = {}

                                                    v342 = false

                                                    for v355, v356 in ipairs(v328) do
                                                        Pending = CatchFight.Required
                                                        Rarity = if v355 == v291 then CatchFight.Boss else p49.Content.Item.Fish:Get(v356, true)
                                                        Pending = Pending(Rarity)

                                                        if Pending then
                                                            v342 = true
                                                            t51[v355] = Pending
                                                        end
                                                    end

                                                    v354 = t14[p126]

                                                    if v342 then
                                                        v354.fightRequired = t51
                                                    else
                                                        v354.fightRequired = nil
                                                    end

                                                    local clone, v357

                                                    if v339 then
                                                        clone = v339
                                                    elseif v254 then
                                                        clone = table.clone(v254.specials or {})

                                                        if not p49.Config.WhaleEventConfig.EggsOpen() then
                                                            v342 = p49.Content.Item.Egg.Items
                                                            v350 = #clone

                                                            for i = v350, 1, -1 do
                                                                if v342[clone[i]] then
                                                                    table.remove(clone, i)
                                                                end
                                                            end
                                                        end
                                                    else
                                                        v307 = if Tutorial.IsDone(Profile.Data.Tutorial) then p49.Content.FishingObjects:GuaranteedScrollForCast(Profile.Data) else nil
                                                        clone = p49.Modules.Items.Enchant.Add(Profile.Data, "FindChance")
                                                        v263 = (1 + clone) * p49.Config.SkinBoostConfig.WornMultiplier(Profile.Data, "Treasure") * p49.Config.PetBoostConfig.EquippedMultiplier(Profile.Data, "Treasure") - 1
                                                        clone, v350 = p49.Content.FishingObjects:RollForCast(v311, v263, p49.Modules.Items.Enchant.Add(Profile.Data, "ScrollChance"), v307, clone)
                                                        t14[p126].treasureFind = v350
                                                        ok2 = p49.Content.FishingObjects:RollKeyForCast(v244.WorldNumber, Profile.Data, #v328)

                                                        if ok2 then
                                                            table.insert(clone, 1, ok2)
                                                        end

                                                        ok2 = p49.Server.Controllers.SunkenToken

                                                        if ok2 then
                                                            if ok2:Unseen(Profile) then
                                                                Pending = p49.Config.SunkenTokenConfig.ItemName
                                                                table.insert(clone, 1, Pending)
                                                            elseif p49.Content.FishingObjects:RollSunkenTokenForCast(Profile.Data, #v328, v263, ok2:ChanceScale(p126, Profile)) then
                                                                ok2:AwardAsync(p126, Profile)
                                                            end
                                                        end

                                                        t14[p126].shipPiece = p49.Config.HorsemanQuestConfig.RollFished(Profile.Data, p49.Config.WorldsConfig.KeyFromUIName(Profile.Data.World or ""))
                                                        ok2 = p49.Content.FishingObjects:RollSummonForCast()

                                                        if ok2 then
                                                            table.insert(clone, 1, ok2)
                                                        end

                                                        ok2 = if Profile.Data.WorkbenchUnlocked == false then nil else p49.Content.FishingObjects:RollShardForCast()

                                                        if ok2 then
                                                            table.insert(clone, 1, ok2)
                                                        end

                                                        ok2 = p49.Config.WhaleEventConfig
                                                        v307 = if #ok2.WorldEggs(v244.WorldNumber) > 0 then ok2.EggWindowEnd() else nil
                                                        v357, v350 = p49.Config.BossRelicConfig.EggDropBoost(Profile.Data, Exact(), v307, ok2.StartedAt())

                                                        if v350 then
                                                            Profile:Replicate({
                                                                RelicCharges = Profile.Data.RelicCharges
                                                            })
                                                            p49.Utils.Messaging.Notification({
                                                                Style = "Success",
                                                                Duration = 5,
                                                                Sound = "Magic_Logo",
                                                                Player = p126,
                                                                Text = string.format("<font color='#FF8FCB'>x%s Egg odds</font> for this whole Egg Drop!", (tostring(v357)))
                                                            })
                                                        end

                                                        v350 = p49.Content.FishingObjects:RollEggForCast(v244.WorldNumber, v357)

                                                        if v350 then
                                                            table.insert(clone, 1, v350)
                                                        end

                                                        v350 = p49.Server.Controllers.AdminChest

                                                        if v350 and Tutorial.IsDone(Profile.Data.Tutorial) and v350:TryReserve(p126) then
                                                            table.insert(clone, 1, v350:ItemName())
                                                        end

                                                        v350 = p49.Server.Controllers.StayChest
                                                        v357 = v350 and v350:RollForCast(p126, v311, v263)

                                                        if v357 then
                                                            table.insert(clone, 1, v357)
                                                        end
                                                    end

                                                    v262 = t8[p126.UserId]

                                                    if v262 and not v254 and Tutorial.IsDone(Profile.Data.Tutorial) then
                                                        t8[p126.UserId] = nil

                                                        for v358, v359 in pairs(v262) do
                                                            for _ = 1, v359 do
                                                                table.insert(clone, 1, v358)
                                                            end
                                                        end
                                                    else
                                                        v262 = nil
                                                    end

                                                    if v260 and v260.Find and not v254 then
                                                        ok2 = p49.Content.FishingObjects:RollBonusFind(v311)

                                                        if ok2 then
                                                            table.insert(clone, ok2)
                                                        end
                                                    end

                                                    if #clone > 0 then
                                                        t14[p126].specials = clone

                                                        if v339 or v262 then
                                                            t14[p126].rush = true
                                                        end
                                                    end

                                                    ok2 = math.clamp(v315 / 3810, 1, 3)
                                                    v357 = v315 * 0.026246719160104987
                                                    v344 = math.clamp(v357, 8, 220)

                                                    local v360

                                                    v360, v357 = buildBait(p49, v255)
                                                    v360.CFrame = CFrame.new(WorldPosition)
                                                    v350 = buildBeam(v239, v357)
                                                    v350.Parent = v360
                                                    p49.Modules.Fishing.BaitVisual.Hide(v360)
                                                    v360.Parent = workspace

                                                    local t52 = {
                                                        bait = v360,
                                                        beam = v350,
                                                        totalBounceTime = v306,
                                                        arcDuration = InDuration,
                                                        returnDuration = ok2
                                                    }

                                                    v350 = if v254 then 0 else #t48
                                                    t52.bounceCount = v350
                                                    t52.castDistance = ((v317 - WorldPosition) * Vector3.new(1, 0, 1)).Magnitude
                                                    t52.boatSkip = v331
                                                    t52.recordKey = p49.Config.WorldsConfig.ThrowRecordKey(Profile.Data)
                                                    t52.ranked = not v280 and not v261
                                                    t52.throwId = v338
                                                    t52.startedAt = os.clock()

                                                    if UserId and not v291 then
                                                        v350 = p49.Config.BossEventConfig.EndsAt(UserId)

                                                        if v350 and t40[p126.UserId] ~= v350 then
                                                            t40[p126.UserId] = v350

                                                            local v361 = string.format("Too short! Cast past the %s", p49.Config.BossEventConfig.Events[UserId].DisplayName)

                                                            task.delay(InDuration + v306, function() -- line: 2157
                                                                -- upvalues: p126 (copy), v361 (copy), p49 (copy)
                                                                if p126.Parent then
                                                                    p49.Utils.Messaging.Notification({
                                                                        Duration = 4,
                                                                        Player = p126,
                                                                        Text = v361
                                                                    })
                                                                end
                                                            end)
                                                        end
                                                    end

                                                    t52.hooked = t14[p126].hooked
                                                    t13[p126] = t52
                                                    UserId = p49.Server.Controllers.Fishing.Fishing

                                                    if UserId and UserId.SetCasting then
                                                        UserId:SetCasting(p126, true)
                                                    end

                                                    p49.Server.Controllers.Boat:SetCasting(p126, true, true)
                                                    v350 = math.max(v311 / 10, 0.5)
                                                    t52.pullUpDuration = v350
                                                    v351 = v311 / 70
                                                    t52.diveDuration = math.clamp(v351, 0.15, 1)
                                                    t14[p126].startedAt = t52.startedAt
                                                    t14[p126].minDuration = InDuration + v306 + t52.diveDuration + ok2
                                                    Magnitude2 = if v291 then p49.Config.BossEventConfig.HoldSeconds(v328[v291]) else 0
                                                    t52.holdDuration = Magnitude2

                                                    if v254 then
                                                        v260 = t14[p126].minDuration
                                                        v351 = v254.minDuration - v260
                                                        Magnitude2 = math.max(v351, 0)
                                                        t52.holdDuration += Magnitude2
                                                        t14[p126].minDuration = v260 + Magnitude2
                                                    end

                                                    Magnitude2 = DoubleSpeedConfig.Target(t18[p126])

                                                    local v362 = t48

                                                    if Magnitude2 > 1 then
                                                        v362 = table.create(#t48)

                                                        for v363, v364 in ipairs(t48) do
                                                            v343 = table.clone(v364)
                                                            v343.Duration = (v343.Duration or 0) / Magnitude2
                                                            v362[v363] = v343
                                                        end
                                                    end

                                                    local New = Replica.New

                                                    v351 = {
                                                        Token = Bait
                                                    }
                                                    Pending = {
                                                        State = "Flying",
                                                        Owner = p126.UserId,
                                                        Bait = v360,
                                                        Start = WorldPosition,
                                                        Landing = v317,
                                                        FirstLanding = Contact,
                                                        Bounces = v362,
                                                        ThrownAt = Exact(),
                                                        ArcDuration = InDuration / Magnitude2,
                                                        ArcHeight = InHeight,
                                                        ArcImpact = v277 ~= nil,
                                                        ReturnDuration = ok2,
                                                        ReturnArcHeight = v344,
                                                        Caught = {},
                                                        ThrowVFX = p49.Content.Item.Skin:GetShown(Profile.Data),
                                                        Trail = Trail.Equipped(Profile.Data)
                                                    }

                                                    if not (v291 and p49.Config.PolishConfig.W15.Enabled) then
                                                        Pending.Boss = nil
                                                    else
                                                        Pending.Boss = p49.Config.BossEventConfig.EventOfFish(v328[v291])
                                                    end

                                                    v351.Data = Pending
                                                    t52.replica = New(v351)

                                                    local Islands = p49.Server.Controllers.Islands

                                                    for _, player in ipairs(Players:GetPlayers()) do
                                                        if player ~= p126 and Replica.ReadyPlayers[player] == true and Islands:SharesWorld(player, p126) then
                                                            t52.replica:Subscribe(player)
                                                        end
                                                    end

                                                    Magnitude2 = p49.Events.Server("ThrowRod")
                                                    v343 = p49.Modules.Fishing.ThrowPacket.Pack

                                                    local t53 = {
                                                        bait = v360,
                                                        landing = v317,
                                                        swimAxis = CAST_AXIS,
                                                        depth = v311,
                                                        school = v328,
                                                        sizes = v330,
                                                        mutations = v313,
                                                        specials = clone,
                                                        golden = v251,
                                                        patience = v258,
                                                        ability = v259,
                                                        abilityHooks = Hooks,
                                                        boss = v291,
                                                        throwId = v338
                                                    }

                                                    t53.request = if type(p128) == "number" then p128 else nil
                                                    t53.start = WorldPosition
                                                    t53.skip = v331

                                                    if not (v331 > 0) then
                                                        v242 = nil
                                                    end

                                                    t53.boat = v242
                                                    t53.maxed = v329
                                                    t53.firstLanding = Contact
                                                    t53.bounces = t48
                                                    t53.obstacles = v282.Placements
                                                    t53.arcDuration = InDuration
                                                    t53.arcHeight = InHeight
                                                    t53.arcImpact = v277 ~= nil
                                                    t53.arcDestroy = if #Interactions > 0 then Interactions[1].Destroyed else nil
                                                    t53.arcNormal = if #Interactions > 0 then Interactions[1].Normal else nil
                                                    t53.arcSuper = if #Interactions > 0 then Interactions[1].Super else nil
                                                    t53.world = v245
                                                    t53.surface = v273
                                                    t53.diveDuration = t52.diveDuration
                                                    t53.holdDuration = t52.holdDuration
                                                    t53.returnDuration = ok2
                                                    t53.returnArcHeight = v344
                                                    t53.pullUpDuration = v350
                                                    t53.potionCap = v250
                                                    Magnitude2:Fire(true, p126, "Started", v343(t53))
                                                    task.spawn(function() -- line: 2258
                                                        -- upvalues: p126 (copy), v311 (ref), v360 (ref), t52 (copy), t13 (copy), t14 (copy), rareError (copy), clear (copy), runSequence (copy)
                                                        local traceback = debug.traceback
                                                        local v365 = v311
                                                        local v366, v367 = xpcall(runSequence, traceback, p126, t52, v360, v365)

                                                        if not v366 then
                                                            warn(string.format("[ThrowRod] cast sequence failed for %s: %s", p126.Name, (tostring(v367))))

                                                            local v368 = t14[p126]

                                                            if not v368 or v368.throwId ~= t52.throwId then
                                                                v368 = nil
                                                            end

                                                            pcall(rareError, p126, v368, "sequence", v367)
                                                        end

                                                        if t13[p126] == t52 then
                                                            clear(p126)
                                                        end
                                                    end)
                                                    v354 = if t51 then 65 else 0

                                                    local function armSweep(p130) -- line: 2271
                                                        -- upvalues: p126 (copy), t52 (copy), armSweep (copy), t13 (copy), clear (copy)
                                                        task.delay(p130, function() -- line: 2272
                                                            -- upvalues: p126 (copy), t52 (copy), armSweep (copy), t13 (copy), clear (copy)
                                                            if t13[p126] == t52 then
                                                                local v369 = (t52.purchaseHeld or 0) + (t52.fightHeld or 0) - (t52.purchaseSwept or 0)

                                                                if v369 > 0 then
                                                                    t52.purchaseSwept = (t52.purchaseSwept or 0) + v369
                                                                    armSweep(v369)
                                                                else
                                                                    clear(p126)
                                                                end
                                                            end
                                                        end)
                                                    end

                                                    v350 = InDuration + v306 + t52.diveDuration + (t52.holdDuration or 0) + v350 + v311 / 70 + ok2 + 14 + v354
                                                    task.delay(v350, function() -- line: 2272
                                                        -- upvalues: p126 (copy), t52 (copy), armSweep (copy), t13 (copy), clear (copy)
                                                        if t13[p126] == t52 then
                                                            local v370 = (t52.purchaseHeld or 0) + (t52.fightHeld or 0) - (t52.purchaseSwept or 0)

                                                            if v370 > 0 then
                                                                t52.purchaseSwept = (t52.purchaseSwept or 0) + v370
                                                                armSweep(v370)
                                                            else
                                                                clear(p126)
                                                            end
                                                        end
                                                    end)
                                                else
                                                    refuse(p126, "no_throw_area")
                                                end
                                            end
                                        else
                                            refuse(p126, "trading")
                                        end
                                    end
                                else
                                    refuse(p126, "swimming")
                                end
                            else
                                refuse(p126, "no_rod_attachment")
                            end
                        end
                    else
                        refuse(p126, "rod_mismatch")
                    end
                else
                    refuse(p126, "no_profile")
                end
            else
                refuse(p126, "no_rod")
            end
        end
    end)
    p49.Events.Server("ReelBait"):Connect(function(p131, p132, p133) -- line: 2288
        -- upvalues: t13 (copy), ThrowSuspect (copy)
        local v371 = t13[p131]

        if v371 then
            if p133 == true then
                if v371.windowClosedAt then
                    v371.showcaseSkip = true
                end
            elseif v371.windowOpen then
                v371.Reel = true
                v371.reelEarly = p132 == true
            else
                local v373 = math.clamp(p131:GetNetworkPing() * 2 + 0.25, 1, 2)

                if v371.windowClosedAt == nil or not (os.clock() - v371.windowClosedAt <= v373) then
                    ThrowSuspect.Report(p131, 6)
                end
            end
        end
    end)
    p49.Events.Server("CancelThrow"):Connect(function(p134) -- line: 2313
        -- upvalues: p49 (copy), t13 (copy), t14 (copy), t16 (copy), PlayerFlags (copy), writeRare (copy), clear (copy)
        if t13[p134] then
            local v374 = t14[p134]

            if v374 and v374.hooked and next(v374.hooked) then
                local Profile = p49.Server.ProfileStore:GetProfile(p134)

                if Profile then
                    PlayerFlags.Flag(p134, Profile, PlayerFlags.CancelHooked, "cancel after a hook")
                end
            else
                if v374 and v374.roll then
                    local v375 = v374.schoolCount or #v374.names
                    local v376 = t16[p134] or {}

                    t16[p134] = v376
                    v376[v374.roll.worldNumber] = {
                        names = table.move(v374.names, 1, v375, 1, {}),
                        sizes = table.move(v374.sizes, 1, v375, 1, {}),
                        mutations = table.move(v374.mutations, 1, v375, 1, {}),
                        boss = v374.boss,
                        specials = v374.specials and table.clone(v374.specials),
                        rush = v374.rush,
                        golden = v374.golden,
                        ability = v374.ability,
                        rodName = v374.rodName,
                        hookCap = v374.hookCap,
                        potionCap = v374.potionCap,
                        depth = v374.roll.depth,
                        minDuration = v374.minDuration or 0,
                        paid = v374.paid
                    }

                    local Profile = p49.Server.ProfileStore:GetProfile(p134)

                    if Profile then
                        PlayerFlags.Cancel(p134, Profile)
                        p49.Server.Controllers.Progression.Stats:Record(Profile, {
                            Casts = -1
                        })
                    end
                end

                if v374 then
                    if v374.refundable then
                        for v377, v378 in pairs(v374.refundable) do
                            p49.Server.Controllers.Economy.Reward:Grand(p134, {
                                Type = "ThrowCharge",
                                Name = v377,
                                Amount = v378
                            })
                        end

                        v374.refundable = nil
                    end

                    if not v374.claimDone then
                        local cast_cancelled, cast_cancelled2 = pcall(writeRare, p134, v374, "cast_cancelled")

                        if not cast_cancelled then
                            warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p134.Name, (tostring(cast_cancelled2))))
                        end
                    end
                end

                clear(p134)
                t14[p134] = nil
            end
        end
    end)

    local function onFishHooked(p135, p136, p137, p138, p139) -- line: 2370
        -- upvalues: p49 (copy), t13 (copy), t14 (copy), ThrowSuspect (copy), PlayerFlags (copy), rareTrail (copy), t39 (copy), CatchFight (copy), t3 (copy)
        local v379 = t13[p135]
        local v380 = t14[p135]

        if v380 and type(p136) == "number" then
            if v379 then
                local v381 = v379.replica

                if not (v381 and v379.replica:IsActive()) then
                    v381 = rareTrail(v380, p136)

                    if v381 and not v381.Settled then
                        if #v381.Steps >= 12 then
                            return
                        end

                        table.insert(v381.Steps, "cast_inactive")
                    end
                else
                    v381 = v380.names[p136]

                    if v381 then
                        local v382 = v380.fightRequired and v380.fightRequired[p136]

                        if p137 ~= "fight" and p137 ~= "lost" then
                            local v383

                            if not v382 or not v380.collectAll or v380.boss == p136 then
                                local _type, v391, UserId, Profile, Profile2, v392, v393

                                if v382 then
                                    Profile2 = v380.fight and v380.fight[p136]

                                    if p137 ~= "won" then
                                        v393 = if p137 == nil then "plain" elseif t3[p137] then p137 else "other"
                                        UserId = rareTrail(v380, p136)

                                        if UserId and not UserId.Settled then
                                            if #UserId.Steps >= 12 then
                                                return
                                            end

                                            _type = UserId.Steps
                                            table.insert(_type, "hook_without_fight")

                                            if v393 and not UserId.Detail then
                                                UserId.Detail = string.sub(v393, 1, 200)
                                            end
                                        end

                                        return
                                    end

                                    if not Profile2 then
                                        Profile = rareTrail(v380, p136)

                                        if Profile and not Profile.Settled then
                                            if #Profile.Steps >= 12 then
                                                return
                                            end

                                            v391 = Profile.Steps
                                            table.insert(v391, "won_no_fight")
                                        end

                                        return
                                    end

                                    if Profile2.won then
                                        return
                                    end

                                    if Profile2.lost then
                                        Profile = rareTrail(v380, p136)

                                        if Profile and not Profile.Settled then
                                            if #Profile.Steps >= 12 then
                                                return
                                            end

                                            v391 = Profile.Steps
                                            table.insert(v391, "won_after_lost")
                                        end

                                        return
                                    end

                                    if type(p138) ~= "number" or p138 < v382 then
                                        Profile2.lost = true
                                        Profile = string.format
                                        v391 = if type(p138) == "number" then tostring(p138) else "?"
                                        Profile = Profile("%s of %s", v391, (tostring(v382)))
                                        UserId = rareTrail(v380, p136)

                                        if UserId and not UserId.Settled then
                                            if #UserId.Steps >= 12 then
                                                return
                                            end

                                            _type = UserId.Steps
                                            table.insert(_type, "won_few_clicks")

                                            if not Profile or UserId.Detail then
                                                return
                                            end

                                            UserId.Detail = string.sub(Profile, 1, 200)
                                        end

                                        return
                                    end

                                    Profile = os.clock() - Profile2.started
                                    UserId = if v380.boss == p136 then CatchFight.Boss else p49.Content.Item.Fish:Get(v381, true)
                                    v391 = (1 - CatchFight.StartFill) / (CatchFight.MaxClickRate * CatchFight.Gain(UserId) - CatchFight.Decay(UserId)) * 0.9

                                    local v395

                                    if Profile < v391 then
                                        Profile2.lost = true
                                        _type = string.format("%.2f s of %.2f s", Profile, v391)
                                        v395 = rareTrail(v380, p136)

                                        if v395 and not v395.Settled then
                                            if #v395.Steps >= 12 then
                                                return
                                            end

                                            table.insert(v395.Steps, "won_too_fast")

                                            if not _type or v395.Detail then
                                                return
                                            end

                                            v395.Detail = string.sub(_type, 1, 200)
                                        end

                                        return
                                    end

                                    Profile2.won = true
                                    v379.fightUntil = nil
                                    v391 = rareTrail(v380, p136)

                                    if v391 and not v391.Settled and not (#v391.Steps >= 12) then
                                        v395 = v391.Steps
                                        table.insert(v395, "won")
                                    end
                                elseif p137 ~= nil then
                                    v392 = if t3[p137] then p137 else "other"
                                    Profile = rareTrail(v380, p136)

                                    if Profile and not Profile.Settled then
                                        if #Profile.Steps >= 12 then
                                            return
                                        end

                                        v391 = Profile.Steps
                                        table.insert(v391, "phase_unknown")

                                        if v392 and not Profile.Detail then
                                            Profile.Detail = string.sub(v392, 1, 200)
                                        end
                                    end

                                    return
                                end

                                v383 = v379.hooked[p136]

                                if not v383 then
                                    local v396

                                    if p137 ~= "won" then
                                        v393 = v380.collectAll

                                        if v393 then
                                            v396 = true
                                        else
                                            v393 = v379.windowOpen

                                            if v393 then
                                                v396 = true
                                            else
                                                UserId = p135:GetNetworkPing() * 2 + 0.25
                                                v393 = math.clamp(UserId, 1, 2)
                                                v396 = v379.windowClosedAt ~= nil and os.clock() - v379.windowClosedAt <= v393
                                            end
                                        end

                                        if not v396 then
                                            ThrowSuspect.Report(p135, 5)
                                            Profile2 = rareTrail(v380, p136)

                                            if Profile2 and not Profile2.Settled then
                                                if #Profile2.Steps >= 12 then
                                                    return
                                                end

                                                UserId = Profile2.Steps
                                                table.insert(UserId, "hook_outside_window")
                                            end

                                            return
                                        end
                                    end

                                    if not v380.collectAll then
                                        v396 = v380.hookCount
                                        UserId = v380.hookCap
                                        v391 = v380.capBonus or 0

                                        if UserId + v391 <= v396 then
                                            Profile2 = string.format
                                            v391 = v380.hookCount
                                            UserId = tostring(v391)
                                            _type = v380.hookCap + (v380.capBonus or 0)
                                            Profile2 = Profile2("%s of %s", UserId, (tostring(_type)))
                                            Profile = rareTrail(v380, p136)

                                            if Profile and not Profile.Settled then
                                                if #Profile.Steps >= 12 then
                                                    return
                                                end

                                                v391 = Profile.Steps
                                                table.insert(v391, "hook_full")

                                                if Profile2 and not Profile.Detail then
                                                    Profile.Detail = string.sub(Profile2, 1, 200)
                                                end
                                            end

                                            return
                                        end
                                    end

                                    v379.hooked[p136] = true
                                    v380.hookCount += 1
                                    v383 = rareTrail(v380, p136)

                                    if v383 and not v383.Settled then
                                        UserId = v383.Steps

                                        if not (#UserId >= 12) then
                                            UserId = v383.Steps
                                            table.insert(UserId, "hooked")
                                        end
                                    end

                                    local v397

                                    if v380.boss == p136 then
                                        v397 = p49.Config.BossEventConfig.EventOfFish(v381)

                                        if v397 then
                                            UserId = p135.UserId
                                            v391 = {
                                                Name = v397
                                            }
                                            v391.EndsAt = p49.Config.BossEventConfig.EndsAt(v397) or 0
                                            t39[UserId] = v391
                                            Profile = p49.Server.ProfileStore:GetProfile(p135)

                                            if Profile then
                                                v391 = Profile.Data.BossCaught

                                                if type(v391) ~= "table" then
                                                    Profile.Data.BossCaught = {}
                                                end

                                                Profile.Data.BossCaught[v397] = p49.Config.BossEventConfig.EndsAt(v397) or 0
                                            end
                                        end
                                    end

                                    v397 = v379.replica
                                    UserId = {
                                        "Caught"
                                    }
                                    v391 = {
                                        Name = v381
                                    }
                                    v391.Size = v380.sizes[p136] or 1
                                    v397:TableInsert(UserId, v391)

                                    if not v379.streakCap then
                                        Profile2 = p49.Server.ProfileStore:GetProfile(p135)
                                        v392 = Profile2 and p49.Config.WorldsConfig.ForPlayerData(Profile2.Data).UpgradeEffect or 1
                                        Profile = if Profile2 then p49.Config.UpgradesConfig.KeyForData(Profile2.Data) else nil

                                        if Profile2 then
                                            v379.streakCap = p49.Config.UpgradesConfig.CapacityValue(p49.Config.UpgradesConfig.LevelOf(Profile2.Data, "Capacity", Profile), v392, Profile) + p49.Modules.Items.Enchant.Add(Profile2.Data, "HookSlots", v380.rodName)
                                        else
                                            v379.streakCap = 1
                                        end
                                    end

                                    v379.streakHooks = (v379.streakHooks or 0) + 1

                                    if v379.streakHooks <= v379.streakCap + (v380.capBonus or 0) + (v380.potionCap or 0) then
                                        p49.Server.Controllers.Progression.Streak:Add(p135)
                                    end
                                end
                            else
                                v383 = v380.fight or {}
                                v380.fight = v383
                                v380.fight[p136] = {
                                    won = true,
                                    started = os.clock()
                                }
                                v379.fightUntil = nil
                                v383 = v379.hooked[p136]

                                if not v383 then
                                    local UserId, Profile

                                    if p137 ~= "won" then
                                        local v385 = v380.collectAll

                                        if not v385 then
                                            v385 = v379.windowOpen

                                            if not v385 then
                                                UserId = p135:GetNetworkPing() * 2 + 0.25
                                                v385 = math.clamp(UserId, 1, 2)

                                                if v379.windowClosedAt == nil or not (os.clock() - v379.windowClosedAt <= v385) then
                                                    ThrowSuspect.Report(p135, 5)
                                                    Profile = rareTrail(v380, p136)

                                                    if Profile and not Profile.Settled then
                                                        if #Profile.Steps >= 12 then
                                                            return
                                                        end

                                                        UserId = Profile.Steps
                                                        table.insert(UserId, "hook_outside_window")
                                                    end

                                                    return
                                                end
                                            end
                                        end
                                    end

                                    v383 = v380.collectAll

                                    local v386 = if not v383 then v380.hookCount >= v380.hookCap + (v380.capBonus or 0) else nil

                                    if v383 or not v386 then
                                        v379.hooked[p136] = true
                                        v380.hookCount += 1
                                        v383 = rareTrail(v380, p136)

                                        if v383 and not v383.Settled then
                                            UserId = v383.Steps

                                            if not (#UserId >= 12) then
                                                UserId = v383.Steps
                                                table.insert(UserId, "hooked")
                                            end
                                        end

                                        local v387, v388, Profile2

                                        if v380.boss == p136 then
                                            v388 = p49.Config.BossEventConfig.EventOfFish(v381)

                                            if v388 then
                                                UserId = p135.UserId
                                                v387 = {
                                                    Name = v388
                                                }
                                                v387.EndsAt = p49.Config.BossEventConfig.EndsAt(v388) or 0
                                                t39[UserId] = v387
                                                Profile2 = p49.Server.ProfileStore:GetProfile(p135)

                                                if Profile2 then
                                                    v387 = Profile2.Data.BossCaught

                                                    if type(v387) ~= "table" then
                                                        Profile2.Data.BossCaught = {}
                                                    end

                                                    Profile2.Data.BossCaught[v388] = p49.Config.BossEventConfig.EndsAt(v388) or 0
                                                end
                                            end
                                        end

                                        v388 = v379.replica
                                        UserId = {
                                            "Caught"
                                        }
                                        v387 = {
                                            Name = v381
                                        }
                                        v387.Size = v380.sizes[p136] or 1
                                        v388:TableInsert(UserId, v387)

                                        if not v379.streakCap then
                                            Profile = p49.Server.ProfileStore:GetProfile(p135)

                                            local v389 = Profile and p49.Config.WorldsConfig.ForPlayerData(Profile.Data).UpgradeEffect or 1

                                            Profile2 = if Profile then p49.Config.UpgradesConfig.KeyForData(Profile.Data) else nil

                                            if Profile then
                                                v379.streakCap = p49.Config.UpgradesConfig.CapacityValue(p49.Config.UpgradesConfig.LevelOf(Profile.Data, "Capacity", Profile2), v389, Profile2) + p49.Modules.Items.Enchant.Add(Profile.Data, "HookSlots", v380.rodName)
                                            else
                                                v379.streakCap = 1
                                            end
                                        end

                                        v379.streakHooks = (v379.streakHooks or 0) + 1

                                        if v379.streakHooks <= v379.streakCap + (v380.capBonus or 0) + (v380.potionCap or 0) then
                                            p49.Server.Controllers.Progression.Streak:Add(p135)
                                        end
                                    else
                                        Profile = string.format

                                        local v390 = v380.hookCount

                                        UserId = tostring(v390)
                                        Profile = Profile("%s of %s", UserId, (tostring(v380.hookCap + (v380.capBonus or 0))))

                                        local Profile2 = rareTrail(v380, p136)

                                        if Profile2 and not Profile2.Settled then
                                            if #Profile2.Steps >= 12 then
                                                return
                                            end

                                            v390 = Profile2.Steps
                                            table.insert(v390, "hook_full")

                                            if Profile and not Profile2.Detail then
                                                Profile2.Detail = string.sub(Profile, 1, 200)
                                            end
                                        end
                                    end
                                end
                            end
                        elseif v382 then
                            v380.fight = v380.fight or {}

                            if p137 == "lost" then
                                local Profile = v380.fight[p136]

                                if Profile and not Profile.won then
                                    Profile.lost = true
                                end

                                v379.fightUntil = nil

                                if not (Profile and Profile.won) then
                                    local Profile = rareTrail(v380, p136)

                                    if Profile and not Profile.Settled then
                                        if #Profile.Steps >= 12 then
                                            return
                                        end

                                        table.insert(Profile.Steps, "fight_lost")
                                    end
                                end
                            elseif not v380.fight[p136] then
                                local Profile = v380.collectAll
                                local UserId, Profile2

                                if Profile or v379.windowOpen then
                                    Profile2 = true
                                else
                                    UserId = p135:GetNetworkPing() * 2 + 0.25
                                    Profile = math.clamp(UserId, 1, 2)
                                    Profile2 = v379.windowClosedAt ~= nil and os.clock() - v379.windowClosedAt <= Profile
                                end

                                if Profile2 then
                                    for v398, v399 in pairs(v380.fight) do
                                        if not v399.won and not v399.lost and not (os.clock() - v399.started >= 65) then
                                            local v400 = p49.Server.ProfileStore:GetProfile(p135)

                                            if v400 then
                                                PlayerFlags.Flag(p135, v400, PlayerFlags.FightParallel, string.format("fight on #%d while #%d was open", p136, v398))
                                            end

                                            local sizes = string.format("#%d still open", v398)
                                            local rodName = rareTrail(v380, p136)

                                            if rodName and not rodName.Settled then
                                                if #rodName.Steps >= 12 then
                                                    return
                                                end

                                                table.insert(rodName.Steps, "fight_parallel")

                                                if not sizes or rodName.Detail then
                                                    return
                                                end

                                                rodName.Detail = string.sub(sizes, 1, 200)
                                            end

                                            return
                                        end
                                    end

                                    v380.fight[p136] = {
                                        started = os.clock()
                                    }
                                    v379.fightUntil = os.clock() + 65
                                    Profile2 = rareTrail(v380, p136)

                                    if Profile2 and not Profile2.Settled and not (#Profile2.Steps >= 12) then
                                        UserId = Profile2.Steps
                                        table.insert(UserId, "fight")
                                    end

                                    if not p139 then
                                        Profile2 = p49.Server.ProfileStore:GetProfile(p135)

                                        if Profile2 and not Profile2.Data.FightSeen then
                                            Profile2.Data.FightSeen = true
                                            Profile2:Replicate({
                                                FightSeen = true
                                            })
                                        end
                                    end
                                else
                                    ThrowSuspect.Report(p135, 5)
                                    Profile2 = string.format("%.2f s after close", os.clock() - (v379.windowClosedAt or os.clock()))
                                    Profile = rareTrail(v380, p136)

                                    if Profile and not Profile.Settled then
                                        if #Profile.Steps >= 12 then
                                            return
                                        end

                                        table.insert(Profile.Steps, "fight_outside_window")

                                        if Profile2 and not Profile.Detail then
                                            Profile.Detail = string.sub(Profile2, 1, 200)
                                        end
                                    end
                                end
                            end
                        else
                            local Profile = rareTrail(v380, p136)

                            if Profile and not Profile.Settled then
                                if #Profile.Steps >= 12 then
                                    return
                                end

                                table.insert(Profile.Steps, "fight_not_rare")

                                if p137 and not Profile.Detail then
                                    Profile.Detail = string.sub(p137, 1, 200)
                                end
                            end
                        end
                    elseif v380.specials and v380.specials[p136 - v380.schoolCount] and p137 == nil then
                        local Profile

                        if v380.collectAll or v379.windowOpen then
                            Profile = true
                        else
                            local Profile2 = math.clamp(p135:GetNetworkPing() * 2 + 0.25, 1, 2)

                            Profile = v379.windowClosedAt ~= nil and os.clock() - v379.windowClosedAt <= Profile2
                        end

                        if Profile then
                            v380.hooked[p136] = true
                        else
                            ThrowSuspect.Report(p135, 5)
                        end
                    end
                end
            else
                local v401 = rareTrail(v380, p136)

                if v401 and not v401.Settled then
                    if #v401.Steps >= 12 then
                        return
                    end

                    table.insert(v401.Steps, "cast_gone")
                end
            end
        end
    end

    p49.Events.Server("FishHooked"):Connect(function(p140, p141, p142, p143, p144) -- line: 2554
        -- upvalues: p49 (copy), t14 (copy), rareError (copy), onFishHooked (copy)
        local traceback = debug.traceback
        local v402, v403 = xpcall(onFishHooked, traceback, p140, p141, p142, p143, p144)

        if not v402 then
            local v404 = t14[p140]

            pcall(rareError, p140, v404, "hook", v403, p141)
            error(if type(v403) == "string" then string.split(v403, "\n")[1] else v403, 0)
        end

        local v405 = t14[p140]

        if not v405 or v405.claimDone or type(p141) ~= "number" or p142 ~= nil and p142 ~= "won" or v405.hooked[p141] then
            return
        end

        v405.refused = v405.refused or {}
        v405.refused[p141] = true
        p49.Events.Server("ThrowRod"):Fire(true, p140, "Unhooked", p141)
    end)

    local function claimCatch(p145, p146, p147, p148, p149) -- line: 2568
        -- upvalues: p49 (copy), t14 (copy), ThrowSuspect (copy), PlayerFlags (copy), rareTrail (copy), writeRare (copy), Exact (copy), HorsemanQuest (copy)
        p149 = p149 or t14[p145]

        if p149 and p149.throwId == p146 and type(p147) == "table" then
            if p149.claimDone then
                if not p149.settled then
                    ThrowSuspect.Report(p145, 3)
                end
            elseif p149.landedAt then
                if os.clock() - p149.startedAt + (p149.timeSaved or 0) < p149.minDuration - 0.5 then
                    ThrowSuspect.Report(p145, 1)
                else
                    p149.claimDone = true
                    PlayerFlags.Claim(p145)

                    if p149.shipPiece then
                        HorsemanQuest.Found(p49, p145, p149.shipPiece, true)
                    end

                    local Profile = p49.Server.ProfileStore:GetProfile(p145)
                    local AutoDelete = Profile and p49.Config.WorldsConfig.ForPlayerData(Profile.Data).UpgradeEffect or 1
                    local v407, v408

                    if Profile then
                        v408 = p49.Config.UpgradesConfig.KeyForData(Profile.Data)
                        v407 = p49.Config.UpgradesConfig.CapacityValue(p49.Config.UpgradesConfig.LevelOf(Profile.Data, "Capacity", v408), AutoDelete, v408) + p49.Modules.Items.Enchant.Add(Profile.Data, "HookSlots", p149.rodName)
                    else
                        v407 = 1
                    end

                    local function result() -- line: 2608
                        -- upvalues: p145 (copy), p49 (copy)
                        return p49.Services.Backpack:GetCap(p145)
                    end

                    local ok

                    ok, result = pcall(result)
                    v408 = if ok and result then math.max(result.Cap - result.Count, 0) else v407
                    v407 += (p149.capBonus or 0) + (p149.potionCap or 0)

                    if p149.collectAll then
                        v408 = 1e999
                        v407 = 1e999
                    end

                    local AutoSell = Profile and (Profile.Data.Gamepasses or {})["Auto Sell"] == true and Profile.Data.AutoSell or nil
                    local AutoDelete2 = Profile and Profile.Data.AutoDelete or nil

                    AutoDelete = p49.Modules.Items.AutoDelete

                    local Lock = p49.Modules.Items.Lock
                    local v410 = Profile and Profile.Data.AutoLock
                    local v411 = if Profile then p49.Modules.Items.Enchant.Add(Profile.Data, "SellValue", p149.rodName) else 0
                    local v412 = if Profile then p49.Config.SkinBoostConfig.WornDoubleCatch(Profile.Data) + p49.Config.PetBoostConfig.EquippedDoubleCatch(Profile.Data) else 0
                    local v413 = tonumber(p145:GetAttribute("DoubleCatchLeft")) or 0
                    local v414, v415

                    if v413 > 0 then
                        if v413 > 1 then
                            v414 = v413 - 1
                        end

                        v415 = 1
                        p145:SetAttribute("DoubleCatchLeft", v414)
                    else
                        v415 = v412
                    end

                    local t55 = {}
                    local t56 = {}
                    local t57 = {}
                    local v416 = table.clone(p147)
                    local t58 = {}

                    for _, v417 in ipairs(p147) do
                        t58[v417] = true
                    end

                    local t59 = {}

                    for v418 in pairs(p149.hooked) do
                        if not t58[v418] then
                            table.insert(t59, v418)
                        end
                    end

                    table.sort(t59)
                    table.move(t59, 1, #t59, #v416 + 1, v416)

                    local n8 = 0
                    local n9 = 0
                    local n10 = 0
                    local n11 = 0

                    v414 = 0

                    local n12 = 0
                    local n13 = 0
                    local v419, ok2, v420, v421, v422, v423, result2

                    for _, v424 in ipairs(v416) do
                        if type(v424) == "number" and not p149.claimed[v424] then
                            v419 = rareTrail(p149, v424)

                            if v419 then
                                v419.InClaim = true
                            end

                            local v425, v426, Data, v427, v428, v429, Data2, Item, t60, t61, v430, v431, v432, t62, v433, t63, t64, t65, t66, t67

                            if not (v407 <= n9) then
                                ok2 = p149.hooked[v424]

                                if ok2 then
                                    ok2 = p149.names[v424]

                                    if ok2 then
                                        result2 = p149.fightRequired

                                        if result2 then
                                            result2 = p149.fightRequired[v424]

                                            if result2 then
                                                result2 = p149.fight and p149.fight[v424]

                                                if result2 then
                                                    v422 = result2.won

                                                    if v422 then
                                                        result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                        v422 = result2 and result2.Rarity or "Common"
                                                        v421 = p149.mutations[v424] or nil
                                                        v425 = Lock.ShouldAutoLock(v410, v422)
                                                        v423 = result2 ~= nil and result2.Relic ~= nil
                                                        result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                        v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                        if not v423 and Profile then
                                                            v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                            if v428 > 0 then
                                                                v427 = math.random()

                                                                if v427 < v428 then
                                                                    v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                                    if not (v427 > 1) then
                                                                        v427 = nil
                                                                    end
                                                                else
                                                                    v427 = nil
                                                                end
                                                            end
                                                        end

                                                        v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                        if v426 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_sold"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = p49.Config.CandyConfig.Payout
                                                            Data2 = Profile and Profile.Data
                                                            Item = p49.Services.Item
                                                            t60 = {
                                                                Type = "Fish",
                                                                Name = ok2
                                                            }
                                                            t61 = {
                                                                Size = v429,
                                                                Mutation = v421
                                                            }

                                                            if v411 < 0 then
                                                                t61.SellMod = v411
                                                            else
                                                                t61.SellMod = nil
                                                            end

                                                            t61.Midas = v427
                                                            t60.Data = t61
                                                            v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                            if v430 == p49.Config.CandyConfig.Currency then
                                                                n13 += v431
                                                            else
                                                                n11 += v431
                                                                n12 = math.max(n12, v431)
                                                            end

                                                            v414 += 1

                                                            if v419 then
                                                                v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                            end

                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = v431

                                                            if v430 == "Cash" then
                                                                t62.Currency = nil
                                                            else
                                                                t62.Currency = v430
                                                            end

                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                if v430 == p49.Config.CandyConfig.Currency then
                                                                    n13 += v431
                                                                else
                                                                    n11 += v431
                                                                end

                                                                v414 += 1
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v428 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_deleted"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v423 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62
                                                            v433 = v415 > 0
                                                        elseif result2 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 then
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif not (v408 <= n10) then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            n10 += 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                                n10 += 1
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        else
                                                            v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                            Data = rareTrail(p149, v424)

                                                            if Data and not Data.Settled and not (#Data.Steps >= 12) then
                                                                v430 = Data.Steps
                                                                table.insert(v430, "claim_bag_full")

                                                                if v427 and not Data.Detail then
                                                                    Data.Detail = string.sub(v427, 1, 200)
                                                                end
                                                            end
                                                        end
                                                    else
                                                        v422 = rareTrail(p149, v424)

                                                        if v422 and not v422.Settled then
                                                            v421 = v422.Steps

                                                            if not (#v421 >= 12) then
                                                                v421 = v422.Steps
                                                                table.insert(v421, "claim_fight_not_won")
                                                            end
                                                        end
                                                    end
                                                else
                                                    v422 = rareTrail(p149, v424)

                                                    if v422 and not v422.Settled then
                                                        v421 = v422.Steps

                                                        if not (#v421 >= 12) then
                                                            v421 = v422.Steps
                                                            table.insert(v421, "claim_fight_not_won")
                                                        end
                                                    end
                                                end
                                            else
                                                result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                v422 = result2 and result2.Rarity or "Common"
                                                v421 = p149.mutations[v424] or nil
                                                v425 = Lock.ShouldAutoLock(v410, v422)
                                                v423 = result2 ~= nil and result2.Relic ~= nil
                                                result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                if not v423 and Profile then
                                                    v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                    if v428 > 0 then
                                                        v427 = math.random()

                                                        if v427 < v428 then
                                                            v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                            if not (v427 > 1) then
                                                                v427 = nil
                                                            end
                                                        else
                                                            v427 = nil
                                                        end
                                                    end
                                                end

                                                v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                if v426 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_sold"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = p49.Config.CandyConfig.Payout
                                                    Data2 = Profile and Profile.Data
                                                    Item = p49.Services.Item
                                                    t60 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    t61 = {
                                                        Size = v429,
                                                        Mutation = v421
                                                    }

                                                    if v411 < 0 then
                                                        t61.SellMod = v411
                                                    else
                                                        t61.SellMod = nil
                                                    end

                                                    t61.Midas = v427
                                                    t60.Data = t61
                                                    v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                        n12 = math.max(n12, v431)
                                                    end

                                                    v414 += 1

                                                    if v419 then
                                                        v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                    end

                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = v431

                                                    if v430 == "Cash" then
                                                        t62.Currency = nil
                                                    else
                                                        t62.Currency = v430
                                                    end

                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        if v430 == p49.Config.CandyConfig.Currency then
                                                            n13 += v431
                                                        else
                                                            n11 += v431
                                                        end

                                                        v414 += 1
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v428 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_deleted"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v423 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62
                                                    v433 = v415 > 0
                                                elseif result2 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 then
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v408 <= n10 then
                                                    v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                    Data = rareTrail(p149, v424)

                                                    if Data and not Data.Settled then
                                                        v430 = Data.Steps

                                                        if not (#v430 >= 12) then
                                                            v430 = Data.Steps
                                                            table.insert(v430, "claim_bag_full")

                                                            if v427 and not Data.Detail then
                                                                Data.Detail = string.sub(v427, 1, 200)
                                                            end
                                                        end
                                                    end
                                                else
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    n10 += 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                        n10 += 1
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                end
                                            end
                                        else
                                            result2 = p49.Content.Item.Fish:Get(ok2, true)
                                            v422 = result2 and result2.Rarity or "Common"
                                            v421 = p149.mutations[v424] or nil
                                            v425 = Lock.ShouldAutoLock(v410, v422)
                                            v423 = result2 ~= nil and result2.Relic ~= nil
                                            result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                            v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                            if not v423 and Profile then
                                                v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                if v428 > 0 then
                                                    v427 = math.random()

                                                    if v427 < v428 then
                                                        v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                        if not (v427 > 1) then
                                                            v427 = nil
                                                        end
                                                    else
                                                        v427 = nil
                                                    end
                                                end
                                            end

                                            v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                            if v426 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_sold"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v430 = p49.Config.CandyConfig.Payout
                                                Data2 = Profile and Profile.Data
                                                Item = p49.Services.Item
                                                t60 = {
                                                    Type = "Fish",
                                                    Name = ok2
                                                }
                                                t61 = {
                                                    Size = v429,
                                                    Mutation = v421
                                                }

                                                if v411 < 0 then
                                                    t61.SellMod = v411
                                                else
                                                    t61.SellMod = nil
                                                end

                                                t61.Midas = v427
                                                t60.Data = t61
                                                v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                if v430 == p49.Config.CandyConfig.Currency then
                                                    n13 += v431
                                                else
                                                    n11 += v431
                                                    n12 = math.max(n12, v431)
                                                end

                                                v414 += 1

                                                if v419 then
                                                    v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                end

                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = v431

                                                if v430 == "Cash" then
                                                    t62.Currency = nil
                                                else
                                                    t62.Currency = v430
                                                end

                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                    end

                                                    v414 += 1
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v428 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_deleted"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v423 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62
                                                v433 = v415 > 0
                                            elseif result2 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 then
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v408 <= n10 then
                                                v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                Data = rareTrail(p149, v424)

                                                if Data and not Data.Settled then
                                                    v430 = Data.Steps

                                                    if not (#v430 >= 12) then
                                                        v430 = Data.Steps
                                                        table.insert(v430, "claim_bag_full")

                                                        if v427 and not Data.Detail then
                                                            Data.Detail = string.sub(v427, 1, 200)
                                                        end
                                                    end
                                                end
                                            else
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                n10 += 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                    n10 += 1
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            end
                                        end
                                    else
                                        result2 = p149.specials

                                        if result2 then
                                            result2 = p149.specials[v424 - p149.schoolCount]

                                            if result2 then
                                                result2 = v424 - p149.schoolCount
                                                v422 = p149.specials[result2]
                                                p149.specials[result2] = false
                                                result2 = p149.treasureFind == v422

                                                if result2 then
                                                    p149.treasureFind = nil
                                                end

                                                v420 = p49.Server.Controllers.Fishing.FishingObject

                                                if v420 then
                                                    v421 = task.spawn
                                                    t63 = {}
                                                    t63[1] = v420
                                                    t64 = {}
                                                    t64[1] = p145
                                                    t65 = {}
                                                    t65[1] = v422
                                                    t66 = {}
                                                    t66[1] = p149
                                                    t67 = {}
                                                    t67[1] = result2
                                                    v421(((function(p150, p151, p152, p153, p154)
                                                        return function() -- line: 2797
                                                            -- upvalues: p150 (copy), p151 (copy), p152 (copy), p153 (copy), p154 (copy)
                                                            p150[1]:Claim(p151[1], p152[1], p153[1].rush, p154[1])
                                                        end
                                                    end)(t63, t64, t65, t66, t67)))
                                                end
                                            end
                                        end
                                    end
                                else
                                    if not p149.refused or not p149.refused[v424] then
                                        n8 += 1
                                    end

                                    ok2 = rareTrail(p149, v424)

                                    if ok2 and not ok2.Settled then
                                        v422 = ok2.Steps

                                        if not (#v422 >= 12) then
                                            v422 = ok2.Steps
                                            table.insert(v422, "claim_not_hooked")
                                        end
                                    end
                                end
                            elseif v424 == p149.boss then
                                ok2 = p149.hooked[v424]

                                if ok2 then
                                    ok2 = p149.names[v424]

                                    if ok2 then
                                        result2 = p149.fightRequired

                                        if result2 then
                                            result2 = p149.fightRequired[v424]

                                            if result2 then
                                                result2 = p149.fight and p149.fight[v424]

                                                if result2 then
                                                    v422 = result2.won

                                                    if v422 then
                                                        result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                        v422 = result2 and result2.Rarity or "Common"
                                                        v421 = p149.mutations[v424] or nil
                                                        v425 = Lock.ShouldAutoLock(v410, v422)
                                                        v423 = result2 ~= nil and result2.Relic ~= nil
                                                        result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                        v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                        if v423 then
                                                            v427 = nil
                                                        elseif Profile then
                                                            v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                            if v428 > 0 then
                                                                v427 = math.random()

                                                                if v427 < v428 then
                                                                    v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                                    if not (v427 > 1) then
                                                                        v427 = nil
                                                                    end
                                                                else
                                                                    v427 = nil
                                                                end
                                                            else
                                                                v427 = nil
                                                            end
                                                        else
                                                            v427 = nil
                                                        end

                                                        v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                        if v426 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_sold"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = p49.Config.CandyConfig.Payout
                                                            Data2 = Profile and Profile.Data
                                                            Item = p49.Services.Item
                                                            t60 = {
                                                                Type = "Fish",
                                                                Name = ok2
                                                            }
                                                            t61 = {
                                                                Size = v429,
                                                                Mutation = v421
                                                            }

                                                            if v411 < 0 then
                                                                t61.SellMod = v411
                                                            else
                                                                t61.SellMod = nil
                                                            end

                                                            t61.Midas = v427
                                                            t60.Data = t61
                                                            v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                            if v430 == p49.Config.CandyConfig.Currency then
                                                                n13 += v431
                                                            else
                                                                n11 += v431
                                                                n12 = math.max(n12, v431)
                                                            end

                                                            v414 += 1

                                                            if v419 then
                                                                v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                            end

                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = v431

                                                            if v430 == "Cash" then
                                                                t62.Currency = nil
                                                            else
                                                                t62.Currency = v430
                                                            end

                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                if v430 == p49.Config.CandyConfig.Currency then
                                                                    n13 += v431
                                                                else
                                                                    n11 += v431
                                                                end

                                                                v414 += 1
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v428 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_deleted"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v423 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62
                                                            v433 = v415 > 0
                                                        elseif result2 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 then
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v408 <= n10 then
                                                            v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                            Data = rareTrail(p149, v424)

                                                            if Data and not Data.Settled then
                                                                v430 = Data.Steps

                                                                if not (#v430 >= 12) then
                                                                    v430 = Data.Steps
                                                                    table.insert(v430, "claim_bag_full")

                                                                    if v427 and not Data.Detail then
                                                                        Data.Detail = string.sub(v427, 1, 200)
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            n10 += 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                                n10 += 1
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        end
                                                    else
                                                        v422 = rareTrail(p149, v424)

                                                        if v422 and not v422.Settled then
                                                            v421 = v422.Steps

                                                            if not (#v421 >= 12) then
                                                                v421 = v422.Steps
                                                                table.insert(v421, "claim_fight_not_won")
                                                            end
                                                        end
                                                    end
                                                else
                                                    v422 = rareTrail(p149, v424)

                                                    if v422 and not v422.Settled then
                                                        v421 = v422.Steps

                                                        if not (#v421 >= 12) then
                                                            v421 = v422.Steps
                                                            table.insert(v421, "claim_fight_not_won")
                                                        end
                                                    end
                                                end
                                            else
                                                result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                v422 = result2 and result2.Rarity or "Common"
                                                v421 = p149.mutations[v424] or nil
                                                v425 = Lock.ShouldAutoLock(v410, v422)
                                                v423 = result2 ~= nil and result2.Relic ~= nil
                                                result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                if v423 then
                                                    v427 = nil
                                                elseif Profile then
                                                    v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                    if v428 > 0 then
                                                        v427 = math.random()

                                                        if v427 < v428 then
                                                            v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                            if not (v427 > 1) then
                                                                v427 = nil
                                                            end
                                                        else
                                                            v427 = nil
                                                        end
                                                    else
                                                        v427 = nil
                                                    end
                                                else
                                                    v427 = nil
                                                end

                                                v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                if v426 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_sold"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = p49.Config.CandyConfig.Payout
                                                    Data2 = Profile and Profile.Data
                                                    Item = p49.Services.Item
                                                    t60 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    t61 = {
                                                        Size = v429,
                                                        Mutation = v421
                                                    }

                                                    if v411 < 0 then
                                                        t61.SellMod = v411
                                                    else
                                                        t61.SellMod = nil
                                                    end

                                                    t61.Midas = v427
                                                    t60.Data = t61
                                                    v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                        n12 = math.max(n12, v431)
                                                    end

                                                    v414 += 1

                                                    if v419 then
                                                        v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                    end

                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = v431

                                                    if v430 == "Cash" then
                                                        t62.Currency = nil
                                                    else
                                                        t62.Currency = v430
                                                    end

                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        if v430 == p49.Config.CandyConfig.Currency then
                                                            n13 += v431
                                                        else
                                                            n11 += v431
                                                        end

                                                        v414 += 1
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v428 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_deleted"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v423 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62
                                                    v433 = v415 > 0
                                                elseif result2 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 then
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v408 <= n10 then
                                                    v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                    Data = rareTrail(p149, v424)

                                                    if Data and not Data.Settled then
                                                        v430 = Data.Steps

                                                        if not (#v430 >= 12) then
                                                            v430 = Data.Steps
                                                            table.insert(v430, "claim_bag_full")

                                                            if v427 and not Data.Detail then
                                                                Data.Detail = string.sub(v427, 1, 200)
                                                            end
                                                        end
                                                    end
                                                else
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    n10 += 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                        n10 += 1
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                end
                                            end
                                        else
                                            result2 = p49.Content.Item.Fish:Get(ok2, true)
                                            v422 = result2 and result2.Rarity or "Common"
                                            v421 = p149.mutations[v424] or nil
                                            v425 = Lock.ShouldAutoLock(v410, v422)
                                            v423 = result2 ~= nil and result2.Relic ~= nil
                                            result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                            v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                            if v423 then
                                                v427 = nil
                                            elseif Profile then
                                                v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                if v428 > 0 then
                                                    v427 = math.random()

                                                    if v427 < v428 then
                                                        v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                        if not (v427 > 1) then
                                                            v427 = nil
                                                        end
                                                    else
                                                        v427 = nil
                                                    end
                                                else
                                                    v427 = nil
                                                end
                                            else
                                                v427 = nil
                                            end

                                            v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                            if v426 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_sold"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v430 = p49.Config.CandyConfig.Payout
                                                Data2 = Profile and Profile.Data
                                                Item = p49.Services.Item
                                                t60 = {
                                                    Type = "Fish",
                                                    Name = ok2
                                                }
                                                t61 = {
                                                    Size = v429,
                                                    Mutation = v421
                                                }

                                                if v411 < 0 then
                                                    t61.SellMod = v411
                                                else
                                                    t61.SellMod = nil
                                                end

                                                t61.Midas = v427
                                                t60.Data = t61
                                                v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                if v430 == p49.Config.CandyConfig.Currency then
                                                    n13 += v431
                                                else
                                                    n11 += v431
                                                    n12 = math.max(n12, v431)
                                                end

                                                v414 += 1

                                                if v419 then
                                                    v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                end

                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = v431

                                                if v430 == "Cash" then
                                                    t62.Currency = nil
                                                else
                                                    t62.Currency = v430
                                                end

                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                    end

                                                    v414 += 1
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v428 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_deleted"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v423 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62
                                                v433 = v415 > 0
                                            elseif result2 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 then
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v408 <= n10 then
                                                v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                Data = rareTrail(p149, v424)

                                                if Data and not Data.Settled then
                                                    v430 = Data.Steps

                                                    if not (#v430 >= 12) then
                                                        v430 = Data.Steps
                                                        table.insert(v430, "claim_bag_full")

                                                        if v427 and not Data.Detail then
                                                            Data.Detail = string.sub(v427, 1, 200)
                                                        end
                                                    end
                                                end
                                            else
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                n10 += 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                    n10 += 1
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            end
                                        end
                                    else
                                        result2 = p149.specials

                                        if result2 then
                                            result2 = p149.specials[v424 - p149.schoolCount]

                                            if result2 then
                                                result2 = v424 - p149.schoolCount
                                                v422 = p149.specials[result2]
                                                p149.specials[result2] = false
                                                result2 = p149.treasureFind == v422

                                                if result2 then
                                                    p149.treasureFind = nil
                                                end

                                                v420 = p49.Server.Controllers.Fishing.FishingObject

                                                if v420 then
                                                    v421 = task.spawn
                                                    t63 = {}
                                                    t63[1] = v420
                                                    t64 = {}
                                                    t64[1] = p145
                                                    t65 = {}
                                                    t65[1] = v422
                                                    t66 = {}
                                                    t66[1] = p149
                                                    t67 = {}
                                                    t67[1] = result2
                                                    v421(((function(p155, p156, p157, p158, p159)
                                                        return function() -- line: 2797
                                                            -- upvalues: p155 (copy), p156 (copy), p157 (copy), p158 (copy), p159 (copy)
                                                            p155[1]:Claim(p156[1], p157[1], p158[1].rush, p159[1])
                                                        end
                                                    end)(t63, t64, t65, t66, t67)))
                                                end
                                            end
                                        end
                                    end
                                else
                                    if not p149.refused or not p149.refused[v424] then
                                        n8 += 1
                                    end

                                    ok2 = rareTrail(p149, v424)

                                    if ok2 and not ok2.Settled then
                                        v422 = ok2.Steps

                                        if not (#v422 >= 12) then
                                            v422 = ok2.Steps
                                            table.insert(v422, "claim_not_hooked")
                                        end
                                    end
                                end
                            elseif not p149.specials then
                                ok2 = string.format("%s of %s", tostring(n9), (tostring(v407)))
                                result2 = rareTrail(p149, v424)

                                if result2 and not result2.Settled then
                                    v422 = result2.Steps

                                    if not (#v422 >= 12) then
                                        v422 = result2.Steps
                                        table.insert(v422, "claim_hook_cap")

                                        if ok2 and not result2.Detail then
                                            result2.Detail = string.sub(ok2, 1, 200)
                                        end
                                    end
                                end
                            elseif p149.specials[v424 - p149.schoolCount] then
                                ok2 = p149.hooked[v424]

                                if ok2 then
                                    ok2 = p149.names[v424]

                                    if ok2 then
                                        result2 = p149.fightRequired

                                        if result2 then
                                            result2 = p149.fightRequired[v424]

                                            if result2 then
                                                result2 = p149.fight and p149.fight[v424]

                                                if result2 then
                                                    v422 = result2.won

                                                    if v422 then
                                                        result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                        v422 = result2 and result2.Rarity or "Common"
                                                        v421 = p149.mutations[v424] or nil
                                                        v425 = Lock.ShouldAutoLock(v410, v422)
                                                        v423 = result2 ~= nil and result2.Relic ~= nil
                                                        result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                        v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                        if v423 then
                                                            v427 = nil
                                                        elseif Profile then
                                                            v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                            if v428 > 0 then
                                                                v427 = math.random()

                                                                if v427 < v428 then
                                                                    v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                                    if not (v427 > 1) then
                                                                        v427 = nil
                                                                    end
                                                                else
                                                                    v427 = nil
                                                                end
                                                            else
                                                                v427 = nil
                                                            end
                                                        else
                                                            v427 = nil
                                                        end

                                                        v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                        if v426 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_sold"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = p49.Config.CandyConfig.Payout
                                                            Data2 = Profile and Profile.Data
                                                            Item = p49.Services.Item
                                                            t60 = {
                                                                Type = "Fish",
                                                                Name = ok2
                                                            }
                                                            t61 = {
                                                                Size = v429,
                                                                Mutation = v421
                                                            }

                                                            if v411 < 0 then
                                                                t61.SellMod = v411
                                                            else
                                                                t61.SellMod = nil
                                                            end

                                                            t61.Midas = v427
                                                            t60.Data = t61
                                                            v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                            if v430 == p49.Config.CandyConfig.Currency then
                                                                n13 += v431
                                                            else
                                                                n11 += v431
                                                                n12 = math.max(n12, v431)
                                                            end

                                                            v414 += 1

                                                            if v419 then
                                                                v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                            end

                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = v431

                                                            if v430 == "Cash" then
                                                                t62.Currency = nil
                                                            else
                                                                t62.Currency = v430
                                                            end

                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                if v430 == p49.Config.CandyConfig.Currency then
                                                                    n13 += v431
                                                                else
                                                                    n11 += v431
                                                                end

                                                                v414 += 1
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v428 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1

                                                            if v419 then
                                                                v419.LeftBag = "auto_deleted"
                                                            end

                                                            v429 = p149.sizes[v424] or 1
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and not v423 and math.random() < v415 then
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v423 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62
                                                            v433 = v415 > 0
                                                        elseif result2 then
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 then
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        elseif v408 <= n10 then
                                                            v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                            Data = rareTrail(p149, v424)

                                                            if Data and not Data.Settled then
                                                                v430 = Data.Steps

                                                                if not (#v430 >= 12) then
                                                                    v430 = Data.Steps
                                                                    table.insert(v430, "claim_bag_full")

                                                                    if v427 and not Data.Detail then
                                                                        Data.Detail = string.sub(v427, 1, 200)
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            p149.claimed[v424] = true
                                                            n9 += 1
                                                            v429 = p149.sizes[v424] or 1
                                                            n10 += 1
                                                            v430 = {
                                                                Size = v429
                                                            }

                                                            if v421 then
                                                                v430.Mutation = v421
                                                            end

                                                            if v425 then
                                                                v430.Locked = true
                                                            end

                                                            if v411 < 0 then
                                                                v430.SellMod = v411
                                                            end

                                                            if v427 then
                                                                v430.Midas = v427
                                                            end

                                                            t56[#t56 + 1] = {
                                                                Type = "Fish",
                                                                Name = ok2,
                                                                Data = v430
                                                            }
                                                            v432 = #t57 + 1
                                                            t62 = {
                                                                Name = ok2,
                                                                Rarity = v422
                                                            }
                                                            Data2 = p49.Content.Item.Fish
                                                            Item = {
                                                                Name = ok2
                                                            }
                                                            Item.Data = {
                                                                Size = v429
                                                            }
                                                            t62.Weight = Data2:GetWeight(Item)
                                                            t62.Size = v429
                                                            t62.Mutation = v421
                                                            t62.AutoDeleted = v428 or nil
                                                            t62.AutoSold = v426 or nil
                                                            t62.SoldFor = nil
                                                            t62.Currency = nil
                                                            t62.Midas = v427
                                                            t57[v432] = t62

                                                            if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                                n10 += 1
                                                                v430 = #t56 + 1
                                                                v431 = {
                                                                    Type = "Fish",
                                                                    Name = ok2
                                                                }
                                                                v431.Data = table.clone(t56[#t56].Data)
                                                                t56[v430] = v431
                                                                t57[#t57 + 1] = table.clone(t57[#t57])
                                                                Data2 = {
                                                                    Name = ok2,
                                                                    Rarity = v422
                                                                }
                                                                table.insert(t55, Data2)
                                                            end
                                                        end
                                                    else
                                                        v422 = rareTrail(p149, v424)

                                                        if v422 and not v422.Settled then
                                                            v421 = v422.Steps

                                                            if not (#v421 >= 12) then
                                                                v421 = v422.Steps
                                                                table.insert(v421, "claim_fight_not_won")
                                                            end
                                                        end
                                                    end
                                                else
                                                    v422 = rareTrail(p149, v424)

                                                    if v422 and not v422.Settled then
                                                        v421 = v422.Steps

                                                        if not (#v421 >= 12) then
                                                            v421 = v422.Steps
                                                            table.insert(v421, "claim_fight_not_won")
                                                        end
                                                    end
                                                end
                                            else
                                                result2 = p49.Content.Item.Fish:Get(ok2, true)
                                                v422 = result2 and result2.Rarity or "Common"
                                                v421 = p149.mutations[v424] or nil
                                                v425 = Lock.ShouldAutoLock(v410, v422)
                                                v423 = result2 ~= nil and result2.Relic ~= nil
                                                result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                                v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                                if v423 then
                                                    v427 = nil
                                                elseif Profile then
                                                    v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                    if v428 > 0 then
                                                        v427 = math.random()

                                                        if v427 < v428 then
                                                            v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                            if not (v427 > 1) then
                                                                v427 = nil
                                                            end
                                                        else
                                                            v427 = nil
                                                        end
                                                    else
                                                        v427 = nil
                                                    end
                                                else
                                                    v427 = nil
                                                end

                                                v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                                if v426 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_sold"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = p49.Config.CandyConfig.Payout
                                                    Data2 = Profile and Profile.Data
                                                    Item = p49.Services.Item
                                                    t60 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    t61 = {
                                                        Size = v429,
                                                        Mutation = v421
                                                    }

                                                    if v411 < 0 then
                                                        t61.SellMod = v411
                                                    else
                                                        t61.SellMod = nil
                                                    end

                                                    t61.Midas = v427
                                                    t60.Data = t61
                                                    v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                        n12 = math.max(n12, v431)
                                                    end

                                                    v414 += 1

                                                    if v419 then
                                                        v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                    end

                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = v431

                                                    if v430 == "Cash" then
                                                        t62.Currency = nil
                                                    else
                                                        t62.Currency = v430
                                                    end

                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        if v430 == p49.Config.CandyConfig.Currency then
                                                            n13 += v431
                                                        else
                                                            n11 += v431
                                                        end

                                                        v414 += 1
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v428 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1

                                                    if v419 then
                                                        v419.LeftBag = "auto_deleted"
                                                    end

                                                    v429 = p149.sizes[v424] or 1
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and not v423 and math.random() < v415 then
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v423 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62
                                                    v433 = v415 > 0
                                                elseif result2 then
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 then
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                elseif v408 <= n10 then
                                                    v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                    Data = rareTrail(p149, v424)

                                                    if Data and not Data.Settled then
                                                        v430 = Data.Steps

                                                        if not (#v430 >= 12) then
                                                            v430 = Data.Steps
                                                            table.insert(v430, "claim_bag_full")

                                                            if v427 and not Data.Detail then
                                                                Data.Detail = string.sub(v427, 1, 200)
                                                            end
                                                        end
                                                    end
                                                else
                                                    p149.claimed[v424] = true
                                                    n9 += 1
                                                    v429 = p149.sizes[v424] or 1
                                                    n10 += 1
                                                    v430 = {
                                                        Size = v429
                                                    }

                                                    if v421 then
                                                        v430.Mutation = v421
                                                    end

                                                    if v425 then
                                                        v430.Locked = true
                                                    end

                                                    if v411 < 0 then
                                                        v430.SellMod = v411
                                                    end

                                                    if v427 then
                                                        v430.Midas = v427
                                                    end

                                                    t56[#t56 + 1] = {
                                                        Type = "Fish",
                                                        Name = ok2,
                                                        Data = v430
                                                    }
                                                    v432 = #t57 + 1
                                                    t62 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    Data2 = p49.Content.Item.Fish
                                                    Item = {
                                                        Name = ok2
                                                    }
                                                    Item.Data = {
                                                        Size = v429
                                                    }
                                                    t62.Weight = Data2:GetWeight(Item)
                                                    t62.Size = v429
                                                    t62.Mutation = v421
                                                    t62.AutoDeleted = v428 or nil
                                                    t62.AutoSold = v426 or nil
                                                    t62.SoldFor = nil
                                                    t62.Currency = nil
                                                    t62.Midas = v427
                                                    t57[v432] = t62

                                                    if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                        n10 += 1
                                                        v430 = #t56 + 1
                                                        v431 = {
                                                            Type = "Fish",
                                                            Name = ok2
                                                        }
                                                        v431.Data = table.clone(t56[#t56].Data)
                                                        t56[v430] = v431
                                                        t57[#t57 + 1] = table.clone(t57[#t57])
                                                        Data2 = {
                                                            Name = ok2,
                                                            Rarity = v422
                                                        }
                                                        table.insert(t55, Data2)
                                                    end
                                                end
                                            end
                                        else
                                            result2 = p49.Content.Item.Fish:Get(ok2, true)
                                            v422 = result2 and result2.Rarity or "Common"
                                            v421 = p149.mutations[v424] or nil
                                            v425 = Lock.ShouldAutoLock(v410, v422)
                                            v423 = result2 ~= nil and result2.Relic ~= nil
                                            result2 = p149.fightRequired ~= nil and p149.fightRequired[v424] ~= nil
                                            v426 = not v425 and not v423 and AutoDelete.Matches(AutoSell, v422, v421)

                                            if v423 then
                                                v427 = nil
                                            elseif Profile then
                                                v428 = p49.Config.EnchantConfig.MidasChance(p49.Modules.Items.Enchant.Add(Profile.Data, "Midas", p149.rodName), v422)

                                                if v428 > 0 then
                                                    v427 = math.random()

                                                    if v427 < v428 then
                                                        v427 = p49.Modules.Items.Enchant.Best(Profile.Data, "MidasMulti", p149.rodName) or 1

                                                        if not (v427 > 1) then
                                                            v427 = nil
                                                        end
                                                    else
                                                        v427 = nil
                                                    end
                                                else
                                                    v427 = nil
                                                end
                                            else
                                                v427 = nil
                                            end

                                            v428 = not (v425 or v426 or v423 or v427) and AutoDelete.Matches(AutoDelete2, v422, v421)

                                            if v426 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_sold"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v430 = p49.Config.CandyConfig.Payout
                                                Data2 = Profile and Profile.Data
                                                Item = p49.Services.Item
                                                t60 = {
                                                    Type = "Fish",
                                                    Name = ok2
                                                }
                                                t61 = {
                                                    Size = v429,
                                                    Mutation = v421
                                                }

                                                if v411 < 0 then
                                                    t61.SellMod = v411
                                                else
                                                    t61.SellMod = nil
                                                end

                                                t61.Midas = v427
                                                t60.Data = t61
                                                v430, v431 = v430(p49, Data2, ok2, Item:GetSellValue(p145, t60, p149.rodName))

                                                if v430 == p49.Config.CandyConfig.Currency then
                                                    n13 += v431
                                                else
                                                    n11 += v431
                                                    n12 = math.max(n12, v431)
                                                end

                                                v414 += 1

                                                if v419 then
                                                    v419.Detail = string.format("%s %s", tostring(v431), v430)
                                                end

                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = v431

                                                if v430 == "Cash" then
                                                    t62.Currency = nil
                                                else
                                                    t62.Currency = v430
                                                end

                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    if v430 == p49.Config.CandyConfig.Currency then
                                                        n13 += v431
                                                    else
                                                        n11 += v431
                                                    end

                                                    v414 += 1
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v428 then
                                                p149.claimed[v424] = true
                                                n9 += 1

                                                if v419 then
                                                    v419.LeftBag = "auto_deleted"
                                                end

                                                v429 = p149.sizes[v424] or 1
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and not v423 and math.random() < v415 then
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v423 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62
                                                v433 = v415 > 0
                                            elseif result2 then
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 then
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            elseif v408 <= n10 then
                                                v427 = string.format("%s of %s", tostring(n10), (tostring(v408)))
                                                Data = rareTrail(p149, v424)

                                                if Data and not Data.Settled then
                                                    v430 = Data.Steps

                                                    if not (#v430 >= 12) then
                                                        v430 = Data.Steps
                                                        table.insert(v430, "claim_bag_full")

                                                        if v427 and not Data.Detail then
                                                            Data.Detail = string.sub(v427, 1, 200)
                                                        end
                                                    end
                                                end
                                            else
                                                p149.claimed[v424] = true
                                                n9 += 1
                                                v429 = p149.sizes[v424] or 1
                                                n10 += 1
                                                v430 = {
                                                    Size = v429
                                                }

                                                if v421 then
                                                    v430.Mutation = v421
                                                end

                                                if v425 then
                                                    v430.Locked = true
                                                end

                                                if v411 < 0 then
                                                    v430.SellMod = v411
                                                end

                                                if v427 then
                                                    v430.Midas = v427
                                                end

                                                t56[#t56 + 1] = {
                                                    Type = "Fish",
                                                    Name = ok2,
                                                    Data = v430
                                                }
                                                v432 = #t57 + 1
                                                t62 = {
                                                    Name = ok2,
                                                    Rarity = v422
                                                }
                                                Data2 = p49.Content.Item.Fish
                                                Item = {
                                                    Name = ok2
                                                }
                                                Item.Data = {
                                                    Size = v429
                                                }
                                                t62.Weight = Data2:GetWeight(Item)
                                                t62.Size = v429
                                                t62.Mutation = v421
                                                t62.AutoDeleted = v428 or nil
                                                t62.AutoSold = v426 or nil
                                                t62.SoldFor = nil
                                                t62.Currency = nil
                                                t62.Midas = v427
                                                t57[v432] = t62

                                                if v415 > 0 and math.random() < v415 and n10 < v408 then
                                                    n10 += 1
                                                    v430 = #t56 + 1
                                                    v431 = {
                                                        Type = "Fish",
                                                        Name = ok2
                                                    }
                                                    v431.Data = table.clone(t56[#t56].Data)
                                                    t56[v430] = v431
                                                    t57[#t57 + 1] = table.clone(t57[#t57])
                                                    Data2 = {
                                                        Name = ok2,
                                                        Rarity = v422
                                                    }
                                                    table.insert(t55, Data2)
                                                end
                                            end
                                        end
                                    else
                                        result2 = p149.specials

                                        if result2 then
                                            result2 = p149.specials[v424 - p149.schoolCount]

                                            if result2 then
                                                result2 = v424 - p149.schoolCount
                                                v422 = p149.specials[result2]
                                                p149.specials[result2] = false
                                                result2 = p149.treasureFind == v422

                                                if result2 then
                                                    p149.treasureFind = nil
                                                end

                                                v420 = p49.Server.Controllers.Fishing.FishingObject

                                                if v420 then
                                                    v421 = task.spawn
                                                    t63 = {}
                                                    t63[1] = v420
                                                    t64 = {}
                                                    t64[1] = p145
                                                    t65 = {}
                                                    t65[1] = v422
                                                    t66 = {}
                                                    t66[1] = p149
                                                    t67 = {}
                                                    t67[1] = result2
                                                    v421(((function(p160, p161, p162, p163, p164)
                                                        return function() -- line: 2797
                                                            -- upvalues: p160 (copy), p161 (copy), p162 (copy), p163 (copy), p164 (copy)
                                                            p160[1]:Claim(p161[1], p162[1], p163[1].rush, p164[1])
                                                        end
                                                    end)(t63, t64, t65, t66, t67)))
                                                end
                                            end
                                        end
                                    end
                                else
                                    if not p149.refused or not p149.refused[v424] then
                                        n8 += 1
                                    end

                                    ok2 = rareTrail(p149, v424)

                                    if ok2 and not ok2.Settled then
                                        v422 = ok2.Steps

                                        if not (#v422 >= 12) then
                                            v422 = ok2.Steps
                                            table.insert(v422, "claim_not_hooked")
                                        end
                                    end
                                end
                            else
                                ok2 = string.format("%s of %s", tostring(n9), (tostring(v407)))
                                result2 = rareTrail(p149, v424)

                                if result2 and not result2.Settled and not (#result2.Steps >= 12) then
                                    v422 = result2.Steps
                                    table.insert(v422, "claim_hook_cap")

                                    if ok2 and not result2.Detail then
                                        result2.Detail = string.sub(ok2, 1, 200)
                                    end
                                end
                            end
                        end
                    end

                    if n8 > 0 then
                        ThrowSuspect.Report(p145, 4)
                    end

                    local result3, Rarities

                    if #t57 > 0 then
                        local v446 = table.create(#t57)

                        for _, v447 in ipairs(t56) do
                            v446[#v446 + 1] = {
                                Kept = true,
                                Name = v447.Name,
                                Data = v447.Data
                            }
                        end

                        for _, v448 in ipairs(t57) do
                            if v448.AutoDeleted or v448.AutoSold then
                                ok2 = #v446 + 1
                                result2 = {
                                    Kept = false
                                }
                                result2.Name = v448.Name
                                v422 = {}
                                v422.Mutation = v448.Mutation
                                v422.Size = v448.Size
                                result2.Data = v422
                                v446[ok2] = result2
                            end
                        end

                        p49.Server.Controllers.Economy.Reward:Catch(p145, v446)
                        p149.granted = true

                        if v414 > 0 and Profile then
                            if n11 > 0 then
                                v446 = Profile.Data
                                v446.Cash += n11
                                Profile:Replicate({
                                    Cash = Profile.Data.Cash
                                })
                                v416 = p49.Server.Controllers.Analytics
                                v416:Source(p145, Profile, n11, v416.Transaction.Gameplay, "Auto Sell")
                            end

                            p49.Server.Controllers.Progression.Stats:Record(Profile, {
                                CoinsEarned = n11,
                                CoinsEarnedFromSales = n11,
                                FishSales = v414
                            }, {
                                PeakCash = Profile.Data.Cash,
                                BiggestSale = n12
                            })
                            p49.Server.Controllers.Economy.Candy:Credit(p145, Profile, n13, "Auto Sell")
                            v415 = p49.Server.Controllers.Progression.Quest

                            if v415 then
                                v415:OnFishSold(p145, Profile, v414, n11)
                            end
                        end

                        v411 = p49.Server.Controllers.Fishing.FishRecord

                        if v411 then
                            for _, v449 in ipairs(t57) do
                                v411:Submit(p145, v449.Name, v449.Size)
                            end
                        end

                        v446 = table.create(#t57)

                        for v450, v451 in ipairs(t57) do
                            ok2 = {
                                Name = v451.Name,
                                Rarity = v451.Rarity,
                                Weight = v451.Weight,
                                Mutation = v451.Mutation,
                                AutoDeleted = v451.AutoDeleted,
                                AutoSold = v451.AutoSold,
                                SoldFor = v451.SoldFor,
                                Currency = v451.Currency,
                                Midas = v451.Midas
                            }

                            if p149.patience then
                                ok2.Spike = true
                            else
                                ok2.Spike = nil
                            end

                            v446[v450] = ok2
                        end

                        p49.Events.Server("FishesReceivedNotification"):Fire(true, p145, v446, {
                            Amount = v414,
                            Value = n11
                        })

                        if #t55 > 0 then
                            v411 = t55[1]

                            local Notification = p49.Utils.Messaging.Notification

                            result3 = {
                                Style = "Reward",
                                Duration = 4,
                                Sound = "Magic_Logo",
                                Player = p145
                            }

                            if #t55 == 1 then
                                result3.Text = string.format("<font color='#FF66CC'>DOUBLE CATCH!</font> +1 <font color='%s'>%s</font>", p49.Content.Colors:RarityToHTML(v411.Rarity), v411.Name)
                            else
                                result3.Text = string.format("<font color='#FF66CC'>DOUBLE CATCH x%d!</font>", #t55)
                            end

                            Notification(result3)
                        end

                        local v452 = {}
                        local t68 = {}
                        local t69 = {}

                        v407 = 0
                        ok2 = nil
                        v419 = nil
                        n10 = 0

                        local Stats

                        for _, v453 in ipairs(t57) do
                            v407 += v453.Weight or 0

                            if (not v453.AutoDeleted or p49.Config.AutoDeleteConfig.GrantXP) and (not v453.AutoSold or p49.Config.AutoDeleteConfig.SellGrantsXP) then
                                AutoDelete = if v453.Mutation then p49.Config.MutationConfig.Get(v453.Mutation) else nil
                                n8 = if Profile then p49.Modules.Items.Enchant.Add(Profile.Data, "XP", p149.rodName) else 0
                                v421 = (AutoDelete and AutoDelete.XPMultiplier or 1) * (1 + n8)
                                v423 = if Profile then p49.Config.SkinBoostConfig.WornMultiplier(Profile.Data, "XP") else 1
                                v420 = v421 * v423
                                v421 = if Profile then p49.Config.PetBoostConfig.EquippedMultiplier(Profile.Data, "XP") else 1
                                v422 = v420 * v421
                                v423 = if Profile then p49.Config.PotionConfig.Bonus(Profile.Data, "XP") else 0
                                Stats = v422 * (1 + v423) * (p149.streakXP or 1)
                                n10 += p49.Config.LevelConfig.XPForRarity(v453.Rarity) * Stats
                            end

                            if v453.Mutation then
                                v452[v453.Mutation] = (v452[v453.Mutation] or 0) + 1
                            end

                            t68[v453.Rarity] = (t68[v453.Rarity] or 0) + 1

                            if v453.Rarity == "Secret" or v453.Rarity == "Exotic" or v453.Rarity == "Divine" then
                                v422 = v453.Name
                                table.insert(t69, v422)
                            end

                            if not v419 or v453.Weight > v419.Kg then
                                v419 = {}
                                v419.Name = v453.Name
                                v419.Kg = v453.Weight
                            end

                            v408 = p49.Config.RarityConfig.GetOrder(v453.Rarity) or 1

                            if not ok2 or ok2.Rank < v408 then
                                ok2 = {}
                                ok2.Name = v453.Name
                                ok2.Rarity = v453.Rarity
                                ok2.Rank = v408
                            end
                        end

                        result3 = Profile.Data.Stats

                        if result3 then
                            Rarities = Profile.Data.Stats.Rarities
                        end

                        if not result3 or not Rarities then
                            Rarities = {}
                        end

                        result3 = (Rarities.Mythic or 0) == 0 and (t68.Mythic or 0) > 0

                        local v454 = (Rarities.Secret or 0) == 0 and (t68.Secret or 0) > 0
                        local v455 = (Rarities.Exotic or 0) == 0 and (t68.Exotic or 0) > 0
                        local v456 = (Rarities.Divine or 0) == 0 and (t68.Divine or 0) > 0

                        Rarities = p49.Config.DayNightConfig.At(Exact(), p49.Config.WorldsConfig.ForPlayerData(Profile.Data)) == "Night"
                        Stats = p49.Server.Controllers.Progression.Stats
                        v420 = {
                            FishCaught = #t57,
                            Mutations = v452,
                            Rarities = t68
                        }
                        v423 = v407 + 0.5
                        v420.KgCaught = math.floor(v423)

                        if Rarities then
                            v420.NightCatches = #t57
                        else
                            v420.NightCatches = 0
                        end

                        if p49.Server.Controllers.Social.Party:MemberCount(p145) >= 2 then
                            v420.PartyCatches = #t57
                        else
                            v420.PartyCatches = 0
                        end

                        Stats:Record(Profile, v420, {
                            BestHaul = #t57
                        })
                        p49.Server.Controllers.GiantBucket:AddCollected(#t57)
                        p49.Server.Controllers.Raid:AddCatch(p145, Profile, t68)
                        result2 = p49.Server.Controllers

                        local WorldGate = rawget(result2, "WorldGate")

                        if WorldGate then
                            result2 = function() -- line: 2933
                                -- upvalues: p145 (copy), Profile (copy), t57 (copy), WorldGate (copy)
                                WorldGate:OnCatch(p145, Profile, #t57)
                            end

                            Stats, result2 = pcall(result2)

                            if not Stats then
                                warn(string.format("world_gate_catch_failed: %s: %s", p145.Name, (tostring(result2))))
                            end
                        end

                        p49.Server.Controllers.Progression.Stats:RecordBest(Profile, "HeaviestFish", "Kg", v419)
                        p49.Server.Controllers.Progression.Stats:RecordBest(Profile, "RarestFish", "Rank", ok2)

                        if ok2 then
                            p49.Server.Controllers.Fishing.RareCatch:Submit(p145, ok2.Name, ok2.Rarity, p148)
                        end

                        for _, v457 in ipairs(t69) do
                            p49.Server.Controllers.Analytics:TopTierCatch(p145, Profile, v457, p149.rodName, p149.roll and p149.roll.depth)
                        end

                        result2 = Profile.Data.LuckFloor

                        if type(result2) == "table" then
                            v452 = p49.Config.LuckFloorConfig
                            ok2 = v452.State(Profile.Data)

                            for _, v458 in ipairs(v452.Settle(ok2, t68)) do
                                p49.Server.Controllers.Analytics:LuckFloorKept(p145, v458.Id, ok2.Casts, v458.Deep)

                                if v458.Hint then
                                    p49.Utils.Messaging.Notification({
                                        Duration = 6,
                                        Player = p145,
                                        Text = string.format(v452.DeepHint, p49.Content.Colors:RarityToHTML(v458.Rarity), v458.Rarity)
                                    })
                                end
                            end
                        end

                        p49.Server.Controllers.Progression.Badge:Check(p145, Profile)

                        if result3 then
                            p49.Utils.Messaging.Notification({
                                Style = "Reward",
                                Duration = 6,
                                Sound = "Magic_Logo",
                                Confetti = true,
                                Player = p145,
                                Text = string.format("You caught your FIRST <font color='%s'>MYTHIC</font> fish!", p49.Content.Colors:RarityToHTML("Mythic"))
                            })
                        end

                        if v454 then
                            p49.Utils.Messaging.Notification({
                                Text = "You caught your FIRST <rainbow>SECRET</rainbow> fish!",
                                Style = "Reward",
                                Duration = 8,
                                Sound = "Magic_Explosion",
                                Confetti = true,
                                Player = p145
                            })
                        end

                        if v455 then
                            p49.Utils.Messaging.Notification({
                                Text = "You caught your FIRST <rainbow>EXOTIC</rainbow> fish!",
                                Style = "Reward",
                                Duration = 10,
                                Sound = "Magic_Explosion",
                                Confetti = true,
                                Player = p145
                            })
                        end

                        if v456 then
                            p49.Utils.Messaging.Notification({
                                Text = "You caught your FIRST <rainbow>DIVINE</rainbow> fish!",
                                Style = "Reward",
                                Duration = 10,
                                Sound = "Magic_Explosion",
                                Confetti = true,
                                Player = p145
                            })
                        end

                        result2 = n10 * p49.Server.Controllers.Social.Party:XPMultiplier(p145)
                        ok2 = math.floor(result2)

                        if ok2 > 0 then
                            p49.Server.Controllers.Economy.Reward:GrantXP(p145, ok2)
                            p49.Events.Server("XPEarned"):Fire(true, p145, ok2)
                        end

                        v456 = p49.Server.Controllers.Progression.Quest

                        if v456 then
                            v456:OnFishCaught(p145, Profile, t57)
                        end

                        result2 = p49.Server.Controllers.PetLevel.OnCatch
                        v422 = p49.Server.Controllers.PetLevel
                        ok2, result2 = pcall(result2, v422, p145, Profile, t57)

                        if not ok2 then
                            warn(string.format("pet_level_catch_failed: %s", (tostring(result2))))
                        end
                    end

                    Rarities, result3 = pcall(writeRare, p145, p149, nil)

                    if not Rarities then
                        warn(string.format("[ThrowRod] rare reject log failed for %s: %s", p145.Name, (tostring(result3))))
                    end
                end
            else
                ThrowSuspect.Report(p145, 2)
            end
        end
    end

    v81 = function(p165, p166) -- line: 3039
        -- upvalues: rareError (copy), claimCatch (copy)
        if not p166 or p166.claimDone or not p166.landedAt then
            return
        end

        local t70 = {}

        for v459 in pairs(p166.hooked) do
            table.insert(t70, v459)
        end

        if #t70 == 0 then
            return
        end

        table.sort(t70)
        p166.settled = true

        local traceback = debug.traceback
        local throwId = p166.throwId
        local v460, v461 = xpcall(claimCatch, traceback, p165, throwId, t70, true, p166)

        if not v460 then
            warn(string.format("[ThrowRod] unclaimed cast settle failed for %s: %s", p165.Name, (tostring(v461))))
            pcall(rareError, p165, p166, "settle", v461)
        end
    end

    p49.Events.Server("FishCaught"):Connect(function(p167, p168, p169, p170) -- line: 3059
        -- upvalues: t14 (copy), rareError (copy), claimCatch (copy)
        local traceback = debug.traceback
        local v462, v463 = xpcall(claimCatch, traceback, p167, p168, p169, p170)

        if v462 then
            return
        end

        local v464 = t14[p167]

        pcall(rareError, p167, v464, "claim", v463)
        error(if type(v463) == "string" then string.split(v463, "\n")[1] else v463, 0)
    end)
end

return t5
