-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    Start = 60,
    End = 280,
    Step = 0.04
}
local t3 = {
    Start = 30,
    End = 200
}
local _ = {
    Body = 0.62,
    Neon = 0.3
}
local _ = {
    Gain = 55,
    Max = 0.24434609527920614,
    Probe = 14,
    Rate = 2.2
}
local _ = {
    Follow = 0.32,
    Max = 0.4188790204786391,
    Rate = 3
}
local t4 = {
    Follow = 0.85,
    PitchFollow = 0.45,
    Lag = 0.6,
    Max = 0.5235987755982988,
    Amp = { 0.03, 0.06, 0.1, 0.15, 0.22 }
}
local _ = {
    Yaw = 0.018,
    Heave = 1.4,
    Roll = 0.022,
    RollRate = 0.31,
    HeaveRate = 0.23
}
local _ = {
    Stiff = 16,
    Damp = 2.6,
    Inertia = 0.004166666666666667,
    Max = 0.9599310885968813,
    Vel = 10,
    Accel = 5,
    AccelMax = 480
}
local t5 = {
    WindowDark = Color3.fromRGB(46, 30, 70),
    WindowHot = Color3.fromRGB(255, 246, 220),
    EyeDark = Color3.fromRGB(34, 16, 52),
    EyeHot = Color3.fromRGB(255, 238, 255),
    LanternDark = Color3.fromRGB(44, 24, 12),
    LanternHot = Color3.fromRGB(255, 238, 176)
}
local t6 = {
    RearBody = 1,
    TailA = 2,
    TailB = 3,
    TailC = 4,
    Fluke = 5
}

local function unitOr(p1, p2) -- line: 54
    if p1.Magnitude > 1E-05 then
        return p1.Unit
    end

    return p2
end

function t1.FrameFrom(p3, p4) -- line: 59
    local v1 = p4:Cross((Vector3.new(0, 1, 0)))

    if v1.Magnitude < 0.001 then
        v1 = Vector3.new(1, 0, 0)
    end

    local Unit = v1.Unit
    local Unit2 = Unit:Cross(p4).Unit

    return CFrame.fromMatrix(p3, Unit, Unit2, -p4)
end

local function scaled(p5, p6) -- line: 70
    return CFrame.new(p5.Position * p6) * p5.Rotation
end

local function fromTo(p7, p8) -- line: 74
    local v2 = p7:Cross(p8)
    local v4 = math.clamp(p7:Dot(p8), -1, 1)

    if v2.Magnitude < 1E-06 then
        return CFrame.identity
    end

    return CFrame.fromAxisAngle(v2.Unit, (math.acos(v4)))
end

local function turnAngle(p9, p10) -- line: 84
    return (math.atan2(p9.Z * p10.X - p9.X * p10.Z, (p9:Dot(p10))))
end

local function lerpColor(p11, p12, p13, p14) -- line: 88
    if p12 < 1 then
        return p13:Lerp(p11, (math.max(p12, 0)))
    end

    return p11:Lerp(p14, (math.min(p12 - 1, 1)))
end

function t1.Build(p15) -- line: 95
    -- upvalues: t6 (copy)
    local PrimaryPart = p15.PrimaryPart
    local v8 = PrimaryPart.CFrame:Inverse()
    local t7 = {}

    for _, child in ipairs(PrimaryPart:GetChildren()) do
        if child:IsA("Attachment") then
            t7[child.Name] = child.Position
        end
    end

    local function point(p16) -- line: 104
        -- upvalues: t7 (copy)
        local v9 = t7[p16]

        assert(v9, "wraith_rig_missing_attachment: " .. p16)

        return v9
    end

    local t8 = {
        Model = p15,
        Parts = {},
        Pieces = {},
        Points = t7,
        Length = PrimaryPart.Size.Z
    }
    local Neck = t7.Neck

    assert(Neck, "wraith_rig_missing_attachment: Neck")
    t8.Neck = Neck

    local Center = t7.Center

    assert(Center, "wraith_rig_missing_attachment: Center")
    t8.Center = Center

    local JawHinge = t7.JawHinge

    assert(JawHinge, "wraith_rig_missing_attachment: JawHinge")
    t8.JawHinge = JawHinge

    local t9 = {}
    local FlipperHingeL = t7.FlipperHingeL

    assert(FlipperHingeL, "wraith_rig_missing_attachment: FlipperHingeL")
    t9.L = FlipperHingeL

    local FlipperHingeR = t7.FlipperHingeR

    assert(FlipperHingeR, "wraith_rig_missing_attachment: FlipperHingeR")
    t9.R = FlipperHingeR
    t8.FlipperHinge = t9

    local t10 = {}
    local LanternHingeL = t7.LanternHingeL

    assert(LanternHingeL, "wraith_rig_missing_attachment: LanternHingeL")
    t10.L = LanternHingeL

    local LanternHingeR = t7.LanternHingeR

    assert(LanternHingeR, "wraith_rig_missing_attachment: LanternHingeR")
    t10.R = LanternHingeR
    t8.LanternHinge = t10
    t8.Joints = {}
    t8.Windows = {}
    t8.Eyes = {}
    t8.LanternGlows = {}

    for i = 0, 4 do
        local Joints = t8.Joints
        local v11 = i + 1
        local v12 = string.format("TailJoint%d", i)
        local v13 = t7[v12]

        assert(v13, "wraith_rig_missing_attachment: " .. v12)
        Joints[v11] = v13
    end

    t8.HullLength = t8.Joints[1].Z - t8.Neck.Z
    t8.Bait = PrimaryPart:FindFirstChild("BaitAttachment") and PrimaryPart.BaitAttachment.Position or Vector3.new(0, -40.6, -150.9)

    for _, child in ipairs(p15:GetChildren()) do
        if child:IsA("BasePart") and child ~= PrimaryPart then
            child.Anchored = true
            child.CanCollide = false
            child.CanQuery = false
            child.CanTouch = false

            local v15 = v8 * child.CFrame
            local Name = child.Name
            local t11 = {
                Faded = 0,
                Part = child,
                Rest = v15,
                Name = Name,
                Textures = {},
                Neon = child.Material == Enum.Material.Neon
            }

            for _, child in ipairs(child:GetChildren()) do
                if child:IsA("Texture") then
                    table.insert(t11.Textures, child)
                end
            end

            if t6[Name] then
                t11.Role = "Tail"
                t11.Segment = t6[Name]
            elseif Name == "Jaw" then
                t11.Role = "Jaw"
            elseif Name == "FlipperL" or Name == "FlipperR" then
                t11.Role = "Flipper"
                t11.Side = Name == "FlipperL" and -1 or 1
                t11.Hinge = t8.FlipperHinge[Name == "FlipperL" and "L" or "R"]
            elseif Name == "LanternL" or Name == "LanternR" or Name == "LanternGlowL" or Name == "LanternGlowR" then
                t11.Role = "Lantern"
                t11.Key = string.sub(Name, -1) == "L" and "L" or "R"

                if string.find(Name, "Glow") then
                    t11.Glow = "Lantern"
                    t11.Base = child.Color
                    table.insert(t8.LanternGlows, t11)
                end
            else
                t11.Role = "Hull"

                if Name == "WindowsA" or Name == "WindowsB" then
                    t11.Glow = "Window"
                    t11.Base = child.Color
                    table.insert(t8.Windows, t11)
                elseif Name == "EyeL" or Name == "EyeR" then
                    t11.Glow = "Eye"
                    t11.Base = child.Color
                    table.insert(t8.Eyes, t11)
                end
            end

            table.insert(t8.Pieces, t11)
            table.insert(t8.Parts, child)
        end
    end

    t8.Count = #t8.Parts
    PrimaryPart:Destroy()

    return t8
end

function t1.NewSim() -- line: 185
    return {
        Bank = nil,
        Pitch = nil,
        Heading = nil,
        Lanterns = {}
    }
end

local function lanternSim(p17, p18) -- line: 189
    local v16 = p17.Lanterns[p18]

    if not v16 then
        v16 = {}
        p17.Lanterns[p18] = v16
    end

    return v16
end

local function swing(p19, p20, p21) -- line: 199
    local v17 = if p19.Last then (p20 - p19.Last) / p21 else Vector3.new(0, 0, 0)
    local v20 = (p19.Vel or v17):Lerp(v17, 1 - math.exp(-10 * p21))
    local v21 = if p19.Vel then (v20 - p19.Vel) / p21 else Vector3.new(0, 0, 0)
    local v24 = (p19.Accel or Vector3.new(0, 0, 0)):Lerp(v21, 1 - math.exp(-5 * p21))

    if v24.Magnitude > 480 then
        v24 = v24.Unit * 480
    end

    p19.Last = p20
    p19.Vel = v20
    p19.Accel = v24

    local v25 = Vector3.new(0, -1, 0) - v24 * 0.004166666666666667
    local v26 = if v25.Magnitude > 1E-05 then v25.Unit else Vector3.new(0, -1, 0)

    if not p19.Hang then
        p19.Hang = v26
        p19.HangVel = Vector3.new(0, 0, 0)
    end

    p19.HangVel += ((v26 - p19.Hang) * 16 - p19.HangVel * 2.6) * p21

    local v27 = p19.Hang + p19.HangVel * p21

    if v27.Magnitude > 1E-05 then
        v26 = v27.Unit
    end

    local v30 = math.acos((math.clamp(v26:Dot((Vector3.new(0, -1, 0))), -1, 1)))

    if v30 > 0.9599310885968813 then
        local v31 = (Vector3.new(0, -1, 0)):Lerp(v26, 0.9599310885968813 / v30)

        v26 = if v31.Magnitude > 1E-05 then v31.Unit else Vector3.new(0, -1, 0)
    end

    p19.Hang = v26

    return v26
end

function t1.Pose(p22, p23) -- line: 230
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), t5 (copy), swing (copy)
    local Rig, Sim = p22.Rig, p22.Sim
    local v32 = p23.Scale or 1
    local v33 = p23.Clock or 0
    local v35 = math.max(p23.Dt or 0.016666666666666666, 0.001)
    local v36 = Vector3.new(0, p23.Lift or 0, 0)
    local Arc = p23.Arc
    local v37 = Rig.HullLength * v32
    local v38 = 14 * v32
    local v39 = p23.Point(Arc) + v36
    local v40 = Arc - v37
    local v41 = p23.Point(v40) + v36

    v40 = v39 - v41

    local v42 = v40 * Vector3.new(1, 0, 1)
    local v43 = if v42.Magnitude > 0.001 then v42.Unit else Sim.Heading or Vector3.new(0, 0, -1)

    Sim.Heading = v43

    local v47 = math.atan2(v40.Y, (math.max(v42.Magnitude, 0.001)))
    local v46 = v47 * (p23.PitchFollow or 0.32)
    local v44 = math.clamp(v46, -0.4188790204786391, 0.4188790204786391)
    local Unit, v48

    if Sim.Pitch then
        v46 = Sim.Pitch
        v48 = v44 - Sim.Pitch
        Unit = -3 * v35
        v44 = v46 + v48 * (1 - math.exp(Unit))
    end

    Sim.Pitch = v44

    local v45 = Arc - v38

    v42 = (v39 - (p23.Point(v45) + v36)) * Vector3.new(1, 0, 1)
    v45 = Arc - v37 - v38
    v40 = (v41 - (p23.Point(v45) + v36)) * Vector3.new(1, 0, 1)

    local Unit2, v49, v50

    if v42.Magnitude > 0.001 and v40.Magnitude > 0.001 then
        v50 = v40.Unit

        local Unit = v42.Unit

        Unit2 = v50.Z * Unit.X - v50.X * Unit.Z
        v49 = v50:Dot(Unit)
        v46 = math.atan2(Unit2, v49) / math.max(v37, 1) * 55
        v44 = math.clamp(v46, -0.24434609527920614, 0.24434609527920614)
    else
        v44 = 0
    end

    if Sim.Bank then
        v46 = Sim.Bank
        v48 = v44 - Sim.Bank
        Unit = -2.2 * v35
        v44 = v46 + v48 * (1 - math.exp(Unit))
    end

    Sim.Bank = v44
    v42 = p23.Wave or 1
    v40 = p23.Phase or v33 * 0.45 * 3.141592653589793 * 2
    v41 = 1 - (p23.Calm or 0)
    v37 = 1.4 * v32 * v41 * math.sin(v33 * 0.23 * 3.141592653589793 * 2)
    v44 = 0.022 * v41 * math.sin(v33 * 0.31 * 3.141592653589793 * 2 + 1.3)
    v41 = (p23.HeadYaw or 0) - 0.018 * v42 * math.sin(v40)
    v46 = Sim.Pitch + (p23.HeadPitch or 0)
    v45 = Sim.Bank + v44 + (p23.Bank or 0) + (p23.HeadRoll or 0)
    Unit = v43:Cross((Vector3.new(0, 1, 0)))

    if Unit.Magnitude < 0.001 then
        Unit = Vector3.new(1, 0, 0)
    end

    Unit = Unit.Unit
    Unit2 = Unit:Cross(v43).Unit
    v44 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, Unit2, -v43) * CFrame.Angles(0, v41, 0) * CFrame.Angles(v46, 0, 0) * CFrame.Angles(0, 0, v45)
    v45 = CFrame.new(v39 + Vector3.new(0, v37, 0)) * v44 * CFrame.new(-Rig.Neck * v32)
    p22.Root = v45
    v46 = {
        [0] = v45
    }
    v44 = p23.TailKick or 0
    v48 = 0
    v50 = 0

    local v51, v52, v53, v54, v55, Max

    for i = 1, 5 do
        v41 = Rig.Joints[i]
        v39 = (v41.Z - Rig.Neck.Z) * v32
        v49 = Arc - v39 + v38
        v37 = p23.Point(v49) + v36

        local v56 = Arc - v39 - v38

        v49 = p23.Point(v56) + v36
        v39 = (v37 - v49) * Vector3.new(1, 0, 1)

        if v39.Magnitude > 0.001 then
            v55 = v39.Unit
            v51 = v55.Z * v43.X - v55.X * v43.Z
            v52 = v55:Dot(v43)
            v56 = math.atan2(v51, v52)
        else
            v56 = 0
        end

        v51 = (v37 - v49).Y
        Max = v39.Magnitude
        v52 = math.max(Max, 0.001)
        v55 = math.atan2(v51, v52) - v47
        v53 = v56 * t4.Follow
        v52 = t4.Amp[i] * v42
        v54 = v40 - i * t4.Lag
        v49 = v53 + v52 * math.sin(v54)

        if i == 5 then
            v49 += v44
        end

        v56 = v55 * t4.PitchFollow
        v53 = v49 - v48
        v51 = -t4.Max
        v52 = t4.Max
        v55 = math.clamp(v53, v51, v52)
        v51 = v56 - v50
        v52 = -t4.Max
        Max = t4.Max
        v53 = math.clamp(v51, v52, Max)
        v48 += v55
        v50 += v53
        v56 = v41 * v32
        v46[i] = v46[i - 1] * CFrame.new(v56) * CFrame.Angles(v53, -v55, 0) * CFrame.new(-v56)
    end

    p22.TailRoot = v46[5]
    v50 = p23.Jaw or 0
    v48 = p23.Fin or 1
    v44 = p23.FinPhase or v33 * 0.6 * 3.141592653589793 * 2
    v47 = 0.1 + 0.16 * v48 * math.sin(v44)
    v43 = 0.07 * v48 * math.cos(v44)

    local v57 = {}

    for v58, v59 in pairs(Rig.LanternHinge) do
        v44 = v45 * (v59 * v32)
        v42 = Sim.Lanterns[v58]

        if not v42 then
            v42 = {}
            Sim.Lanterns[v58] = v42
        end

        v55 = swing(v42, v44, v35)
        v42 = -v45.UpVector
        v51 = CFrame.new(v44)
        Max = v42:Cross(v55)
        v54 = v42:Dot(v55)

        local v60 = math.clamp(v54, -1, 1)

        v52 = if Max.Magnitude < 1E-06 then CFrame.identity else CFrame.fromAxisAngle(Max.Unit, (math.acos(v60)))
        v57[v58] = v51 * v52 * CFrame.new(-v44)
    end

    local CFrames = p22.CFrames

    for v61, v62 in ipairs(Rig.Pieces) do
        v35 = v62.Role

        if v35 == "Tail" then
            v53 = v46[v62.Segment]
            v52 = v62.Rest
            CFrames[v61] = v53 * (CFrame.new(v52.Position * v32) * v52.Rotation)
        elseif v35 == "Jaw" then
            v33 = Rig.JawHinge * v32
            v53 = v45 * CFrame.new(v33) * CFrame.Angles(-v50, 0, 0) * CFrame.new(-v33)
            v52 = v62.Rest
            CFrames[v61] = v53 * (CFrame.new(v52.Position * v32) * v52.Rotation)
        elseif v35 == "Flipper" then
            Sim = v62.Hinge * v32
            v53 = v45 * CFrame.new(Sim) * CFrame.Angles(0, v62.Side * v43, v62.Side * v47) * CFrame.new(-Sim)
            v52 = v62.Rest
            CFrames[v61] = v53 * (CFrame.new(v52.Position * v32) * v52.Rotation)
        elseif v35 == "Lantern" then
            v53 = v57[v62.Key] * v45
            v52 = v62.Rest
            CFrames[v61] = v53 * (CFrame.new(v52.Position * v32) * v52.Rotation)
        else
            v51 = v62.Rest
            CFrames[v61] = v45 * (CFrame.new(v51.Position * v32) * v51.Rotation)
        end
    end

    workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    v50 = {
        Window = p23.Windows or 1,
        Eye = p23.Eyes or 1,
        Lantern = p23.Lanterns or 1
    }
    v57 = {
        Window = t5.WindowDark,
        Eye = t5.EyeDark,
        Lantern = t5.LanternDark
    }
    v45 = {
        Window = t5.WindowHot,
        Eye = t5.EyeHot,
        Lantern = t5.LanternHot
    }

    for _, v63 in ipairs({
            Rig.Windows,
            Rig.Eyes,
            Rig.LanternGlows
        }) do
        for _, v64 in ipairs(v63) do
            v46 = v50[v64.Glow]

            if not v64.LastLevel or not (math.abs(v46 - v64.LastLevel) < 0.01) then
                v64.LastLevel = v46
                v54 = v64.Part

                local Base = v64.Base
                local v69 = v57[v64.Glow]
                local v70 = v45[v64.Glow]

                if v46 < 1 then
                    v54.Color = v69:Lerp(Base, (math.max(v46, 0)))
                else
                    v54.Color = Base:Lerp(v70, (math.min(v46 - 1, 1)))
                end
            end
        end
    end

    v50 = p22.WaterY
    v57 = p23.Fade or 0
    v45 = p23.Ghost or 0

    for v72, v73 in ipairs(Rig.Pieces) do
        v52 = if v73.Neon then 0.3 else 0.62
        v51 = v45 * v52
        v55 = math.max(v57, v51)

        if p23.DepthFade then
            v43 = v50 - CFrames[v72].Position.Y

            local v74 = if v73.Glow == "Eye" then t3 else t2

            Max = (v43 - v74.Start * v32) / ((v74.End - v74.Start) * v32)
            v52 = math.clamp(Max, 0, 1)
            v55 = math.max(v55, v52)
        end

        v53 = v55 - v73.Faded

        if math.abs(v53) >= t2.Step then
            v73.Faded = v55
            v73.Part.Transparency = v55

            for _, v75 in ipairs(v73.Textures) do
                v75.Transparency = v55 * 0.4 + 0.6
            end
        elseif v55 == 1 and v73.Faded ~= 1 or v55 == 0 and v73.Faded ~= 0 then
            v73.Faded = v55
            v73.Part.Transparency = v55

            for _, v77 in ipairs(v73.Textures) do
                v77.Transparency = v55 * 0.4 + 0.6
            end
        end
    end
end

function t1.WorldPoint(p24, p25, p26) -- line: 374
    local v79 = p24.Rig.Points[p25]

    return if v79 and p24.Root then p24.Root * (v79 * (p26 or p24.ModelScale or 1)) else nil
end

function t1.SetScale(p27, p28) -- line: 384
    if not ((if p28 == 1 then 1E-04 else 0.03) > math.abs(p28 - (p27.ModelScale or 1)) / p28) then
        p27.ModelScale = p28
        p27.Model:ScaleTo(p28)
    end
end

return t1
