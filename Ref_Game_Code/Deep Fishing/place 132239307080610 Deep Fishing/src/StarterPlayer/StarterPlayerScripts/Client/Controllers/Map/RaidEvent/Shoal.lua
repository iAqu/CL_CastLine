-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local RaidConfig = require(ReplicatedStorage.Shared.Config.RaidConfig)
local t1 = {
    FISH = {
        Body = Vector3.new(8, 13, 30),
        Tail = Vector3.new(1.5, 14, 11),
        Color = Color3.fromRGB(255, 176, 46),
        TailColor = Color3.fromRGB(255, 226, 110)
    },
    SWIM = {
        Radius = 28,
        Spread = 36,
        Leap = 36,
        LeapVary = 20,
        Period = 2,
        PeriodVary = 0.9,
        Air = 0.55,
        Travel = 46,
        Sunk = -20,
        Drift = 0.12
    },
    TIMING = {
        ShowAfter = 7,
        Panic = 2.6,
        Pull = 0.9,
        FadeIn = 3
    },
    RATE = {
        Boil = 10,
        Ripple = 1.6
    }
}
local v1 = CFrame.new(0, -5000, 0)

local function noise(p1, p2) -- line: 20
    return math.sin(p1 * 127.1 + p2 * 311.7) * 43758.5453 % 1
end

local function piece(p3, p4, p5, p6) -- line: 24
    -- upvalues: v1 (copy)
    local Part = Instance.new("Part")

    Part.Name = p3
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = p5
    Part.Size = p4
    Part.CFrame = v1
    Part.Parent = p6

    return Part
end

function t1.Build(p7) -- line: 40
    -- upvalues: Procedural (copy), RaidConfig (copy), t1 (copy), v1 (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = "Tidelings"
    Folder.Parent = p7.Folder

    local FISH = t1.FISH
    local t2 = {
        Clock = 0,
        Shown = 0,
        Folder = Folder,
        Fish = {},
        Parts = {},
        Frames = {}
    }

    for i = 1, RaidConfig.Hunt.ShoalMax do
        local Model = Instance.new("Model")

        Model.Name = "Tideling"

        local Body, Color = FISH.Body, FISH.Color
        local Part = Instance.new("Part")

        Part.Name = "Body"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.Color = Color
        Part.Size = Body
        Part.CFrame = v1
        Part.Parent = Model

        local SpecialMesh = Instance.new("SpecialMesh")

        SpecialMesh.MeshType = Enum.MeshType.Sphere
        SpecialMesh.Parent = Part

        local Tail, TailColor = FISH.Tail, FISH.TailColor
        local Part2 = Instance.new("Part")

        Part2.Name = "Tail"
        Part2.Anchored = true
        Part2.CanCollide = false
        Part2.CanQuery = false
        Part2.CanTouch = false
        Part2.CastShadow = false
        Part2.Material = Enum.Material.SmoothPlastic
        Part2.Color = TailColor
        Part2.Size = Tail
        Part2.CFrame = v1
        Part2.Parent = Model
        Model.Parent = Folder
        table.insert(t2.Parts, Part)
        table.insert(t2.Parts, Part2)
        t2.Fish[i] = {
            Angle = math.sin(i * 127.1 + 311.7) * 43758.5453 % 1 * 6.283185307179586,
            Radius = t1.SWIM.Radius + t1.SWIM.Spread * (math.sin(i * 127.1 + 623.4) * 43758.5453 % 1),
            Leap = t1.SWIM.Leap + t1.SWIM.LeapVary * (math.sin(i * 127.1 + 935.0999999999999) * 43758.5453 % 1),
            Period = t1.SWIM.Period + t1.SWIM.PeriodVary * (math.sin(i * 127.1 + 1246.8) * 43758.5453 % 1),
            Offset = math.sin(i * 127.1 + 1558.5) * 43758.5453 % 1,
            Side = math.sin(i * 127.1 + 1870.1999999999998) * 43758.5453 % 1 > 0.5 and 1 or -1
        }
    end

    local Part = Instance.new("Part")

    Part.Name = "Boil"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(70, 1, 70)
    Part.CFrame = v1
    Part.Parent = Folder
    t2.Centre = Part
    t2.Boil = Procedural.Emitter(Part, {
        Texture = "rbxassetid://16865903588",
        LightEmission = 0.4,
        Acceleration = Vector3.new(0, -100, 0),
        Color = ColorSequence.new(Color3.fromRGB(235, 250, 255)),
        Size = Procedural.Numbers(0, 2.6, 1, 0.8),
        Transparency = Procedural.Numbers(0, 0.1, 0.8, 0.3, 1, 1),
        Lifetime = NumberRange.new(0.7, 1.2),
        Speed = NumberRange.new(22, 44),
        SpreadAngle = Vector2.new(30, 30),
        EmissionDirection = Enum.NormalId.Top
    })
    t2.Ripple = Procedural.Emitter(Part, {
        Texture = "rbxassetid://81118633430849",
        LightEmission = 0.4,
        Color = ColorSequence.new(Color3.fromRGB(255, 240, 190)),
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Size = Procedural.Numbers(0, 20, 1, 110),
        Transparency = Procedural.Numbers(0, 0.3, 1, 1),
        Lifetime = NumberRange.new(1.8, 1.8),
        Speed = NumberRange.new(0.01, 0.01),
        EmissionDirection = Enum.NormalId.Top
    })

    return t2
end

function t1.Target(p8, p9, p10, p11) -- line: 104
    -- upvalues: RaidConfig (copy), t1 (copy)
    local v3 = p11 - p8.StartedAt
    local v4, v5 = p9.Period(v3)
    local First, Every = RaidConfig.Hunt.First, RaidConfig.Hunt.Every
    local Bite = p9.LUNGE.Bite
    local v6

    if v4 then
        if v5 < Bite then
            v6 = Bite - v5
        else
            v4 += 1
            v6 = Bite + Every - v5
        end
    else
        v4 = 0
        v6 = First - v3
    end

    local v7 = Every - v6
    local v8 = p8.StartedAt + First + v4 * Every

    if p9.Blocked(p8, p10, v8) or v4 > 0 and v7 < t1.TIMING.ShowAfter then
        return nil
    end

    if v4 ~= 0 or not (v3 < p9.ENTER.End - 6) then
        return v4, v6, v7
    end

    return nil
end

function t1.Step(p12, p13, p14, p15, p16, p17, p18) -- line: 132
    -- upvalues: RaidConfig (copy), t1 (copy), v1 (copy)
    local Shoal = p12.Shoal
    local SWIM, TIMING = t1.SWIM, t1.TIMING

    Shoal.Clock += p14

    local Clock = Shoal.Clock
    local v9, v10, v11 = t1.Target(p12, p13, p16, p15)
    local Frames = Shoal.Frames

    if v9 then
        local v12 = p13.HuntPoint(p12, v9)
        local v19 = math.max(1, (math.floor(math.clamp(p16.Shoal or RaidConfig.Hunt.ShoalMin, RaidConfig.Hunt.ShoalMin, RaidConfig.Hunt.ShoalMax) * (if v9 > 0 then math.clamp((v11 - TIMING.ShowAfter) / TIMING.FadeIn, 0, 1) else 1) + 0.5)))
        local v20 = if v10 < TIMING.Panic then 1 else 0
        local v21 = if p18 ~= "Cruise" or not (v10 < TIMING.Pull) then 0 else 1 - v10 / TIMING.Pull
        local v22 = if v21 > 0 then p12.Rig:Mouth(p12.Frame.Root) else v12
        local FISH = t1.FISH

        Shoal.Centre.CFrame = CFrame.new(v12.X, v12.Y + 0.5, v12.Z)
        Shoal.Boil.Rate = t1.RATE.Boil * (v20 * 2 + 1) * p17
        Shoal.Ripple.Rate = t1.RATE.Ripple * (v20 + 1) * p17
        Shoal.Shown = v19

        for v23, v24 in ipairs(Shoal.Fish) do
            local v25 = v23 * 2 - 1

            if v19 < v23 then
                Frames[v25] = v1
                Frames[v25 + 1] = v1
            else
                local v26 = Clock / (v24.Period / (v20 + 1)) + v24.Offset
                local v27 = math.floor(v26)
                local v28 = (v26 - v27) / SWIM.Air
                local v29 = v24.Angle + v27 * 2.4 + Clock * SWIM.Drift * v24.Side
                local v30 = v24.Radius * (v20 * 0.25 + 1)
                local v33 = Vector3.new(math.cos(v29), 0, (math.sin(v29)))
                local v35 = Vector3.new(-v33.Z, 0, v33.X) * v24.Side
                local v36

                if v28 >= 1 then
                    v36 = v1
                else
                    local v37 = (v28 - 0.5) * SWIM.Travel
                    local v40 = SWIM.Sunk + (v24.Leap - SWIM.Sunk) * math.sin(3.141592653589793 * v28)
                    local v43 = (v24.Leap - SWIM.Sunk) * 3.141592653589793 * math.cos(3.141592653589793 * v28)
                    local v44 = v12 + v33 * v30 + v35 * v37 + Vector3.new(0, v40, 0)
                    local Unit = (v35 * SWIM.Travel + Vector3.new(0, v43, 0)).Unit

                    if v21 > 0 then
                        v44 = v44:Lerp(v22, v21 * v21)

                        if (v22 - v44).Magnitude > 1 then
                            Unit = (v22 - v44).Unit or Unit
                        end
                    end

                    v36 = CFrame.lookAt(v44, v44 + Unit)
                end

                Frames[v25] = v36

                local v45 = v25 + 1

                if v36 == v1 then
                    Frames[v45] = v1
                else
                    Frames[v45] = v36 * CFrame.new(0, 0, FISH.Body.Z * 0.5 + FISH.Tail.Z * 0.35)
                end
            end
        end

        workspace:BulkMoveTo(Shoal.Parts, Frames, Enum.BulkMoveMode.FireCFrameChanged)
    else
        if Shoal.Shown > 0 then
            Shoal.Shown = 0

            for i = 1, #Shoal.Parts do
                Frames[i] = v1
            end

            workspace:BulkMoveTo(Shoal.Parts, Frames, Enum.BulkMoveMode.FireCFrameChanged)
        end

        Shoal.Boil.Rate = 0
        Shoal.Ripple.Rate = 0
    end
end

return t1
