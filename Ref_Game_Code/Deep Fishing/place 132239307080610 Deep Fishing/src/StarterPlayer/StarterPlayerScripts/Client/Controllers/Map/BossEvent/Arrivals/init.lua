-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local CrownFX = require(script.Parent:WaitForChild("CrownFX"))
local Procedural = require(ReplicatedStorage.Shared.Modules.VFX.Procedural)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local t2 = {
    King = require(script:WaitForChild("King")),
    Queen = require(script:WaitForChild("Queen")),
    Tyrant = require(script:WaitForChild("Tyrant")),
    Elder = require(script:WaitForChild("Elder"))
}
local t3 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local _ = {
    Period = 0.7,
    Tug = 3
}
local t1 = {}

t1.Smooth = Smoothstep

function t1.Track(p1, p2) -- line: 45
    -- upvalues: Smoothstep (copy)
    if p2 <= p1[1][1] then
        return p1[1][2]
    end

    for i = 2, #p1 do
        local v1 = p1[i]

        if p2 <= v1[1] then
            local v2 = p1[i - 1]
            local v5 = Smoothstep((p2 - v2[1]) / math.max(v1[1] - v2[1], 1E-04))

            return v2[2] + (v1[2] - v2[2]) * v5
        end
    end

    return p1[#p1][2]
end

local function yawTo(p3, p4) -- line: 60
    return (math.atan2(p3:Cross(p4).Y, (p3:Dot(p4))))
end

local function tier() -- line: 64
    -- upvalues: Players (copy), t3 (copy)
    local LocalPlayer = Players.LocalPlayer

    return LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1
end

t1.Emitter = Procedural.Emitter
t1.Numbers = Procedural.Numbers

function t1.Host(p5, p6, p7) -- line: 75
    local Part = Instance.new("Part")

    Part.Name = p6
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = p7
    Part.CFrame = CFrame.new(p5.Hang)
    Part.Parent = p5.Folder

    return Part
end

function t1.Emit(p8, p9) -- line: 91
    -- upvalues: Players (copy), t3 (copy)
    if not (p9 > 0) then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    p8:Emit((math.max(1, (math.floor(p9 * (LocalPlayer and t3[LocalPlayer:GetAttribute("EventPerformanceTier")] or 1) + 0.5)))))
end

function t1.World(p10, p11) -- line: 98
    return p10.Hang + p10.Right * p11.X + Vector3.new(0, 1, 0) * p11.Y + p10.Toward * p11.Z
end

function t1.Dir(p12, p13) -- line: 103
    return p12.Right * p13.X + Vector3.new(0, 1, 0) * p13.Y + p12.Toward * p13.Z
end

function t1.Cue(p14, p15, p16) -- line: 107
    if p14.Cues[p15] or p14.Clock < p16 then
        return false
    end

    p14.Cues[p15] = true

    return true
end

function t1.Look(p17, p18, p19, p20) -- line: 116
    local Cinematic = p17.Cinematic and p17.Cinematic.Sub and p17.Cinematic.Sub.ThrowCamera

    if Cinematic then
        Cinematic:EncounterLook(p18, p19, p20)
        p17.Looked = true
    end
end

function t1.Dolly(p21, p22) -- line: 124
    local Cinematic = p21.Cinematic and p21.Cinematic.Sub and p21.Cinematic.Sub.ThrowCamera

    if Cinematic then
        Cinematic:Dolly(p22)
    end
end

function t1.Tug(p23, p24) -- line: 132
    -- upvalues: t1 (copy)
    if p23.Cinematic then
        p23.Cinematic:BaitTug(t1.Dir(p23, p24))
    end
end

function t1.Play(p25, p26, p27, p28) -- line: 138
    p25.Boss:PlayClone(p25.View, p26, p27 or 1, p28 or 1)
end

function t1.Start(p29, p30) -- line: 142
    -- upvalues: BossEventConfig (copy), t1 (copy), t2 (copy)
    local v9 = BossEventConfig.Events[p30.Name]
    local v10 = v9 and t2[v9.Choreography]
    local Stalk = p30.Stalk
    local v11 = Stalk and Stalk.Encounter
    local Cast = p30.Cast

    if v10 and v11 and Cast then
        local v12 = p29:Cinematic()
        local Unit = ((Cast.Far or Vector3.new(0, 0, 1)) * Vector3.new(1, 0, 1)).Unit
        local v13 = p29:FishSchool()
        local t4 = {
            Clock = 0,
            NextTremble = 0,
            Grade = 0.55,
            Kit = t1,
            Kind = v10,
            Boss = p29,
            View = p30,
            Cinematic = v12,
            School = v13,
            Cues = {},
            Far = Unit,
            Toward = -Unit,
            Right = Unit:Cross((Vector3.new(0, 1, 0))).Unit,
            Yaw = math.atan2(-Cast.Far.X, -Cast.Far.Z),
            Hang = v12 and v12.HangPoint or Cast.Landing
        }
        local v16 = v13 and v13:BossFish()
        local v17 = p30.Model:GetExtentsSize() / (p30.Scale or 1)

        t4.FishScale = if v16 and v16.model and v17.X > 0 then v16.model:GetExtentsSize().X / v17.X else 0.1
        t4.Length = v17.Z
        v16 = v16 and v16.model and v16.model.PrimaryPart

        local BaitAttachment = v16 and v16:FindFirstChild("BaitAttachment")

        t4.Mouth1 = (if not (BaitAttachment and BaitAttachment:IsA("Attachment")) then Vector3.new(0, 0, -v17.Z * t4.FishScale / 2) else BaitAttachment.Position) / t4.FishScale
        t4.DownSign = (CFrame.fromEulerAnglesYXZ(0.1, 0, 0) * p30.Rig.Root.Rotation):VectorToWorldSpace((Vector3.new(0, 0, -1))).Y < 0 and 1 or -1
        t4.Headroom = math.max(9.55 - t4.Hang.Y, 0)

        local Folder = Instance.new("Folder")

        Folder.Name = "BossArrivalFX"
        Folder.Parent = workspace
        t4.Folder = Folder
        v11.Arrival = t4
        v11.Phase = "Arrival"
        v10.Start(t4)
    end
end

local function finalPose(p31) -- line: 196
    return {
        Mouth = Vector3.new(0, 0, 0),
        Fade = 1,
        Glow = 1,
        Wave = 0,
        Scale = p31.FishScale
    }
end

local function apply(p32, p33, p34, p35) -- line: 200
    -- upvalues: t1 (copy)
    local Rig, Stalk = p33.Rig, p33.Stalk
    local v21 = p35.Scale or p34.FishScale

    if math.abs(v21 - (p33.Scale or 1)) > 1E-04 then
        p32:SetScale(p33, v21)
    end

    local v23 = p35.Nose or Vector3.new(0, 0, 1)
    local Yaw, Toward = p34.Yaw, p34.Toward
    local v24 = p34.Right * v23.X + p34.Toward * v23.Z

    p33.Yaw = Yaw + math.atan2(Toward:Cross(v24).Y, (Toward:Dot(v24)))
    p33.Pitch = p34.DownSign * math.rad(p35.Pitch or 0)
    p33.Roll = math.rad(p35.Roll or 0)

    local v28 = CFrame.fromEulerAnglesYXZ(p33.Pitch, p33.Yaw, p33.Roll) * Rig.Root.Rotation

    p33.Travel = t1.World(p34, p35.Mouth or Vector3.new(0, 0, 0)) - v28:VectorToWorldSpace(p34.Mouth1 * v21) - Rig.Root.Position
    Stalk.Pos = p33.Travel * Vector3.new(1, 0, 1) + Rig.Center
    Stalk.Depth = 0
    Stalk.TargetDepth = 0
    p32:PlaceFX(p33)
    p32:ApplyFade(p33, p35.Fade or 1)
    p33.WaveScale = p35.Wave or 1

    local Swim = p33.Swim

    if not (Swim and p35.Jaw) then
        return
    end

    Swim.Bite = nil
    Swim.JawAngle = math.rad(if Swim.Spec.Jaw then Swim.Spec.Jaw.ShutDeg else 19) * (1 - p35.Jaw)
end

function t1.Step(p36, p37, p38) -- line: 230
    -- upvalues: CrownFX (copy), apply (copy)
    local Arrival = p37.Stalk.Encounter.Arrival
    local v30 = p36:Cinematic()

    Arrival.Cinematic = v30
    Arrival.Clock += p38

    local Clock = Arrival.Clock

    if v30 then
        Arrival.Hang = v30.HangPoint or Arrival.Hang

        if v30.AimOffset then
            v30.AimOffset = v30.AimOffset * math.exp(p38 * -1.5)
        end

        if Arrival.NextTremble <= Clock then
            Arrival.NextTremble = Clock + 0.7
            v30:BaitTug((Vector3.new(0, -3, 0)))
        end
    end

    local v32 = Arrival.Kind.Reveal <= Clock
    local v33 = if v32 then {
        Mouth = Vector3.new(0, 0, 0),
        Fade = 1,
        Glow = 1,
        Wave = 0,
        Scale = Arrival.FishScale
    } else Arrival.Kind.Step(Arrival, Clock, p38)

    apply(p36, p37, Arrival, v33)

    if p37.Crown then
        CrownFX.Grade(p37, Arrival.Grade, p38)
    end

    if not Arrival.Shown then
        Arrival.Shown = true
        p37.Model.Parent = workspace
    end

    if v32 then
        p36:HandOff(p37)
    end

    return v33.Glow or 1, nil
end

function t1.AfterPose(_, p40) -- line: 263
    local Stalk = p40.Stalk and p40.Stalk.Encounter and p40.Stalk.Encounter.Arrival

    if Stalk and not Stalk.Released and Stalk.Kind.AfterPose then
        Stalk.Kind.AfterPose(Stalk)
    end
end

function t1.Release(_, p42) -- line: 272
    -- upvalues: Debris (copy), t1 (copy)
    local v34 = p42 and p42.Arrival

    if not v34 or v34.Released then
        return
    else
        v34.Released = true

        if v34.Kind.Release then
            v34.Kind.Release(v34)
        end
    end

    if v34.Looked then
        t1.Look(v34, 0, 0, 0.5)
    end

    if v34.School then
        v34.School:Lure(nil)
    end

    for _, descendant in ipairs(v34.Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = 0
        end
    end

    Debris:AddItem(v34.Folder, 4)
end

return t1
