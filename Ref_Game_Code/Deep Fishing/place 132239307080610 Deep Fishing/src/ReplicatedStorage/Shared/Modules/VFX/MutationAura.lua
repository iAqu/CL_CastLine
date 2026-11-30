-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MutationAuraConfig = require(ReplicatedStorage.Shared.Config.MutationAuraConfig)
local v1 = RunService:IsClient()
local v2 = CFrame.Angles(0, 1.5707963267948966, 0)
local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __mode = "k"
})
local v4
local n1 = 0
local n2 = 1e999
local v5 = Random.new()

local function roll(p1) -- line: 23
    -- upvalues: v5 (copy)
    if type(p1) == "table" then
        return v5:NextNumber(p1[1], p1[2])
    end

    return p1
end

local function support(p2, p3) -- line: 31
    return math.abs(p3.X) * p2.X + math.abs(p3.Y) * p2.Y + math.abs(p3.Z) * p2.Z
end

local function shell(p4, p5) -- line: 36
    return p5 / math.sqrt((p5.X / p4.X) ^ 2 + (p5.Y / p4.Y) ^ 2 + (p5.Z / p4.Z) ^ 2)
end

local function frame(p6, p7, p8) -- line: 41
    -- upvalues: v2 (copy)
    return CFrame.lookAt(p6, p6 + p7, p8) * v2
end

local function ellipseFrame(p9, p10, p11, p12, p13, p14, p15, p16) -- line: 46
    -- upvalues: v2 (copy)
    local v9 = math.cos(p13)
    local v10 = math.sin(p13)
    local v11 = p9 * (v9 * p11) + p10 * (v10 * p12) + p16
    local v12 = (p9 * (-v10 * p11) + p10 * (v9 * p12)) * p14

    return CFrame.lookAt(v11, v11 + v12, p15) * v2
end

local function across(p17, p18, p19) -- line: 54
    local v13 = p18 - p17 * p18:Dot(p17)

    if v13.Magnitude < 0.05 then
        v13 = p19 - p17 * p19:Dot(p17)
    end

    return v13.Unit
end

local function scaleEmitter(p20, p21) -- line: 62
    local t5 = {}

    for v14, v15 in ipairs(p20.Size.Keypoints) do
        t5[v14] = NumberSequenceKeypoint.new(v15.Time, v15.Value * p21, v15.Envelope * p21)
    end

    p20.Size = NumberSequence.new(t5)
    p20.Speed = NumberRange.new(p20.Speed.Min * p21, p20.Speed.Max * p21)
    p20.Acceleration *= p21
end

local function measure(p22, p23) -- line: 72
    -- upvalues: MutationAuraConfig (copy)
    local Size = p22.Size
    local v16 = Size / 2
    local Fit = MutationAuraConfig.Fit
    local v17 = (Size.X * Size.Y * Size.Z) ^ 0.3333333333333333
    local t6 = {
        {
            Axis = Vector3.new(1, 0, 0),
            Half = v16.X
        },
        {
            Axis = Vector3.new(0, 1, 0),
            Half = v16.Y
        },
        {
            Axis = Vector3.new(0, 0, 1),
            Half = v16.Z
        }
    }

    table.sort(t6, function(p24, p25) -- line: 83
        return p24.Half > p25.Half
    end)

    return {
        Half = v16,
        Span = v17,
        Long = t6[1].Axis,
        Mid = t6[2].Axis,
        Short = t6[3].Axis,
        HalfLong = t6[1].Half,
        HalfMid = t6[2].Half,
        HalfShort = t6[3].Half,
        Pad = math.clamp(v17 * Fit.PadRatio, Fit.PadMin, Fit.PadMax),
        Piece = math.clamp(v17 * Fit.PieceRatio * p23, Fit.PieceMin, Fit.PieceMax),
        Core = math.clamp(v17 * Fit.CoreRatio * p23, Fit.CoreMin, Fit.CoreMax)
    }
end

local function attach(p26, p27) -- line: 102
    local Attachment = Instance.new("Attachment")

    Attachment.Name = string.format("VFX_%s_Rig%s", p26.Name, p27)
    Attachment.Parent = p26.Part

    return Attachment
end

local function emitter(p28, p29, p30, p31, p32) -- line: 109
    -- upvalues: scaleEmitter (copy)
    local v21 = p28.Templates and p28.Templates:FindFirstChild(p29)

    if not (v21 and v21:IsA("ParticleEmitter")) then
        return nil
    end

    local clone = v21:Clone()

    scaleEmitter(clone, p31)
    clone.Enabled = p32
    clone.Parent = p30
    table.insert(p28.Emitters, {
        Emitter = clone,
        Persistent = p32
    })

    return clone
end

local function beam(p33, p34, p35, p36) -- line: 122
    local v22 = p33.Templates and p33.Templates:FindFirstChild(p34)

    if not (v22 and v22:IsA("Beam")) then
        return nil
    end

    local clone = v22:Clone()

    clone.Name = string.format("VFX_%s_Rig%s", p33.Name, p34)
    clone.Attachment0 = p35
    clone.Attachment1 = p36
    clone.Enabled = false
    clone.Parent = p33.Part

    return clone
end

local function show(p37, p38) -- line: 136
    if p37 and p37.Enabled ~= p38 then
        p37.Enabled = p38
    end
end

local function reveal(p39, p40, p41) -- line: 142
    local v23 = p41 and p39.Lod == "Full"

    if p40 and p40.Enabled ~= v23 then
        p40.Enabled = v23
    end
end

local t9 = {}

t9.Orbit = {
    Build = function(p42, p43) -- Build | line: 149
        -- upvalues: v5 (copy), emitter (copy), beam (copy)
        local Body = p42.Body
        local t11 = {}

        for i = 1, p43.Count do
            local v24 = "Orb" .. i
            local Attachment = Instance.new("Attachment")

            Attachment.Name = string.format("VFX_%s_Rig%s", p42.Name, v24)
            Attachment.Parent = p42.Part

            local v25 = "Orb" .. i .. "Tail"
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = string.format("VFX_%s_Rig%s", p42.Name, v25)
            Attachment2.Parent = p42.Part

            local v26 = emitter(p42, "Orb", Attachment, Body.Piece, true)
            local v27 = beam(p42, "Trail", Attachment2, Attachment)
            local v28 = p43.Colors and p43.Colors[(i - 1) % #p43.Colors + 1]

            if v26 and v28 then
                v26.Color = ColorSequence.new(v28)
            end

            if v27 and v28 then
                v27.Color = ColorSequence.new(v28:Lerp(Color3.new(0, 0, 0), 0.25), v28:Lerp(Color3.new(1, 1, 1), 0.2))
            end

            local t12 = {
                Version = 0,
                Head = Attachment,
                Tail = Attachment2,
                Trail = v27
            }
            local Reach = p43.Reach

            t12.Reach = if type(Reach) == "table" then v5:NextNumber(Reach[1], Reach[2]) else Reach

            local Tilt = p43.Tilt

            if type(Tilt) == "table" then
                Tilt = v5:NextNumber(Tilt[1], Tilt[2])
            end

            t12.Tilt = math.rad(Tilt) * (i % 2 == 0 and -1 or 1)

            local Speed = p43.Speed

            if type(Speed) == "table" then
                Speed = v5:NextNumber(Speed[1], Speed[2])
            end

            t12.Speed = Speed * 6.283185307179586
            t12.Phase = (i - 1) / p43.Count * 6.283185307179586 + v5:NextNumber(-0.5, 0.5)
            t12.Precess = v5:NextNumber(0, 6.283185307179586)
            table.insert(t11, t12)
        end

        return {
            Orbs = t11
        }
    end,
    Step = function(p44, p45, p46, p47) -- Step | line: 178
        -- upvalues: v2 (copy)
        local Body = p44.Body

        for _, v29 in ipairs(p46.Orbs) do
            local v30 = Body.Pad * v29.Reach
            local v31 = Body.HalfLong + v30
            local v32 = math.max(Body.HalfMid, Body.HalfShort) + v30

            if v29.Version ~= p44.Version and v29.Trail then
                v29.Version = p44.Version

                local v34 = math.tan(p45.Arc / 4) * 1.3333333333333333 * (v31 + v32) / 2

                v29.Trail.CurveSize0 = v34
                v29.Trail.CurveSize1 = v34
                v29.Trail.Width0 = 0
                v29.Trail.Width1 = Body.Piece * p45.TrailWidth
            end

            local v36 = v29.Tilt + math.sin(p47 * p45.PrecessSpeed + v29.Precess) * p45.Precess
            local v37 = Body.Mid * math.cos(v36) + Body.Short * math.sin(v36)
            local v38 = Body.Long:Cross(v37)
            local v39 = v29.Phase + p47 * v29.Speed
            local Head = v29.Head
            local Long = Body.Long
            local v40 = math.cos(v39)
            local v41 = math.sin(v39)
            local v42 = Long * (v40 * v31) + v37 * (v41 * v32) + Vector3.new(0, 0, 0)
            local v43 = (Long * (-v41 * v31) + v37 * (v40 * v32)) * 1

            Head.CFrame = CFrame.lookAt(v42, v42 + v43, v38) * v2

            local Tail = v29.Tail
            local Long2 = Body.Long
            local v44 = v39 - p45.Arc
            local v45 = math.cos(v44)
            local v46 = math.sin(v44)
            local v47 = Long2 * (v45 * v31) + v37 * (v46 * v32) + Vector3.new(0, 0, 0)
            local v48 = (Long2 * (-v46 * v31) + v37 * (v45 * v32)) * 1

            Tail.CFrame = CFrame.lookAt(v47, v47 + v48, v38) * v2

            local Trail = v29.Trail
            local v49 = p44.Lod == "Full"

            if Trail and Trail.Enabled ~= v49 then
                Trail.Enabled = v49
            end
        end
    end
}
t9.Sweep = {
    Build = function(p48, p49, p50) -- Build | line: 205
        -- upvalues: v5 (copy), beam (copy)
        local _ = p48.Body
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p48.Name, "SheenTop")
        Attachment.Parent = p48.Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = string.format("VFX_%s_Rig%s", p48.Name, "SheenBottom")
        Attachment2.Parent = p48.Part

        local t14 = {
            Start = nil,
            Top = Attachment,
            Bottom = Attachment2,
            Sheen = beam(p48, "Sheen", Attachment, Attachment2)
        }
        local Gap = p49.Gap

        if type(Gap) == "table" then
            Gap = v5:NextNumber(Gap[1], Gap[2])
        end

        t14.Next = p50 + Gap * v5:NextNumber(0.2, 1)

        return t14
    end,
    Step = function(p51, p52, p53, p54) -- Step | line: 212
        -- upvalues: v5 (copy)
        if not p53.Start then
            if p54 < p53.Next then
                local Sheen = p53.Sheen

                if Sheen and Sheen.Enabled ~= false then
                    Sheen.Enabled = false
                end

                return
            end

            p53.Start = p54
        end

        local v50 = (p54 - p53.Start) / p52.Time

        if v50 >= 1 then
            p53.Start = nil

            local Gap = p52.Gap

            if type(Gap) == "table" then
                Gap = v5:NextNumber(Gap[1], Gap[2])
            end

            p53.Next = p54 + Gap

            local Sheen = p53.Sheen

            if Sheen and Sheen.Enabled ~= false then
                Sheen.Enabled = false
            end
        else
            local Body = p51.Body
            local v51 = v50 * v50 * (3 - 2 * v50)
            local v52 = Body.HalfLong * 1.05
            local v53 = v52 - 2 * v52 * v51
            local v54 = Body.HalfLong * p52.Slant
            local v55 = Body.HalfMid * p52.Height

            p53.Top.Position = Body.Long * (v53 + v54) + Body.Mid * v55
            p53.Bottom.Position = Body.Long * (v53 - v54) - Body.Mid * v55

            local Sheen = p53.Sheen

            if Sheen then
                local v59 = math.clamp(Body.HalfLong * 2 * p52.Width, p52.WidthMin, p52.WidthMax) * math.sin(3.141592653589793 * v50) ^ 0.5

                Sheen.Width0 = v59
                Sheen.Width1 = v59
                Sheen.ZOffset = math.max(Body.HalfMid, Body.HalfShort) + 0.15

                local v60 = p51.Lod == "Full"

                if Sheen and Sheen.Enabled ~= v60 then
                    Sheen.Enabled = v60
                end
            end
        end
    end
}
t9.Racer = {
    Build = function(p55, p56, p57) -- Build | line: 247
        -- upvalues: v5 (copy), emitter (copy), beam (copy)
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p55.Name, "Glint")
        Attachment.Parent = p55.Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = string.format("VFX_%s_Rig%s", p55.Name, "GlintTail")
        Attachment2.Parent = p55.Part

        local t16 = {
            Start = nil,
            Theta = 0,
            Direction = 1,
            Head = Attachment,
            Tail = Attachment2,
            Glint = emitter(p55, "Glint", Attachment, p55.Body.Piece, false),
            Prism = beam(p55, "Prism", Attachment2, Attachment)
        }
        local Gap = p56.Gap

        if type(Gap) == "table" then
            Gap = v5:NextNumber(Gap[1], Gap[2])
        end

        t16.Next = p57 + Gap * v5:NextNumber(0.2, 1)

        return t16
    end,
    Step = function(p58, p59, p60, p61, p62) -- Step | line: 254
        -- upvalues: v2 (copy), v5 (copy)
        if not p60.Start then
            if p61 < p60.Next then
                return
            end

            p60.Start = p61
            p60.Theta = v5:NextNumber(0, 6.283185307179586)
            p60.Direction = v5:NextNumber() < 0.5 and -1 or 1
        end

        local Glint = p60.Glint
        local v61 = p58.Lod == "Full"

        if Glint and Glint.Enabled ~= v61 then
            Glint.Enabled = v61
        end

        local v62 = (p61 - p60.Start) / p59.Lap

        if v62 >= 1 then
            p60.Start = nil

            local Gap = p59.Gap

            if type(Gap) == "table" then
                Gap = v5:NextNumber(Gap[1], Gap[2])
            end

            p60.Next = p61 + Gap

            local Glint = p60.Glint

            if Glint and Glint.Enabled ~= false then
                Glint.Enabled = false
            end

            local Prism = p60.Prism

            if Prism and Prism.Enabled ~= false then
                Prism.Enabled = false
            end
        else
            local Body = p58.Body
            local v63 = Body.Mid:Cross(p62)
            local Long = Body.Long
            local v64 = v63 - p62 * v63:Dot(p62)

            if v64.Magnitude < 0.05 then
                v64 = Long - p62 * Long:Dot(p62)
            end

            local Unit = v64.Unit
            local v65 = p62:Cross(Unit)
            local Half = Body.Half
            local v68 = math.abs(Unit.X) * Half.X + math.abs(Unit.Y) * Half.Y + math.abs(Unit.Z) * Half.Z + Body.Pad * p59.Reach
            local Half2 = Body.Half
            local v71 = math.abs(v65.X) * Half2.X + math.abs(v65.Y) * Half2.Y + math.abs(v65.Z) * Half2.Z + Body.Pad * p59.Reach
            local Half3 = Body.Half
            local v74 = p62 * (math.abs(p62.X) * Half3.X + math.abs(p62.Y) * Half3.Y + math.abs(p62.Z) * Half3.Z)
            local Direction = p60.Direction
            local v75 = p60.Theta + Direction * v62 * 6.283185307179586
            local v77 = p59.Arc * math.min(v62 * 3, 1)
            local Head = p60.Head
            local v78 = math.cos(v75)
            local v79 = math.sin(v75)
            local v80 = Unit * (v78 * v68) + v65 * (v79 * v71) + v74
            local v81 = (Unit * (-v79 * v68) + v65 * (v78 * v71)) * Direction

            Head.CFrame = CFrame.lookAt(v80, v80 + v81, p62) * v2

            local Tail = p60.Tail
            local v82 = v75 - Direction * v77
            local v83 = math.cos(v82)
            local v84 = math.sin(v82)
            local v85 = Unit * (v83 * v68) + v65 * (v84 * v71) + v74
            local v86 = (Unit * (-v84 * v68) + v65 * (v83 * v71)) * Direction

            Tail.CFrame = CFrame.lookAt(v85, v85 + v86, p62) * v2

            local Prism = p60.Prism

            if Prism then
                local v88 = math.tan(v77 / 4) * 1.3333333333333333 * (v68 + v71) / 2

                Prism.CurveSize0 = v88
                Prism.CurveSize1 = v88
                Prism.Width0 = 0
                Prism.Width1 = Body.Piece * p59.TrailWidth * math.min((1 - v62) * 4, 1)

                local v91 = p58.Lod == "Full"

                if Prism and Prism.Enabled ~= v91 then
                    Prism.Enabled = v91
                end
            end
        end
    end
}

local function rerollArc(p63, p64, p65) -- line: 295
    -- upvalues: v5 (copy)
    local v93 = math.cos((math.rad(p65.MinAngle)))
    local v94 = v5:NextUnitVector()
    local v95 = v5:NextUnitVector()

    for _ = 1, 4 do
        if v94:Dot(v95) < v93 then
            break
        end

        v95 = v5:NextUnitVector()
    end

    local A0 = p63.A0
    local new = CFrame.new
    local Half = p64.Half

    A0.CFrame = new(v94 / math.sqrt((v94.X / Half.X) ^ 2 + (v94.Y / Half.Y) ^ 2 + (v94.Z / Half.Z) ^ 2) * p65.Lift) * CFrame.fromAxisAngle(v5:NextUnitVector(), v5:NextNumber(0, 6.283185307179586))

    local A1 = p63.A1
    local new2 = CFrame.new
    local Half2 = p64.Half

    A1.CFrame = new2(v95 / math.sqrt((v95.X / Half2.X) ^ 2 + (v95.Y / Half2.Y) ^ 2 + (v95.Z / Half2.Z) ^ 2) * p65.Lift) * CFrame.fromAxisAngle(v5:NextUnitVector(), v5:NextNumber(0, 6.283185307179586))

    if p63.Bolt then
        p63.Bolt.Width0 = p64.Piece * p65.Width
        p63.Bolt.Width1 = p64.Piece * p65.Width * 0.6
        p63.Bolt.CurveSize0 = v5:NextNumber(-1, 1) * p65.Bend * p64.Span
        p63.Bolt.CurveSize1 = v5:NextNumber(-1, 1) * p65.Bend * p64.Span
    end
end

t9.Arcs = {
    Build = function(p66, p67, p68) -- Build | line: 316
        -- upvalues: v5 (copy), beam (copy)
        local t18 = {}

        for i = 1, p67.Count do
            local v98 = "Arc" .. i .. "A"
            local Attachment = Instance.new("Attachment")

            Attachment.Name = string.format("VFX_%s_Rig%s", p66.Name, v98)
            Attachment.Parent = p66.Part

            local v99 = "Arc" .. i .. "B"
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = string.format("VFX_%s_Rig%s", p66.Name, v99)
            Attachment2.Parent = p66.Part

            local t19 = {
                Shown = false,
                Ends = 0,
                Jumps = 0,
                A0 = Attachment,
                A1 = Attachment2,
                Bolt = beam(p66, "Arc", Attachment, Attachment2)
            }
            local Gap = p67.Gap

            if type(Gap) == "table" then
                Gap = v5:NextNumber(Gap[1], Gap[2])
            end

            t19.Next = p68 + Gap * v5:NextNumber(0.2, 1.5)
            table.insert(t18, t19)
        end

        return {
            Arcs = t18
        }
    end,
    Step = function(p69, p70, p71, p72) -- Step | line: 326
        -- upvalues: v5 (copy), rerollArc (copy)
        local Body = p69.Body

        for _, v100 in ipairs(p71.Arcs) do
            if v100.Shown then
                if v100.Ends <= p72 then
                    if v100.Jumps > 0 then
                        v100.Jumps -= 1

                        local Visible = p70.Visible

                        if type(Visible) == "table" then
                            Visible = v5:NextNumber(Visible[1], Visible[2])
                        end

                        v100.Ends = p72 + Visible
                        rerollArc(v100, Body, p70)
                    else
                        v100.Shown = false

                        local Gap = p70.Gap

                        if type(Gap) == "table" then
                            Gap = v5:NextNumber(Gap[1], Gap[2])
                        end

                        v100.Next = p72 + Gap
                    end
                end
            elseif v100.Next <= p72 then
                v100.Shown = true

                local Jumps = p70.Jumps

                if type(Jumps) == "table" then
                    Jumps = v5:NextNumber(Jumps[1], Jumps[2])
                end

                v100.Jumps = math.round(Jumps) - 1

                local Visible = p70.Visible

                if type(Visible) == "table" then
                    Visible = v5:NextNumber(Visible[1], Visible[2])
                end

                v100.Ends = p72 + Visible
                rerollArc(v100, Body, p70)
            end

            local Bolt = v100.Bolt
            local v101 = v100.Shown and p69.Lod == "Full"

            if Bolt and Bolt.Enabled ~= v101 then
                Bolt.Enabled = v101
            end
        end
    end
}

local function profile(p73, p74) -- line: 353
    local v103 = math.clamp(p73 / math.max(p74, 0.01), -1, 1)

    return (math.sqrt(1 - v103 * v103))
end

local function gravityFrame(p75) -- line: 358
    local Body = p75.Body
    local v105 = p75.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
    local Long, Mid = Body.Long, Body.Mid
    local v106 = Long - v105 * Long:Dot(v105)

    if v106.Magnitude < 0.05 then
        v106 = Mid - v105 * Mid:Dot(v105)
    end

    local Unit = v106.Unit

    return v105, Unit, (v105:Cross(Unit))
end

t9.Wisps = {
    Build = function(p76, p77) -- Build | line: 367
        -- upvalues: v5 (copy), beam (copy)
        local _ = p76.Body
        local Count = p77.Count

        if type(Count) == "table" then
            Count = v5:NextNumber(Count[1], Count[2])
        end

        local v107 = math.round(Count)
        local t21 = {}

        for i = 1, v107 do
            local v108 = "Wisp" .. i
            local Attachment = Instance.new("Attachment")

            Attachment.Name = string.format("VFX_%s_Rig%s", p76.Name, v108)
            Attachment.Parent = p76.Part

            local v109 = "Wisp" .. i .. "Tip"
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = string.format("VFX_%s_Rig%s", p76.Name, v109)
            Attachment2.Parent = p76.Part

            local t22 = {
                Version = 0,
                Base = Attachment,
                Tip = Attachment2,
                Fume = beam(p76, "Wisp", Attachment, Attachment2),
                Along = ((if v107 == 1 then 0 else (i - 1) / (v107 - 1) * 2 - 1) * 0.8 + v5:NextNumber(-0.15, 0.15)) * p77.Spread
            }
            local Length = p77.Length

            t22.Length = if type(Length) == "table" then v5:NextNumber(Length[1], Length[2]) else Length

            local Width = p77.Width

            t22.Width = if type(Width) == "table" then v5:NextNumber(Width[1], Width[2]) else Width

            local SwaySpeed = p77.SwaySpeed

            t22.Speed = if type(SwaySpeed) == "table" then v5:NextNumber(SwaySpeed[1], SwaySpeed[2]) else SwaySpeed
            t22.Phase = v5:NextNumber(0, 6.283185307179586)
            table.insert(t21, t22)
        end

        return {
            Wisps = t21
        }
    end,
    Step = function(p78, p79, p80, p81) -- Step | line: 390
        -- upvalues: v2 (copy)
        local Body, Body2 = p78.Body, p78.Body
        local v110 = p78.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body2.Long, Body2.Mid
        local v111 = Long - v110 * Long:Dot(v110)

        if v111.Magnitude < 0.05 then
            v111 = Mid - v110 * Mid:Dot(v110)
        end

        local Unit = v111.Unit
        local v112 = v110:Cross(Unit)
        local Half = Body.Half
        local v115 = (math.abs(v110.X) * Half.X + math.abs(v110.Y) * Half.Y + math.abs(v110.Z) * Half.Z) * 0.8

        for _, v116 in ipairs(p80.Wisps) do
            local v118 = math.clamp((Body.HalfMid * 2 + Body.Pad) * v116.Length, p79.LengthMin, p79.LengthMax)

            if v116.Version ~= p78.Version and v116.Fume then
                v116.Version = p78.Version

                local v119 = Body.Piece * v116.Width

                v116.Fume.Width0 = v119 * 0.55
                v116.Fume.Width1 = v119
                v116.Fume.CurveSize0 = v118 * 0.4
                v116.Fume.CurveSize1 = v118 * 0.4
            end

            local v120 = Unit * (v116.Along * Body.HalfLong)
            local v122 = math.clamp(v116.Along / 1, -1, 1)
            local v124 = v120 + v110 * (v115 * math.sqrt(1 - v122 * v122))
            local v125 = p81 * v116.Speed + v116.Phase
            local v128 = v124 + v110 * v118 + v112 * (math.sin(v125 * 0.5) * v118 * 0.12)
            local Unit2 = (v110 + v112 * (math.sin(v125) * p79.Sway)).Unit
            local Unit3 = (v110 + v112 * (math.sin(v125 + 1.9) * p79.Sway)).Unit

            v116.Base.CFrame = CFrame.lookAt(v124, v124 + Unit2, Unit) * v2
            v116.Tip.CFrame = CFrame.lookAt(v128, v128 + Unit3, Unit) * v2

            local Fume = v116.Fume
            local v130 = p78.Lod == "Full"

            if Fume and Fume.Enabled ~= v130 then
                Fume.Enabled = v130
            end
        end
    end
}
t9.Cloud = {
    Build = function(p82, p83) -- Build | line: 417
        -- upvalues: emitter (copy)
        local Body = p82.Body
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p82.Name, "Cloud")
        Attachment.Parent = p82.Part

        local v133 = math.clamp(Body.HalfLong * 2 * p83.Width, 1.2, Body.Core * 1.4)
        local v134 = v133 / 2

        emitter(p82, "Puff", Attachment, v134, true)

        local v135 = emitter(p82, "Rain", Attachment, v134, true)
        local v136 = Body.Pad * p83.Gap + v133 * 0.25

        if v135 then
            local Half = Body.Half
            local v137 = v136 + (Half.X * 0 + Half.Y * 1 + Half.Z * 0) * 2.4
            local v138 = (v135.Speed.Min + v135.Speed.Max) / 2

            v135.Lifetime = NumberRange.new(v137 / math.max(v138, 0.1))
        end

        return {
            Host = Attachment,
            Gap = v136
        }
    end,
    Step = function(p84, _, p86) -- Step | line: 432
        local Body = p84.Body
        local v139 = p84.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body.Long, Body.Mid
        local v140 = Long - v139 * Long:Dot(v139)

        if v140.Magnitude < 0.05 then
            v140 = Mid - v139 * Mid:Dot(v139)
        end

        local Unit = v140.Unit

        v139:Cross(Unit)

        local Half = p84.Body.Half
        local v143 = v139 * (math.abs(v139.X) * Half.X + math.abs(v139.Y) * Half.Y + math.abs(v139.Z) * Half.Z + p86.Gap)

        p86.Host.CFrame = CFrame.fromMatrix(v143, Unit, v139)
    end
}
t9.Beat = {
    Build = function(p87, p88) -- Build | line: 440
        -- upvalues: v5 (copy), emitter (copy)
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p87.Name, "Heart")
        Attachment.Parent = p87.Part

        local t25 = {
            Last = nil,
            Glow = emitter(p87, "Glow", Attachment, p87.Body.Core, false),
            Wave = emitter(p87, "Wave", Attachment, p87.Body.Core, false)
        }
        local Period = p88.Period

        t25.Period = if type(Period) == "table" then v5:NextNumber(Period[1], Period[2]) else Period

        return t25
    end,
    Step = function(p89, p90, p91, p92) -- Step | line: 449
        local v144 = p92 % p91.Period
        local Last = p91.Last

        p91.Last = v144

        if Last and p89.Lod == "Full" then
            if v144 < Last then
                if p91.Glow then
                    p91.Glow:Emit(1)
                end

                if p91.Wave then
                    p91.Wave:Emit(1)
                end
            elseif Last < p90.Dub and p90.Dub <= v144 and p91.Glow then
                p91.Glow:Emit(1)
            end
        else
            p91.Last = nil
        end
    end
}

local function emberAt(p93, p94, p95, p96, p97, p98, p99, p100, p101) -- line: 473
    local v145 = p93.Start + p94 * p93.Turns * 6.283185307179586
    local v146 = 1 - p94 * 0.45

    return p95 * (math.cos(v145) * p98 * v146) + p96 * (math.sin(v145) * p99 * v146) + p97 * (p100 + (p101 - p100) * p94)
end

t9.Embers = {
    Build = function(p102, p103) -- Build | line: 482
        -- upvalues: v5 (copy), beam (copy)
        local t27 = {}

        for i = 1, p103.Count do
            local v147 = "Ember" .. i
            local Attachment = Instance.new("Attachment")

            Attachment.Name = string.format("VFX_%s_Rig%s", p102.Name, v147)
            Attachment.Parent = p102.Part

            local v148 = "Ember" .. i .. "Tail"
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = string.format("VFX_%s_Rig%s", p102.Name, v148)
            Attachment2.Parent = p102.Part

            local t28 = {
                Head = Attachment,
                Tail = Attachment2,
                Streak = beam(p102, "Ember", Attachment2, Attachment)
            }
            local Rise = p103.Rise

            t28.Rise = if type(Rise) == "table" then v5:NextNumber(Rise[1], Rise[2]) else Rise

            local Turns = p103.Turns

            if type(Turns) == "table" then
                Turns = v5:NextNumber(Turns[1], Turns[2])
            end

            t28.Turns = Turns * (i % 2 == 0 and -1 or 1)
            t28.Offset = (i - 1) / p103.Count + v5:NextNumber(-0.08, 0.08)
            t28.Start = v5:NextNumber(0, 6.283185307179586)
            table.insert(t27, t28)
        end

        return {
            Embers = t27
        }
    end,
    Step = function(p104, p105, p106, p107) -- Step | line: 499
        -- upvalues: v2 (copy)
        local Body, Body2 = p104.Body, p104.Body
        local v149 = p104.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body2.Long, Body2.Mid
        local v150 = Long - v149 * Long:Dot(v149)

        if v150.Magnitude < 0.05 then
            v150 = Mid - v149 * Mid:Dot(v149)
        end

        local Unit = v150.Unit
        local v151 = v149:Cross(Unit)
        local Half = Body.Half
        local v154 = math.abs(Unit.X) * Half.X + math.abs(Unit.Y) * Half.Y + math.abs(Unit.Z) * Half.Z + Body.Pad * p105.Reach
        local Half2 = Body.Half
        local v157 = math.abs(v151.X) * Half2.X + math.abs(v151.Y) * Half2.Y + math.abs(v151.Z) * Half2.Z + Body.Pad * p105.Reach
        local Half3 = Body.Half
        local v160 = -(math.abs(v149.X) * Half3.X + math.abs(v149.Y) * Half3.Y + math.abs(v149.Z) * Half3.Z) * 0.9
        local Half4 = Body.Half
        local v163 = math.abs(v149.X) * Half4.X + math.abs(v149.Y) * Half4.Y + math.abs(v149.Z) * Half4.Z
        local v164 = v163 + (v163 * 2 + Body.Pad) * p105.Over

        for _, v165 in ipairs(p106.Embers) do
            local v166 = (p107 / v165.Rise + v165.Offset) % 1
            local v168 = math.max(v166 - p105.Tail, 0)
            local v169 = v165.Start + v166 * v165.Turns * 6.283185307179586
            local v170 = 1 - v166 * 0.45
            local v171 = Unit * (math.cos(v169) * v154 * v170) + v151 * (math.sin(v169) * v157 * v170) + v149 * (v160 + (v164 - v160) * v166)
            local v172 = v165.Start + v168 * v165.Turns * 6.283185307179586
            local v173 = 1 - v168 * 0.45
            local v174 = Unit * (math.cos(v172) * v154 * v173) + v151 * (math.sin(v172) * v157 * v173) + v149 * (v160 + (v164 - v160) * v168)
            local v176 = math.max(v166 - 0.02, 0)
            local v177 = v165.Start + v176 * v165.Turns * 6.283185307179586
            local v178 = 1 - v176 * 0.45
            local v179 = v171 - (Unit * (math.cos(v177) * v154 * v178) + v151 * (math.sin(v177) * v157 * v178) + v149 * (v160 + (v164 - v160) * v176))
            local v180 = v168 + 0.02
            local v181 = v165.Start + v180 * v165.Turns * 6.283185307179586
            local v182 = 1 - v180 * 0.45
            local v183 = Unit * (math.cos(v181) * v154 * v182) + v151 * (math.sin(v181) * v157 * v182) + v149 * (v160 + (v164 - v160) * v180) - v174

            if v179.Magnitude < 1E-04 or v183.Magnitude < 1E-04 then
                v183 = v149
                v179 = v149
            end

            local Unit2 = v179.Unit
            local Unit3 = v183.Unit
            local Head = v165.Head
            local v184 = v151 - Unit2 * v151:Dot(Unit2)

            if v184.Magnitude < 0.05 then
                v184 = Unit - Unit2 * Unit:Dot(Unit2)
            end

            local Unit4 = v184.Unit

            Head.CFrame = CFrame.lookAt(v171, v171 + Unit2, Unit4) * v2

            local Tail = v165.Tail
            local v185 = v151 - Unit3 * v151:Dot(Unit3)

            if v185.Magnitude < 0.05 then
                v185 = Unit - Unit3 * Unit:Dot(Unit3)
            end

            local Unit5 = v185.Unit

            Tail.CFrame = CFrame.lookAt(v174, v174 + Unit3, Unit5) * v2

            local Streak = v165.Streak

            if Streak then
                local Magnitude = (v171 - v174).Magnitude

                Streak.CurveSize0 = Magnitude * 0.33
                Streak.CurveSize1 = Magnitude * 0.33
                Streak.Width0 = 0
                Streak.Width1 = Body.Piece * p105.Width * math.sin(3.141592653589793 * v166) ^ 0.6

                local v188 = p104.Lod == "Full"

                if Streak.Enabled ~= v188 then
                    Streak.Enabled = v188
                end
            end
        end
    end
}

local function soulAt(p108, p109, p110, p111, p112, p113, p114, p115, p116) -- line: 535
    local v189 = p108.Start + p109 * p108.Turns * 6.283185307179586
    local v191 = math.sin(3.141592653589793 * p109)
    local v192 = v191 * 0.55 + 0.7

    return p110 * (math.cos(v189) * p113 * v192) + p111 * (math.sin(v189) * p114 * v192) + p112 * (p115 + (p116 - p115) * v191)
end

t9.Souls = {
    Build = function(p117, p118, p119) -- Build | line: 545
        -- upvalues: v5 (copy), emitter (copy), beam (copy)
        local Body = p117.Body
        local t30 = {}

        for i = 1, p118.Count do
            local v193 = "Soul" .. i
            local Attachment = Instance.new("Attachment")

            Attachment.Name = string.format("VFX_%s_Rig%s", p117.Name, v193)
            Attachment.Parent = p117.Part

            local v194 = "Soul" .. i .. "Tail"
            local Attachment2 = Instance.new("Attachment")

            Attachment2.Name = string.format("VFX_%s_Rig%s", p117.Name, v194)
            Attachment2.Parent = p117.Part

            local t31 = {
                Head = Attachment,
                Tail = Attachment2,
                Wisp = emitter(p117, "Soul", Attachment, Body.Piece, false),
                Streak = beam(p117, "SoulTail", Attachment2, Attachment)
            }
            local v195 = i - 1
            local Gap = p118.Gap

            if type(Gap) == "table" then
                Gap = v5:NextNumber(Gap[1], Gap[2])
            end

            t31.Begin = p119 + v195 * Gap + v5:NextNumber(0, 0.6)

            local Cycle = p118.Cycle

            t31.Cycle = if type(Cycle) == "table" then v5:NextNumber(Cycle[1], Cycle[2]) else Cycle

            local Turns = p118.Turns

            if type(Turns) == "table" then
                Turns = v5:NextNumber(Turns[1], Turns[2])
            end

            t31.Turns = Turns * (i % 2 == 0 and -1 or 1)
            t31.Start = v5:NextNumber(0, 6.283185307179586)
            table.insert(t30, t31)
        end

        return {
            Souls = t30
        }
    end,
    Step = function(p120, p121, p122, p123) -- Step | line: 564
        -- upvalues: v2 (copy), v5 (copy)
        local Body, Body2 = p120.Body, p120.Body
        local v196 = p120.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body2.Long, Body2.Mid
        local v197 = Long - v196 * Long:Dot(v196)

        if v197.Magnitude < 0.05 then
            v197 = Mid - v196 * Mid:Dot(v196)
        end

        local Unit = v197.Unit
        local v198 = v196:Cross(Unit)
        local Half = Body.Half
        local v201 = math.abs(Unit.X) * Half.X + math.abs(Unit.Y) * Half.Y + math.abs(Unit.Z) * Half.Z + Body.Pad * p121.Reach
        local Half2 = Body.Half
        local v204 = math.abs(v198.X) * Half2.X + math.abs(v198.Y) * Half2.Y + math.abs(v198.Z) * Half2.Z + Body.Pad * p121.Reach
        local Half3 = Body.Half
        local v207 = math.abs(v196.X) * Half3.X + math.abs(v196.Y) * Half3.Y + math.abs(v196.Z) * Half3.Z
        local v208 = v207 * 0.2
        local v209 = v207 + (v207 * 2 + Body.Pad) * p121.Over

        for _, v210 in ipairs(p122.Souls) do
            local v211 = (p123 - v210.Begin) / v210.Cycle

            if v211 >= 1 then
                local Gap = p121.Gap

                if type(Gap) == "table" then
                    Gap = v5:NextNumber(Gap[1], Gap[2])
                end

                v210.Begin = p123 + Gap

                local Cycle = p121.Cycle

                v210.Cycle = if type(Cycle) == "table" then v5:NextNumber(Cycle[1], Cycle[2]) else Cycle

                local Turns = p121.Turns

                if type(Turns) == "table" then
                    Turns = v5:NextNumber(Turns[1], Turns[2])
                end

                v210.Turns = Turns * (v5:NextNumber() < 0.5 and -1 or 1)
                v211 = -1
                v210.Start = v5:NextNumber(0, 6.283185307179586)
            end

            local v212 = v211 > 0
            local Wisp = v210.Wisp
            local v213 = v212 and p120.Lod == "Full"

            if Wisp and Wisp.Enabled ~= v213 then
                Wisp.Enabled = v213
            end

            local Streak = v210.Streak
            local v214 = v212 and p120.Lod == "Full"

            if Streak and Streak.Enabled ~= v214 then
                Streak.Enabled = v214
            end

            if v212 then
                local v216 = math.max(v211 - p121.Tail, 0)
                local v217 = v210.Start + v211 * v210.Turns * 6.283185307179586
                local v219 = math.sin(3.141592653589793 * v211)
                local v220 = v219 * 0.55 + 0.7
                local v221 = Unit * (math.cos(v217) * v201 * v220) + v198 * (math.sin(v217) * v204 * v220) + v196 * (v208 + (v209 - v208) * v219)
                local v222 = v210.Start + v216 * v210.Turns * 6.283185307179586
                local v224 = math.sin(3.141592653589793 * v216)
                local v225 = v224 * 0.55 + 0.7
                local v226 = Unit * (math.cos(v222) * v201 * v225) + v198 * (math.sin(v222) * v204 * v225) + v196 * (v208 + (v209 - v208) * v224)
                local v228 = math.max(v211 - 0.02, 0)
                local v229 = v210.Start + v228 * v210.Turns * 6.283185307179586
                local v231 = math.sin(3.141592653589793 * v228)
                local v232 = v231 * 0.55 + 0.7
                local v233 = v221 - (Unit * (math.cos(v229) * v201 * v232) + v198 * (math.sin(v229) * v204 * v232) + v196 * (v208 + (v209 - v208) * v231))
                local v234 = v216 + 0.02
                local v235 = v210.Start + v234 * v210.Turns * 6.283185307179586
                local v237 = math.sin(3.141592653589793 * v234)
                local v238 = v237 * 0.55 + 0.7
                local v239 = Unit * (math.cos(v235) * v201 * v238) + v198 * (math.sin(v235) * v204 * v238) + v196 * (v208 + (v209 - v208) * v237) - v226

                if v233.Magnitude < 1E-04 or v239.Magnitude < 1E-04 then
                    v239 = v196
                    v233 = v196
                end

                local Unit2 = v233.Unit
                local Unit3 = v239.Unit
                local Head = v210.Head
                local v240 = v198 - Unit2 * v198:Dot(Unit2)

                if v240.Magnitude < 0.05 then
                    v240 = Unit - Unit2 * Unit:Dot(Unit2)
                end

                local Unit4 = v240.Unit

                Head.CFrame = CFrame.lookAt(v221, v221 + Unit2, Unit4) * v2

                local Tail = v210.Tail
                local v241 = v198 - Unit3 * v198:Dot(Unit3)

                if v241.Magnitude < 0.05 then
                    v241 = Unit - Unit3 * Unit:Dot(Unit3)
                end

                local Unit5 = v241.Unit

                Tail.CFrame = CFrame.lookAt(v226, v226 + Unit3, Unit5) * v2

                local Streak = v210.Streak

                if Streak then
                    local Magnitude = (v221 - v226).Magnitude

                    Streak.CurveSize0 = Magnitude * 0.33
                    Streak.CurveSize1 = Magnitude * 0.33
                    Streak.Width0 = 0
                    Streak.Width1 = Body.Piece * p121.Width * math.sin(3.141592653589793 * v211) ^ 0.5
                end
            end
        end
    end
}
t9.Roll = {
    Build = function(p124, p125) -- Build | line: 610
        -- upvalues: v5 (copy), emitter (copy), beam (copy)
        local Body = p124.Body
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p124.Name, "Pearl")
        Attachment.Parent = p124.Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = string.format("VFX_%s_Rig%s", p124.Name, "PearlTail")
        Attachment2.Parent = p124.Part

        local t33 = {
            Head = Attachment,
            Tail = Attachment2,
            Bead = emitter(p124, "Pearl", Attachment, Body.Piece, false),
            Shine = emitter(p124, "Shine", Attachment, Body.Piece, false),
            Sheen = beam(p124, "Sheen", Attachment2, Attachment)
        }
        local Period = p125.Period

        t33.Period = if type(Period) == "table" then v5:NextNumber(Period[1], Period[2]) else Period
        t33.Start = v5:NextNumber(0, 6.283185307179586)

        return t33
    end,
    Step = function(p126, p127, p128, p129) -- Step | line: 624
        -- upvalues: v2 (copy)
        local Body, Body2 = p126.Body, p126.Body
        local v244 = p126.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body2.Long, Body2.Mid
        local v245 = Long - v244 * Long:Dot(v244)

        if v245.Magnitude < 0.05 then
            v245 = Mid - v244 * Mid:Dot(v244)
        end

        local Unit = v245.Unit
        local v246 = v244:Cross(Unit)
        local Half = Body.Half
        local v249 = (math.abs(Unit.X) * Half.X + math.abs(Unit.Y) * Half.Y + math.abs(Unit.Z) * Half.Z) * p127.Reach
        local Half2 = Body.Half
        local v252 = math.abs(v244.X) * Half2.X + math.abs(v244.Y) * Half2.Y + math.abs(v244.Z) * Half2.Z

        local function at(p130) -- line: 629
            -- upvalues: p127 (copy), Body (copy), v244 (copy), Unit (copy), v246 (copy), v249 (copy), v252 (copy)
            local v253 = math.sin(p130)

            return Unit * (v253 * v249) + v244 * (v252 * (1 - p127.Drop * v253 * v253) + Body.Piece * p127.Lift) + v246 * (math.sin(p130 * 2) * Body.Pad * p127.Wobble)
        end

        local v256 = p128.Start + p129 / p128.Period * 6.283185307179586
        local v257 = v256 - p127.Lag * 6.283185307179586
        local v258 = math.sin(v256)
        local v261 = Unit * (v258 * v249) + v244 * (v252 * (1 - p127.Drop * v258 * v258) + Body.Piece * p127.Lift) + v246 * (math.sin(v256 * 2) * Body.Pad * p127.Wobble)
        local v262 = math.sin(v257)
        local v265 = Unit * (v262 * v249) + v244 * (v252 * (1 - p127.Drop * v262 * v262) + Body.Piece * p127.Lift) + v246 * (math.sin(v257 * 2) * Body.Pad * p127.Wobble)
        local v266 = v256 - 0.02
        local v267 = math.sin(v266)
        local v270 = v261 - (Unit * (v267 * v249) + v244 * (v252 * (1 - p127.Drop * v267 * v267) + Body.Piece * p127.Lift) + v246 * (math.sin(v266 * 2) * Body.Pad * p127.Wobble))
        local v271 = v257 + 0.02
        local v272 = math.sin(v271)
        local v275 = Unit * (v272 * v249) + v244 * (v252 * (1 - p127.Drop * v272 * v272) + Body.Piece * p127.Lift) + v246 * (math.sin(v271 * 2) * Body.Pad * p127.Wobble) - v265

        if v270.Magnitude < 1E-04 or v275.Magnitude < 1E-04 then
            v270 = Unit
            v275 = Unit
        end

        local Unit2 = v270.Unit
        local Unit3 = v275.Unit
        local Head = p128.Head
        local v276 = v244 - Unit2 * v244:Dot(Unit2)

        if v276.Magnitude < 0.05 then
            v276 = v246 - Unit2 * v246:Dot(Unit2)
        end

        local Unit4 = v276.Unit

        Head.CFrame = CFrame.lookAt(v261, v261 + Unit2, Unit4) * v2

        local Tail = p128.Tail
        local v277 = v244 - Unit3 * v244:Dot(Unit3)

        if v277.Magnitude < 0.05 then
            v277 = v246 - Unit3 * v246:Dot(Unit3)
        end

        local Unit5 = v277.Unit

        Tail.CFrame = CFrame.lookAt(v265, v265 + Unit3, Unit5) * v2

        local Bead = p128.Bead
        local v278 = p126.Lod == "Full"

        if Bead and Bead.Enabled ~= v278 then
            Bead.Enabled = v278
        end

        local Shine = p128.Shine
        local v279 = p126.Lod == "Full"

        if Shine and Shine.Enabled ~= v279 then
            Shine.Enabled = v279
        end

        local Sheen = p128.Sheen

        if not Sheen then
            return
        end

        local Magnitude = (v261 - v265).Magnitude

        Sheen.CurveSize0 = Magnitude * 0.33
        Sheen.CurveSize1 = Magnitude * 0.33
        Sheen.Width0 = 0
        Sheen.Width1 = Body.Piece * p127.Width * math.abs((math.cos(v256))) ^ 0.7

        local v282 = p126.Lod == "Full"

        if Sheen and Sheen.Enabled ~= v282 then
            Sheen.Enabled = v282
        end
    end
}
t9.Transit = {
    Build = function(p131, p132) -- Build | line: 661
        -- upvalues: v5 (copy), emitter (copy), beam (copy)
        local Body = p131.Body
        local Attachment = Instance.new("Attachment")

        Attachment.Name = string.format("VFX_%s_Rig%s", p131.Name, "Orb")
        Attachment.Parent = p131.Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = string.format("VFX_%s_Rig%s", p131.Name, "OrbTail")
        Attachment2.Parent = p131.Part

        local t35 = {
            Head = Attachment,
            Tail = Attachment2,
            Orb = emitter(p131, "Orb", Attachment, Body.Piece, false),
            Rim = emitter(p131, "Rim", Attachment, Body.Piece, false),
            Trail = beam(p131, "Trail", Attachment2, Attachment)
        }
        local Period = p132.Period

        t35.Period = if type(Period) == "table" then v5:NextNumber(Period[1], Period[2]) else Period
        t35.Start = v5:NextNumber(0, 1)

        return t35
    end,
    Step = function(p133, p134, p135, p136) -- Step | line: 675
        -- upvalues: v2 (copy)
        local Body, Body2 = p133.Body, p133.Body
        local v283 = p133.Part.CFrame:VectorToObjectSpace((Vector3.new(0, 1, 0)))
        local Long, Mid = Body2.Long, Body2.Mid
        local v284 = Long - v283 * Long:Dot(v283)

        if v284.Magnitude < 0.05 then
            v284 = Mid - v283 * Mid:Dot(v283)
        end

        local Unit = v284.Unit
        local v285 = v283:Cross(Unit)
        local v286 = (p135.Start + p136 / p135.Period) % 1 / p134.Duty
        local v287 = v286 < 1
        local Orb = p135.Orb
        local v288 = v287 and p133.Lod == "Full"

        if Orb and Orb.Enabled ~= v288 then
            Orb.Enabled = v288
        end

        local Rim = p135.Rim
        local v289 = v287 and p133.Lod == "Full"

        if Rim and Rim.Enabled ~= v289 then
            Rim.Enabled = v289
        end

        if v287 then
            local Half = Body.Half
            local v292 = ((math.abs(Unit.X) * Half.X + math.abs(Unit.Y) * Half.Y + math.abs(Unit.Z) * Half.Z) * p134.Reach + Body.Pad) * p134.Travel
            local Half2 = Body.Half
            local v295 = (math.abs(v283.X) * Half2.X + math.abs(v283.Y) * Half2.Y + math.abs(v283.Z) * Half2.Z + Body.Piece * p134.Lift) * p134.Side

            local function at(p137) -- line: 688
                -- upvalues: p134 (copy), Body (copy), v283 (copy), Unit (copy), v285 (copy), v292 (copy), v295 (copy)
                local v296 = p137 * 3.141592653589793

                return Unit * (-math.cos(v296) * v292) + v283 * (math.sin(v296) * v295) + v285 * (math.sin(v296 * 2) * Body.Pad * p134.Wobble)
            end

            local v300 = math.max(v286 - p134.Lag, 0)
            local v301 = v286 * 3.141592653589793
            local v304 = Unit * (-math.cos(v301) * v292) + v283 * (math.sin(v301) * v295) + v285 * (math.sin(v301 * 2) * Body.Pad * p134.Wobble)
            local v305 = v300 * 3.141592653589793
            local v308 = Unit * (-math.cos(v305) * v292) + v283 * (math.sin(v305) * v295) + v285 * (math.sin(v305 * 2) * Body.Pad * p134.Wobble)
            local v310 = math.min(v286 + 0.01, 1) * 3.141592653589793
            local v313 = Unit * (-math.cos(v310) * v292) + v283 * (math.sin(v310) * v295) + v285 * (math.sin(v310 * 2) * Body.Pad * p134.Wobble)
            local v315 = math.max(v286 - 0.01, 0) * 3.141592653589793
            local v318 = v313 - (Unit * (-math.cos(v315) * v292) + v283 * (math.sin(v315) * v295) + v285 * (math.sin(v315 * 2) * Body.Pad * p134.Wobble))
            local v320 = math.min(v300 + 0.01, 1) * 3.141592653589793
            local v323 = Unit * (-math.cos(v320) * v292) + v283 * (math.sin(v320) * v295) + v285 * (math.sin(v320 * 2) * Body.Pad * p134.Wobble)
            local v325 = math.max(v300 - 0.01, 0) * 3.141592653589793
            local v328 = v323 - (Unit * (-math.cos(v325) * v292) + v283 * (math.sin(v325) * v295) + v285 * (math.sin(v325 * 2) * Body.Pad * p134.Wobble))

            if v318.Magnitude < 1E-04 or v328.Magnitude < 1E-04 then
                v318 = Unit
                v328 = Unit
            end

            local Unit2 = v318.Unit
            local Unit3 = v328.Unit
            local Head = p135.Head
            local v329 = v283 - Unit2 * v283:Dot(Unit2)

            if v329.Magnitude < 0.05 then
                v329 = v285 - Unit2 * v285:Dot(Unit2)
            end

            local Unit4 = v329.Unit

            Head.CFrame = CFrame.lookAt(v304, v304 + Unit2, Unit4) * v2

            local Tail = p135.Tail
            local v330 = v283 - Unit3 * v283:Dot(Unit3)

            if v330.Magnitude < 0.05 then
                v330 = v285 - Unit3 * v285:Dot(Unit3)
            end

            local Unit5 = v330.Unit

            Tail.CFrame = CFrame.lookAt(v308, v308 + Unit3, Unit5) * v2

            local Trail = p135.Trail

            if Trail then
                local Magnitude = (v304 - v308).Magnitude

                Trail.CurveSize0 = Magnitude * 0.33
                Trail.CurveSize1 = Magnitude * 0.33
                Trail.Width0 = 0
                Trail.Width1 = Body.Piece * p134.Width * math.sin(v286 * 3.141592653589793) ^ 0.6

                local v333 = p133.Lod == "Full"

                if Trail and Trail.Enabled ~= v333 then
                    Trail.Enabled = v333
                end
            end
        else
            local Trail = p135.Trail

            if Trail and Trail.Enabled ~= false then
                Trail.Enabled = false
            end
        end
    end
}
t9.Outline = {
    Build = function(p138, p139) -- Build | line: 717
        local PartParent = p138.Part.Parent
        local Highlight = Instance.new("Highlight")

        Highlight.Name = p138.Prefix .. "Outline"
        Highlight.Adornee = if not (PartParent and PartParent:IsA("Model")) then p138.Part else PartParent
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.FillColor = p139.Fill
        Highlight.FillTransparency = p139.FillTransparency
        Highlight.OutlineColor = p139.Line
        Highlight.OutlineTransparency = p139.LineTransparency
        Highlight.Enabled = false
        Highlight.Parent = p138.Part

        return {
            Highlight = Highlight
        }
    end,
    Step = function(p140, _, p142) -- Step | line: 731
        local Highlight = p142.Highlight
        local v334 = p140.Lod == "Full"

        if Highlight and Highlight.Enabled ~= v334 then
            Highlight.Enabled = v334
        end
    end
}

local function setShown(p143, p144, p145) -- line: 736
    for _, v335 in ipairs(p143.Emitters) do
        if v335.Persistent then
            local Emitter = v335.Emitter

            if Emitter and Emitter.Enabled ~= p144 then
                Emitter.Enabled = p144
            end
        elseif not p144 or not p145 then
            local Emitter = v335.Emitter

            if Emitter and Emitter.Enabled ~= false then
                Emitter.Enabled = false
            end
        end
    end

    if not p145 then
        for _, child in ipairs(p143.Part:GetChildren()) do
            if (child:IsA("Beam") or child:IsA("Highlight")) and child.Name:sub(1, #p143.Prefix) == p143.Prefix and child and child.Enabled ~= false then
                child.Enabled = false
            end
        end
    end
end

local function rank(p146) -- line: 753
    -- upvalues: Players (copy), MutationAuraConfig (copy), t2 (copy), setShown (copy)
    local Lod = MutationAuraConfig.Lod
    local LocalPlayer = Players.LocalPlayer
    local v336 = if LocalPlayer ~= nil and LocalPlayer:GetAttribute("EventPerformanceTier") == "Low" then Lod.LowMaxFull else Lod.MaxFull
    local t36 = {}

    for _, v337 in ipairs(t2) do
        local v338 = if v337.Alive and v337.Part:IsDescendantOf(workspace) then (v337.Part.Position - p146).Magnitude else 1e999

        v337.Distance = v338

        if v338 <= Lod.FullRange then
            table.insert(t36, v337)
        end
    end

    table.sort(t36, function(p147, p148) -- line: 770
        return p147.Distance < p148.Distance
    end)

    local t37 = {}

    for i = 1, math.min(#t36, v336) do
        t37[t36[i]] = true
    end

    for _, v340 in ipairs(t2) do
        local v341 = if t37[v340] then "Full" elseif v340.Distance <= Lod.LiteRange then "Lite" else "Off"

        if v341 ~= v340.Lod then
            v340.Lod = v341
            setShown(v340, v341 ~= "Off", v341 == "Full")
        end
    end
end

local function step(p149) -- line: 787
    -- upvalues: MutationAuraConfig (copy), t2 (copy), self (copy), v4 (ref), n1 (ref), n2 (ref), measure (copy), rank (copy)
    n1 += p149

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CFramePosition = CurrentCamera.CFrame.Position

    n2 += p149

    local v342

    if n2 >= MutationAuraConfig.Lod.RankInterval then
        n2 = 0
        v342 = true
        rank(CFramePosition)
    else
        v342 = false
    end

    for i = #t2, 1, -1 do
        local v344 = t2[i]
        local Part = v344.Part

        if if v344.Tool then Part:IsDescendantOf(game) else Part.Parent ~= nil then
            v344.Orphaned = 0
        else
            v344.Orphaned += p149

            if v344.Orphaned > 30 then
                v344.Alive = false
            end
        end

        if v344.Alive then
            if Part.Parent and (v344.Lod == "Full" or v342 and v344.Lod == "Lite") then
                if Part.Size ~= v344.Size then
                    v344.Size = Part.Size
                    v344.Body = measure(Part, v344.Base)
                    v344.Version += 1
                end

                local v345 = n1 + v344.Offset
                local v347 = Part.CFrame:PointToObjectSpace(CFramePosition)
                local v348 = if v347.Magnitude > 0.001 then v347.Unit else Vector3.new(0, 0, 1)

                for _, v349 in ipairs(v344.Elements) do
                    v349.Kind.Step(v344, v349.Spec, v349.State, v345, v348)
                end
            end
        else
            v344.Destroying:Disconnect()
            table.remove(t2, i)
            self[Part] = nil
        end
    end

    if #t2 == 0 and v4 then
        v4:Disconnect()
        v4 = nil
    end
end

function t1.Wear(p150, p151, p152) -- line: 840
    -- upvalues: RunService (copy), MutationAuraConfig (copy), v1 (copy), t2 (copy), self (copy), v4 (ref), n1 (ref), n2 (ref), v5 (copy), measure (copy), t9 (copy), step (copy)
    if not v1 then
        return
    end

    local v350 = MutationAuraConfig.Auras[p151.Name]
    local t38

    if not v350 or self[p150] then
        return
    else
        t38 = {
            Version = 1,
            Alive = true,
            Lod = "Full",
            Distance = 0,
            Orphaned = 0,
            Part = p150,
            Name = p151.Name,
            Prefix = string.format("VFX_%s_Rig", p151.Name),
            Templates = p151:FindFirstChild("Rig"),
            Body = measure(p150, p152 or 1),
            Base = p152 or 1,
            Size = p150.Size,
            Offset = v5:NextNumber(0, 1000),
            Elements = {},
            Emitters = {},
            Tool = p150:FindFirstAncestorWhichIsA("Tool")
        }

        if not t38.Templates then
            warn(string.format("mutation_aura_no_rig_templates: %s", p151.Name))
        end
    end

    local v352 = n1 + t38.Offset

    for _, v354 in ipairs(v350) do
        local v355 = t9[v354.Kind]

        if v355 then
            table.insert(t38.Elements, {
                Kind = v355,
                Spec = v354,
                State = v355.Build(t38, v354, v352)
            })
        else
            warn(string.format("mutation_aura_unknown_kind: %s %s", p151.Name, (tostring(v354.Kind))))
        end
    end

    self[p150] = t38
    table.insert(t2, t38)

    local Destroying = p150.Destroying

    t38.Destroying = Destroying:Once(function() -- line: 882
        -- upvalues: t38 (ref)
        t38.Alive = false
    end)
    n2 = 1e999
    v4 = v4 or RunService.Heartbeat:Connect(step)
end

function t1.Stop(p153) -- line: 892
    -- upvalues: self (copy), setShown (copy)
    local v356 = p153 and self[p153]

    if v356 then
        v356.Alive = false
        setShown(v356, false, false)
    end
end

function t1.Count() -- line: 901
    -- upvalues: t2 (copy)
    local n3 = 0

    for _, v357 in ipairs(t2) do
        if v357.Lod == "Full" then
            n3 += 1
        end
    end

    return #t2, n3
end

return t1
