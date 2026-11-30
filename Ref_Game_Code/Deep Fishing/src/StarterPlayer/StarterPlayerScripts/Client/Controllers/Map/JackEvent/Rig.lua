-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    Start = 60,
    End = 280,
    Step = 0.04
}
local t3 = {
    Start = 2,
    End = 22
}
local _ = {
    Gain = 70,
    Max = 0.4188790204786391,
    Delta = 3,
    Span = 5
}
local _ = {
    Amp = 7,
    Waves = 0.8,
    HeadCounter = 0.35
}
local _ = {
    Base = -0.12,
    PerSegment = 0.055
}
local _ = {
    Stiff = 55,
    Damp = 9,
    MaxShare = 0.45
}
local _ = {
    Stiff = 26,
    Damp = 4.2,
    Inertia = 0.004545454545454545,
    Max = 1.2217304763960306,
    Vel = 14,
    Accel = 6,
    AccelMax = 700
}
local t4 = {
    LureOff = Color3.fromRGB(46, 22, 6),
    LureHot = Color3.fromRGB(255, 236, 170),
    EyeOff = Color3.fromRGB(8, 40, 14),
    EyeHot = Color3.fromRGB(150, 255, 70)
}

local function unitOr(p1, p2) -- line: 47
    if p1.Magnitude > 1E-05 then
        return p1.Unit
    end

    return p2
end

local function frameFrom(p3, p4, p5) -- line: 52
    local v1 = p4:Cross((Vector3.new(0, 1, 0)))

    if v1.Magnitude < 0.001 then
        v1 = Vector3.new(1, 0, 0)
    end

    local Unit = v1.Unit
    local Unit2 = Unit:Cross(p4).Unit

    return CFrame.fromMatrix(p3, Unit, Unit2, -p4) * CFrame.Angles(0, 0, p5)
end

t1.FrameFrom = frameFrom

function t1.FrameAt(p6, p7, p8) -- line: 64
    -- upvalues: frameFrom (copy)
    local v2 = p6(p7 - p8)
    local v3 = p6(p7)
    local v4 = p6(p7 + p8) - v2
    local v5 = if v4.Magnitude > 1E-05 then v4.Unit else Vector3.new(0, 0, -1)
    local v6 = p8 * 5
    local v7 = (v3 - p6(p7 - v6)) * Vector3.new(1, 0, 1)
    local v8 = (p6(p7 + v6) - v3) * Vector3.new(1, 0, 1)

    if not (v7.Magnitude > 0.001) or not (v8.Magnitude > 0.001) then
        local v9 = 0

        return (frameFrom(v3, v5, v9))
    end

    return (frameFrom(v3, v5, (math.clamp(math.atan2(v7.Z * v8.X - v7.X * v8.Z, (v7:Dot(v8))) / v6 * 70, -0.4188790204786391, 0.4188790204786391))))
end

local function segmentFrame(p9, p10) -- line: 79
    local v13 = Vector3.new(1, 0, 0) - p10 * p10:Dot((Vector3.new(1, 0, 0)))
    local v14 = if v13.Magnitude > 1E-05 then v13.Unit else Vector3.new(1, 0, 0)
    local v15 = -p10

    return CFrame.fromMatrix(p9, v14, v15:Cross(v14), v15)
end

local function scaled(p11, p12) -- line: 86
    return CFrame.new(p11.Position * p12) * p11.Rotation
end

local function fromTo(p13, p14) -- line: 90
    local v16 = p13:Cross(p14)
    local v18 = math.clamp(p13:Dot(p14), -1, 1)

    if v16.Magnitude < 1E-06 then
        return CFrame.identity
    end

    return CFrame.fromAxisAngle(v16.Unit, (math.acos(v18)))
end

function t1.Build(p15) -- line: 99
    local PrimaryPart = p15.PrimaryPart
    local v19 = PrimaryPart.CFrame:Inverse()

    local function attachment(p16) -- line: 102
        -- upvalues: PrimaryPart (copy)
        local v20 = PrimaryPart:FindFirstChild(p16)

        assert(v20 and v20:IsA("Attachment"), "jack_rig_missing_attachment: " .. p16)

        return v20.Position
    end

    local Slice01 = PrimaryPart:FindFirstChild("Slice01")

    assert(Slice01 and Slice01:IsA("Attachment"), "jack_rig_missing_attachment: Slice01")

    local Slice01Position = Slice01.Position
    local t5 = {
        Model = p15,
        Parts = {},
        Pieces = {},
        RefY = Slice01Position.Y,
        RefZ = Slice01Position.Z,
        Length = PrimaryPart.Size.Z
    }
    local JawHinge = PrimaryPart:FindFirstChild("JawHinge")

    assert(JawHinge and JawHinge:IsA("Attachment"), "jack_rig_missing_attachment: JawHinge")
    t5.JawHinge = JawHinge.Position

    local t6 = {}
    local PecHingeL = PrimaryPart:FindFirstChild("PecHingeL")

    assert(PecHingeL and PecHingeL:IsA("Attachment"), "jack_rig_missing_attachment: PecHingeL")
    t6.L = PecHingeL.Position

    local PecHingeR = PrimaryPart:FindFirstChild("PecHingeR")

    assert(PecHingeR and PecHingeR:IsA("Attachment"), "jack_rig_missing_attachment: PecHingeR")
    t6.R = PecHingeR.Position
    t5.PecHinge = t6

    local t7 = {}
    local HornHingeL = PrimaryPart:FindFirstChild("HornHingeL")

    assert(HornHingeL and HornHingeL:IsA("Attachment"), "jack_rig_missing_attachment: HornHingeL")
    t7.L = HornHingeL.Position

    local HornHingeR = PrimaryPart:FindFirstChild("HornHingeR")

    assert(HornHingeR and HornHingeR:IsA("Attachment"), "jack_rig_missing_attachment: HornHingeR")
    t7.R = HornHingeR.Position
    t5.HornHinge = t7
    t5.Slices = {}
    t5.Nodes = {}
    t5.Rest = {}

    local Center = PrimaryPart:FindFirstChild("Center")

    assert(Center and Center:IsA("Attachment"), "jack_rig_missing_attachment: Center")
    t5.Center = Center.Position

    for i = 1, 9 do
        local Slices = t5.Slices
        local v30 = string.format("Slice%02d", i)
        local v31 = PrimaryPart:FindFirstChild(v30)

        assert(v31 and v31:IsA("Attachment"), "jack_rig_missing_attachment: " .. v30)
        Slices[i] = v31.Position
    end

    for i = 0, 10 do
        local Nodes = t5.Nodes
        local v34 = string.format("StalkNode%02d", i)
        local v35 = PrimaryPart:FindFirstChild(v34)

        assert(v35 and v35:IsA("Attachment"), "jack_rig_missing_attachment: " .. v34)
        Nodes[i] = v35.Position
    end

    t5.TailZ = t5.Slices[9].Z + 7
    t5.Stalk = {}

    for i = 1, 10 do
        local v38 = t5.Nodes[i - 1]
        local v39 = t5.Nodes[i]
        local Unit = (v39 - v38).Unit

        t5.Stalk[i] = {
            Length = (v39 - v38).Magnitude,
            Pitch = math.atan2(-Unit.Z, Unit.Y)
        }
    end

    for _, child in ipairs(p15:GetChildren()) do
        if child:IsA("BasePart") and child ~= PrimaryPart then
            child.Anchored = true
            child.CanCollide = false
            child.CanQuery = false
            child.CanTouch = false

            local v41 = v19 * child.CFrame
            local t9 = {
                Faded = 0,
                Part = child,
                Rest = v41,
                Name = child.Name,
                Textures = {}
            }

            for _, child in ipairs(child:GetChildren()) do
                if child:IsA("Texture") then
                    table.insert(t9.Textures, child)
                end
            end

            local Name = child.Name
            local v42 = string.match(Name, "^Body(%d+)$")
            local v43 = string.match(Name, "^Stalk(%d+)$")

            if v42 then
                t9.Role = "Slice"
                t9.Z = t5.Slices[tonumber(v42)].Z
            elseif v43 then
                local v44 = tonumber(v43)

                t9.Role = "Stalk"
                t9.Index = v44

                local v45 = t5.Nodes[v44 - 1]
                local v46 = t5.Nodes[v44]
                local v47 = (v45 + v46) / 2
                local Unit = (v46 - v45).Unit
                local v48 = Vector3.new(1, 0, 0) - Unit * Unit:Dot((Vector3.new(1, 0, 0)))
                local v49 = if v48.Magnitude > 1E-05 then v48.Unit else Vector3.new(1, 0, 0)
                local v50 = -Unit

                t9.Offset = CFrame.fromMatrix(v47, v49, v50:Cross(v49), v50):Inverse() * v41
                t5.Stalk[v44].Piece = t9
            elseif Name == "Tail" then
                t9.Role = "Tail"
                t9.Z = t5.TailZ
            elseif Name == "PecFinL" or Name == "PecFinR" then
                t9.Role = "Pec"
                t9.Side = Name == "PecFinL" and -1 or 1
                t9.Hinge = t5.PecHinge[Name == "PecFinL" and "L" or "R"]
                t9.Z = t9.Hinge.Z
            elseif Name == "Jaw" then
                t9.Role = "Jaw"
            elseif Name == "HornL" or Name == "HornR" then
                t9.Role = "Horn"
                t9.Side = Name == "HornL" and -1 or 1
                t9.Hinge = t5.HornHinge[Name == "HornL" and "L" or "R"]
            elseif Name == "BrowL" or Name == "BrowR" then
                t9.Role = "Brow"
                t9.Side = Name == "BrowL" and -1 or 1
            elseif Name == "EyeL" or Name == "EyeR" then
                t9.Role = "Eye"
                t9.Glow = true
                t5.Eyes = t5.Eyes or {}
                table.insert(t5.Eyes, t9)
            elseif Name == "Lure" or Name == "LureGlow" then
                t9.Role = "Lure"

                if Name == "LureGlow" then
                    t9.Glow = true
                    t5.LureGlow = t9
                else
                    t5.Lure = t9
                end
            else
                t9.Role = "Head"
            end

            table.insert(t5.Pieces, t9)
            table.insert(t5.Parts, child)
        end
    end

    t5.Count = #t5.Parts
    t5.EyeBase = t5.Eyes and t5.Eyes[1].Part.Color or Color3.fromRGB(31, 128, 29)
    t5.LureBase = t5.LureGlow and t5.LureGlow.Part.Color or Color3.fromRGB(160, 95, 53)
    t5.Hang = (t5.Lure.Rest.Position - t5.Nodes[10]).Unit
    t5.HangLength = (t5.Lure.Rest.Position - t5.Nodes[10]).Magnitude
    PrimaryPart:Destroy()

    return t5
end

local function layStalk(p17, p18, p19, p20, p21) -- line: 219
    local t10 = {
        [0] = p17.Nodes[0]
    }
    local t11 = {}

    for i = 1, 10 do
        local v51 = p17.Stalk[i]
        local v52 = v51.Pitch + (-0.12 + 0.055 * i - v51.Pitch) * p18
        local v53 = if p19 then 0 + p19[i] else 0

        if p20 then
            v52 += p20[i]
        end

        if p21 then
            v53 += p21[i]
        end

        local v57 = Vector3.new(math.sin(v52) * math.sin(v53), math.cos(v52), -math.sin(v52) * math.cos(v53))

        t11[i] = v57
        t10[i] = t10[i - 1] + v57 * v51.Length
    end

    return t10, t11
end

t1.LayStalk = layStalk

function t1.NewSim() -- line: 244
    return {
        Tip = nil,
        TipVel = Vector3.new(0, 0, 0),
        Hang = nil,
        HangVel = Vector3.new(0, 0, 0),
        LastTip = nil,
        LastTipVel = nil,
        Periscope = 0
    }
end

function t1.LureHeight(p22, p23, p24, p25) -- line: 249
    -- upvalues: layStalk (copy)
    return (p23 * (layStalk(p22, p25)[10] * p24)).Y - p22.HangLength * p24
end

function t1.Pose(p26, p27) -- line: 262
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy), layStalk (copy)
    local Rig, Sim = p26.Rig, p26.Sim
    local v58 = p27.Scale or 1
    local v59 = p27.Clock or 0
    local v61 = math.max(p27.Dt or 0.016666666666666666, 0.001)
    local v63 = Vector3.new(0, p27.Lift or 0, 0)

    local function v64(p28) -- line: 269
        -- upvalues: p27 (copy), v63 (copy)
        return p27.Point(p28) + v63
    end

    local v66 = math.max(3 * v58, 0.5)
    local v67 = p27.Wave or 1
    local v68 = p27.Beat or 0.6
    local v69 = p27.Phase or v59 * v68 * 3.141592653589793 * 2

    local function sway(p29) -- line: 280
        -- upvalues: v58 (copy), v67 (copy), v69 (copy)
        local v71 = math.clamp(p29 / 90, 0, 1.4)
        local v72 = v71 * 0.85 * v71 + 0.15
        local v73 = v69 - 5.026548245743669 * v71
        local v74 = 7 * v67 * v58

        return v74 * v72 * math.sin(v73), (math.atan(v74 * (v71 * 1.7 / 90 * math.sin(v73) - v72 * math.cos(v73) * 0.8 * 3.141592653589793 * 2 / 90) / v58))
    end

    local v77 = t1.FrameAt(v64, p27.Arc, v66)
    local v78 = -0.35 * v67 * math.sin(v69) * 0.1

    v78 = v77 * CFrame.Angles(p27.HeadPitch or 0, (p27.HeadYaw or 0) + v78, p27.HeadRoll or 0) * CFrame.new(0, -Rig.RefY * v58, -Rig.RefZ * v58)
    p26.Root = v78

    local function bodyFrame(p30) -- line: 296
        -- upvalues: p27 (copy), Rig (copy), v58 (copy), v64 (copy), v66 (copy), sway (copy), t1 (copy)
        local v79 = p30 - Rig.RefZ
        local v80 = t1.FrameAt(v64, p27.Arc - v79 * v58, v66)
        local v81, v82 = sway(v79)

        return v80 * CFrame.new(v81, 0, 0) * CFrame.Angles(0, v82, 0) * CFrame.new(0, -Rig.RefY * v58, -p30 * v58)
    end

    local v83 = p27.Periscope or 0
    local v84, v85, v86

    if p27.LureLift then
        v84 = (v78 * (layStalk(Rig, 0)[10] * v58)).Y - Rig.HangLength * v58
        v85 = (v78 * (layStalk(Rig, 1)[10] * v58)).Y - Rig.HangLength * v58
        v86 = v85 - v84

        if math.abs(v86) > 0.001 then
            v86 = (p27.LureLift - v84) / (v85 - v84)
            v83 = math.clamp(v86, 0, 1)
        else
            v83 = 0
        end
    end

    Sim.Periscope = Sim.Periscope + (v83 - Sim.Periscope) * (1 - math.exp(-(p27.PeriscopeRate or 4) * v61))
    v83 = Sim.Periscope
    v84 = table.create(10, 0)
    v85 = p27.LureSway or 0.06

    local v89

    for i = 1, 10 do
        v89 = v59 * 1.7 - i * 0.32
        v84[i] = v85 * math.sin(v89) * (i / 10)
    end

    v85 = layStalk(Rig, v83, v84)

    local v87 = v78 * (v85[10] * v58)

    if not Sim.Tip then
        Sim.Tip = v87
        Sim.TipVel = Vector3.new(0, 0, 0)
    end

    Sim.TipVel += ((v87 - Sim.Tip) * 55 - Sim.TipVel * 9) * v61
    Sim.Tip += Sim.TipVel * v61
    v86 = (v85[10] - v85[0]).Magnitude

    local v90 = v78:VectorToObjectSpace(Sim.Tip - v87) / v58

    if v90.Magnitude > v86 * 0.45 then
        v90 = v90.Unit * v86 * 0.45
        Sim.Tip = v87 + v78:VectorToWorldSpace(v90 * v58)
    end

    v87 = v85[10] - v85[0]

    local v91 = v87.Z

    v89 = -v87.Y

    local v88 = Vector3.new(0, v91, v89)

    v85 = if v88.Magnitude > 1E-05 then v88.Unit else Vector3.new(0, 0, -1)
    v87 = v90:Dot(v85) / math.max(v86, 1)
    v88 = math.atan2(v90.X, (math.max(v86, 1)))
    v91 = table.create(10, 0)

    local CFrames = table.create(10, 0)

    v90 = 0

    for i = 1, 10 do
        v90 += i / 55
        v91[i] = v87 * v90
        CFrames[i] = v88 * v90
    end

    v91, v89 = layStalk(Rig, v83, v84, v91, CFrames)
    CFrames = v78 * (v91[10] * v58)
    p26.StalkWater = nil
    v88 = v78 * (v91[0] * v58)

    for i = 1, 10 do
        v90 = v78 * (v91[i] * v58)

        if v90.Y < p26.WaterY ~= (v88.Y < p26.WaterY) then
            p26.StalkWater = v88:Lerp(v90, (p26.WaterY - v88.Y) / (v90.Y - v88.Y))
            break
        end

        v88 = v90
    end

    v88 = if Sim.LastTip then (CFrames - Sim.LastTip) / v61 else Vector3.new(0, 0, 0)

    local v92 = Sim.LastTipVel or v88

    v92 = v92:Lerp(v88, 1 - math.exp(-14 * v61))
    v88 = if Sim.LastTipVel then (v92 - Sim.LastTipVel) / v61 else Vector3.new(0, 0, 0)

    local v94 = Sim.TipAccel or Vector3.new(0, 0, 0)
    local v93 = -6 * v61

    v94 = v94:Lerp(v88, 1 - math.exp(v93))

    if v94.Magnitude > 700 then
        v94 = v94.Unit * 700
    end

    Sim.LastTip = CFrames
    Sim.LastTipVel = v92
    Sim.TipAccel = v94
    v92 = Vector3.new(0, -1, 0) - v94 * 0.004545454545454545
    v86 = if v92.Magnitude > 1E-05 then v92.Unit else Vector3.new(0, -1, 0)

    if not Sim.Hang then
        Sim.Hang = v86
        Sim.HangVel = Vector3.new(0, 0, 0)
    end

    Sim.HangVel += ((v86 - Sim.Hang) * 26 - Sim.HangVel * 4.2) * v61
    v92 = Sim.Hang + Sim.HangVel * v61

    if v92.Magnitude > 1E-05 then
        v86 = v92.Unit
    end

    local v95 = v86:Dot((Vector3.new(0, -1, 0)))

    v92 = math.acos((math.clamp(v95, -1, 1)))

    if v92 > 1.2217304763960306 then
        v92 = (Vector3.new(0, -1, 0)):Lerp(v86, 1.2217304763960306 / v92)
        v86 = if v92.Magnitude > 1E-05 then v92.Unit else Vector3.new(0, -1, 0)
    end

    Sim.Hang = v86
    v92 = v78:VectorToWorldSpace(Rig.Hang)
    v87 = p27.LureTwist or 0

    local v97

    if p27.Look then
        v85 = v78.LookVector * Vector3.new(1, 0, 1)
        v84 = (p27.Look - CFrames) * Vector3.new(1, 0, 1)

        if v85.Magnitude > 0.001 and v84.Magnitude > 0.001 then
            v95 = v85.Unit:Cross(v84.Unit).Y
            v97 = v85.Unit:Dot(v84.Unit)
            v87 += math.atan2(v95, v97) * (p27.LookWeight or 1)
        end
    end

    v94 = CFrame.fromAxisAngle(v86, v87)
    v97 = v92:Cross(v86)

    local v99 = math.clamp(v92:Dot(v86), -1, 1)
    local v96 = if v97.Magnitude < 1E-06 then CFrame.identity else CFrame.fromAxisAngle(v97.Unit, (math.acos(v99)))

    v83 = v94 * v96
    v88 = v78 * (Rig.Nodes[10] * v58)
    v87 = CFrame.new(CFrames) * v83 * CFrame.new(-CFrames) * CFrame.new(CFrames - v88)
    p26.LureWorld = CFrames + v86 * Rig.HangLength * v58
    CFrames = p26.CFrames
    v88 = p27.Jaw or 0
    v86 = (p27.Brow or 0) * 0.35
    v83 = p27.Fin or 1
    v92 = p27.FinPhase or v59 * (v68 * 0.8 + 0.35) * 3.141592653589793 * 2
    v68 = v83 * (math.sin(v92) * 0.22 + 0.18)
    v96 = (p27.TailKick or 0) + 0.32 * v67 * math.sin(v69 - 1.9)
    v95 = math.sin(v59 * 1.3) * 0.04

    local v101, v102, v103

    for v104, v105 in ipairs(Rig.Pieces) do
        v59 = v105.Role

        if v59 == "Slice" then
            v101 = bodyFrame(v105.Z)
            v103 = v105.Rest
            CFrames[v104] = v101 * (CFrame.new(v103.Position * v58) * v103.Rotation)
        elseif v59 == "Tail" then
            v101 = v105.Z - Rig.RefZ
            v102 = t1.FrameAt(v64, p27.Arc - v101 * v58, v66)

            local v106

            v103, v106 = sway(v101)

            local v107 = v102 * CFrame.new(v103, 0, 0) * CFrame.Angles(0, v106 + v96, 0) * CFrame.new(0, -Rig.RefY * v58, -v105.Z * v58)
            local Rest = v105.Rest

            CFrames[v104] = v107 * (CFrame.new(Rest.Position * v58) * Rest.Rotation)
        elseif v59 == "Pec" then
            v101 = v105.Hinge * v58
            v102 = bodyFrame(v105.Z) * CFrame.new(v101) * CFrame.Angles(0, v105.Side * 0.12 * v83 * math.cos(v92), v105.Side * v68) * CFrame.new(-v101)

            local Rest = v105.Rest

            CFrames[v104] = v102 * (CFrame.new(Rest.Position * v58) * Rest.Rotation)
        elseif v59 == "Jaw" then
            v101 = Rig.JawHinge * v58
            v102 = v78 * CFrame.new(v101) * CFrame.Angles(-v88, 0, 0) * CFrame.new(-v101)

            local Rest = v105.Rest

            CFrames[v104] = v102 * (CFrame.new(Rest.Position * v58) * Rest.Rotation)
        elseif v59 == "Horn" then
            v101 = v105.Hinge * v58
            v102 = v78 * CFrame.new(v101) * CFrame.Angles(v95, 0, v105.Side * v95 * 0.7) * CFrame.new(-v101)

            local Rest = v105.Rest

            CFrames[v104] = v102 * (CFrame.new(Rest.Position * v58) * Rest.Rotation)
        elseif v59 == "Brow" then
            v101 = v105.Rest.Position * v58
            CFrames[v104] = v78 * CFrame.new(v101) * CFrame.Angles(-v86, 0, 0) * v105.Rest.Rotation
        elseif v59 == "Stalk" then
            v101 = v105.Index
            v103 = (v91[v101 - 1] + v91[v101]) / 2

            local v108 = v89[v101]
            local v109 = Vector3.new(1, 0, 0) - v108 * v108:Dot((Vector3.new(1, 0, 0)))
            local v110 = if v109.Magnitude > 1E-05 then v109.Unit else Vector3.new(1, 0, 0)

            v109 = -v108
            v108 = CFrame.fromMatrix(v103, v110, v109:Cross(v110), v109) * v105.Offset
            CFrames[v104] = v78 * (CFrame.new(v108.Position * v58) * v108.Rotation)
        elseif v59 == "Lure" then
            v101 = v87 * v78
            v103 = v105.Rest
            CFrames[v104] = v101 * (CFrame.new(v103.Position * v58) * v103.Rotation)
        else
            v102 = v105.Rest
            CFrames[v104] = v78 * (CFrame.new(v102.Position * v58) * v102.Rotation)
        end
    end

    workspace:BulkMoveTo(Rig.Parts, CFrames, Enum.BulkMoveMode.FireCFrameChanged)
    v95 = p27.LureGlow or 1

    local FireCFrameChanged

    if Rig.LureGlow then
        local v111

        if v95 < 1 then
            v111 = t4.LureOff:Lerp(Rig.LureBase, v95)
        else
            v97 = Rig.LureBase
            v93 = t4.LureHot
            FireCFrameChanged = v95 - 1
            v111 = v97:Lerp(v93, (math.min(FireCFrameChanged, 1)))
        end

        if v111 ~= p26.LastLureColor then
            Rig.LureGlow.Part.Color = v111
            p26.LastLureColor = v111
        end
    end

    v95 = p27.Eyes or 1

    if v95 < 1 then
        v92 = t4.EyeOff:Lerp(Rig.EyeBase, v95)
    else
        v97 = Rig.EyeBase
        v93 = t4.EyeHot
        FireCFrameChanged = v95 - 1
        v92 = v97:Lerp(v93, (math.min(FireCFrameChanged, 1)))
    end

    if v92 ~= p26.LastEyeColor and Rig.Eyes then
        for _, v112 in ipairs(Rig.Eyes) do
            v112.Part.Color = v92
        end

        p26.LastEyeColor = v92
    end

    v95 = p26.WaterY
    v92 = p27.Fade or 0

    for v113, v114 in ipairs(Rig.Pieces) do
        if p27.DepthFade then
            v91 = v95 - CFrames[v113].Position.Y
            v88 = if v114.Role == "Eye" then t3 else t2
            v103 = (v91 - v88.Start * v58) / ((v88.End - v88.Start) * v58)
            v102 = math.clamp(v103, 0, 1)
            v89 = math.max(v92, v102)
        else
            v89 = v92
        end

        v86 = v114.Role

        local v115

        if v86 == "Lure" or v86 == "Stalk" then
            v102 = p27.FadeLure or 0
            v115 = math.max(v89, v102)

            if v86 == "Lure" and p27.LureShown then
                v102 = 1 - p27.LureShown
                v115 = math.min(v115, v102)
            end
        else
            v102 = if v86 == "Eye" then p27.FadeEyes or 0 else p27.FadeBody or 0
            v115 = math.max(v89, v102)
        end

        v101 = v115 - v114.Faded

        if math.abs(v101) >= t2.Step then
            v114.Faded = v115
            v114.Part.Transparency = v115

            for _, v116 in ipairs(v114.Textures) do
                v116.Transparency = 0.6 + 0.4 * v115
            end
        elseif v115 == 1 and v114.Faded ~= 1 or v115 == 0 and v114.Faded ~= 0 then
            v114.Faded = v115
            v114.Part.Transparency = v115

            for _, v118 in ipairs(v114.Textures) do
                v118.Transparency = 0.6 + 0.4 * v115
            end
        end
    end
end

function t1.SetScale(p31, p32) -- line: 489
    if not ((if p32 == 1 then 1E-04 else 0.03) > math.abs(p32 - (p31.ModelScale or 1)) / p32) then
        p31.ModelScale = p32
        p31.Model:ScaleTo(p32)
    end
end

return t1
