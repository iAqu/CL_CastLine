-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

t1.__index = t1
t1.SPINE = {
    Deg = 3.2,
    Lag = 0.6,
    HeaveDeg = 2.5,
    NodDeg = 2
}
t1.STROKE = {
    Period = 4.2
}
t1.POWER = {
    Base = 0.6,
    PerStroke = 0.4,
    Max = 1.5
}
t1.DRAG = {
    Pitch = 0.07,
    Yaw = 0.3,
    Rate = 5,
    PitchMax = 4.5,
    YawMax = 4,
    RateMax = 140,
    Tail = 1.3,
    Head = 0.05,
    HeadMax = 7,
    Jump = 400
}
t1.THRASH = {
    HeadDeg = 10,
    BodyDeg = 2,
    RollDeg = 3,
    Rate = 10
}
t1.BOB = {
    Amp = 8,
    Period = 7
}
t1.ROLL_DEG = 3.5
t1.TAIL = {
    Deg = 10,
    Lag = 0.5
}
t1.FLUKE_DEG = 18
t1.FLAP = {
    Deg = 18,
    Period = 4,
    SweepDeg = 9
}
t1.CREST = {
    Amp = 2.5,
    Period = 3
}
t1.CROWN = {
    LagDeg = 5,
    Rate = 3
}
t1.RING_RATE = { 1, -0.7, 1.3 }
t1.CORE_RATE = 0.5
t1.JAW = {
    Stiff = 110,
    Damp = 9,
    Step = 0.016666666666666666,
    QuiverDeg = 0.5,
    QuiverRate = 34
}
t1.ORB = {
    OpenDeg = 24,
    OpenSpin = 1.5,
    Push = 8,
    Float = 1.5,
    FloatRate = 1.7,
    RingLag = 0.25,
    Wobble = 0.16
}

local t2 = {
    "Tail1",
    "Tail2",
    "Tail3",
    "Fluke"
}

local function about(p1, p2) -- line: 25
    return CFrame.new(p1) * p2 * CFrame.new(-p1)
end

function t1.new(p3) -- line: 29
    -- upvalues: t1 (copy)
    local PrimaryPart = p3.PrimaryPart
    local self = setmetatable({}, t1)

    self.Model = p3
    self.Root = PrimaryPart
    self.Parts = {}
    self.Offsets = {}
    self.Frames = {}
    self.Pieces = {}
    self.Joints = {}
    self.Axes = {}
    self.Spin = { 0, 0, 0 }
    self.Core = 0
    self.Phase = 0
    self.Clock = 0
    self.CrownLag = 0
    self.LastPitch = 0
    self.JawAngle = 0
    self.JawVel = 0
    self.DragPitch = 0
    self.DragYaw = 0

    local v2 = PrimaryPart.CFrame:Inverse()

    for _, child in ipairs(p3:GetChildren()) do
        if child:IsA("Model") then
            local v3 = #self.Parts + 1

            for _, descendant in ipairs(child:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(self.Parts, descendant)
                    table.insert(self.Offsets, v2 * descendant.CFrame)
                end
            end

            self.Pieces[child.Name] = {
                v3,
                #self.Parts
            }
        end
    end

    for _, child in ipairs(PrimaryPart:GetChildren()) do
        if child:IsA("Attachment") then
            self.Joints[child.Name] = child.Position

            local v5 = tonumber(string.match(child.Name, "^VortexAxis(%d)$"))

            if v5 then
                self.Axes[v5] = child.CFrame.LookVector
            end
        end
    end

    return self
end

function t1:Place(p5, p6) -- line: 78
    local v6 = self.Pieces[p5]

    if not v6 then
        return
    end

    local Offsets, Frames = self.Offsets, self.Frames

    for i = v6[1], v6[2] do
        Frames[i] = p6 * Offsets[i]
    end
end

function t1:Mouth(p8) -- line: 90
    return (self.MouthFrame or p8) * (self.Joints.Mouth or Vector3.new(0, 0, 0))
end

function t1:Point(p10) -- line: 94
    local v7 = self.Slices and self.Slices[p10]
    local v8 = self.Joints[p10]

    if v7 and v8 then
        return v7 * v8
    end

    return self.Root.Position
end

function t1:Step(p12, p13, _, p15) -- line: 103
    -- upvalues: t1 (copy), t2 (copy)
    local Joints = self.Joints
    local v9 = p15.Swim or 1
    local SPINE, TAIL = t1.SPINE, t1.TAIL
    local v11 = math.rad(p15.Bend or 0)
    local v10 = math.rad(p15.TailLift or 0)

    self.Clock += p12
    self.Phase = (self.Phase + p12 * 6.283185307179586 / t1.STROKE.Period * (p15.Stroke or 1)) % 402.1238596594935

    local Phase = self.Phase
    local Clock = self.Clock
    local v12 = t1.POWER
    local v14
    local v15 = v9 * math.clamp(v12.Base + v12.PerStroke * (p15.Stroke or 1), 0, v12.Max)

    v12 = t1.DRAG

    local v16 = p15.Rear or 0
    local v13 = p13.LookVector
    local THRASH = math.atan2(-v13.X, -v13.Z)
    local v18, v19, v20
    local v17 = 0

    if self.LastRear and p12 > 0 and (p13.Position - self.LastSpot).Magnitude < v12.Jump then
        v19 = (v16 - self.LastRear) / p12
        v18 = -v12.RateMax
        v20 = v12.RateMax
        v14 = math.clamp(v19, v18, v20)
        v20 = (THRASH - self.LastHeading + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        v19 = math.deg(v20) / p12
        v18 = -v12.RateMax
        v20 = v12.RateMax
        v17 = math.clamp(v19, v18, v20)
    else
        v14 = 0
    end

    self.LastRear = v16
    self.LastHeading = THRASH
    self.LastSpot = p13.Position

    local v21 = math.min(v12.Rate * p12, 1)

    self.DragPitch += (v14 - self.DragPitch) * v21
    self.DragYaw += (v17 - self.DragYaw) * v21
    v17 = math.rad((math.clamp(-self.DragPitch * v12.Pitch, -v12.PitchMax, v12.PitchMax)))

    local v23 = math.rad((math.clamp(-self.DragYaw * v12.Yaw, -v12.YawMax, v12.YawMax)))

    THRASH = t1.THRASH
    v13 = p15.Thrash or 0
    v16 = v13 * math.sin(Clock * THRASH.Rate)
    v21 = t1.BOB.Amp * v9 * math.sin(6.283185307179586 * Clock / t1.BOB.Period)
    v19 = math.rad(t1.ROLL_DEG) * v9 * math.sin(6.283185307179586 * Clock / (t1.BOB.Period * 1.5)) + math.rad(p15.Roll or 0) + math.rad(THRASH.RollDeg) * v13 * math.sin(Clock * THRASH.Rate * 0.7)
    v20 = p13 * CFrame.new(0, v21, 0)

    local Spine3 = Joints.Spine3
    local v24 = CFrame.Angles
    local v25 = p15.Rear or 0

    v24 = v24(math.rad(v25), 0, v19)
    v18 = v20 * (CFrame.new(Spine3) * v24 * CFrame.new(-Spine3))
    v21 = {
        v18
    }
    self:Place("Body1", v18)

    local v26 = v18
    local v27, v28, v29, v30, v31

    for i = 2, 5 do
        v24 = (Joints["Spine" .. i - 1] + Joints["Spine" .. i]) / 2
        v27 = SPINE.Deg
        v31 = math.rad(v27) * v15
        v27 = Phase - (i - 1) * SPINE.Lag
        v25 = v31 * math.sin(v27) + v11 + v23
        v29 = THRASH.BodyDeg
        v28 = math.rad(v29) * v13
        v29 = Clock * THRASH.Rate - i * 0.9
        v30 = v25 - v28 * math.sin(v29)
        v29 = SPINE.HeaveDeg
        v28 = math.rad(v29) * v15
        v29 = Phase - (i - 1) * TAIL.Lag
        v25 = v28 * math.sin(v29) + v17
        v28 = CFrame.Angles(v25, v30, 0)
        v26 *= CFrame.new(v24) * v28 * CFrame.new(-v24)
        v21[i] = v26
        self:Place("Body" .. i, v26)
    end

    local t4 = {}
    local v32

    for v33, v34 in ipairs(t2) do
        v25 = if v33 == #t2 then t1.FLUKE_DEG else TAIL.Deg
        v29 = math.rad(v25) * v15
        v32 = v29 * math.sin(Phase - (5 + v33 - 1) * TAIL.Lag) - v10 + v17 * v12.Tail
        v31 = Joints["TailJoint" .. v33]
        v29 = CFrame.Angles(v32, (v11 + v23) * 0.5, 0)
        v26 *= CFrame.new(v31) * v29 * CFrame.new(-v31)
        t4[v33] = v26
        self:Place(v34, v26)
    end

    v17 = -math.rad(SPINE.Deg) * v15 * math.sin(Phase + SPINE.Lag) - v11 - v23
    v14 = p15.Pitch or 0
    v13 = math.rad((math.clamp(self.DragPitch * v12.Head, -v12.HeadMax, v12.HeadMax))) - math.rad(SPINE.NodDeg) * v15 * math.sin(Phase + TAIL.Lag)

    local v22 = Joints.Neck

    Spine3 = CFrame.Angles
    v24 = v14 + v13
    v25 = (p15.Yaw or 0) + v17
    v31 = THRASH.HeadDeg
    Spine3 = Spine3(v24, v25 + math.rad(v31) * v16, 0)
    v12 = v18 * (CFrame.new(v22) * Spine3 * CFrame.new(-v22))
    v17 = t1.JAW
    v22 = p15.Jaw or 0
    v20 = math.rad(v22)

    local CrownLag = math.max(1, (math.ceil(p12 / v17.Step)))

    v16 = p12 / CrownLag

    for _ = 1, CrownLag do
        self.JawVel += ((v20 - self.JawAngle) * v17.Stiff - self.JawVel * v17.Damp) * v16
        self.JawAngle += self.JawVel * v16
    end

    if self.JawAngle < 0 then
        self.JawAngle = 0
        v22 = self.JawVel
        self.JawVel = math.max(v22, 0)
    end

    THRASH = p15.Shake or 0
    v20 = math.max(self.JawAngle + math.rad(v17.QuiverDeg) * math.min(THRASH, 3) * math.sin(Clock * v17.QuiverRate), 0)
    self:Place("Head", v12)

    local v36 = math.clamp((v14 - self.LastPitch) / math.max(p12, 0.004166666666666667), -3, 3)

    self.LastPitch = v14
    v14 = t1.CROWN
    CrownLag = self.CrownLag
    Spine3 = -v36 * math.rad(v14.LagDeg) - self.CrownLag
    v30 = v14.Rate * p12
    self.CrownLag = CrownLag + Spine3 * math.min(v30, 1)
    v25 = Joints.CrownBase
    v32 = CFrame.Angles(self.CrownLag, 0, 0)
    self:Place("Crown", v12 * (CFrame.new(v25) * v32 * CFrame.new(-v25)))
    v25 = Joints.JawHinge
    v32 = CFrame.Angles(-v20, 0, 0)
    self:Place("Jaw", v12 * (CFrame.new(v25) * v32 * CFrame.new(-v25)))
    v22 = Joints.JawHinge
    Spine3 = CFrame.Angles(-v20 / 2, 0, 0)
    v17 = v12 * (CFrame.new(v22) * Spine3 * CFrame.new(-v22))
    self.MouthFrame = v17
    v14 = t1.ORB
    v24 = v14.OpenDeg
    v20 = math.clamp(v20 / math.rad(v24), 0, 1)
    v22 = p15.Spin or 0
    v13 = math.rad(v22) * (1 + v14.OpenSpin * v20)

    for i = 1, 3 do
        self.Spin[i] = (self.Spin[i] + v13 * t1.RING_RATE[i] * p12) % 6.283185307179586
        v10 = self.Axes[i] or Vector3.new(0, 0, 1)
        v11 = Clock - i * v14.RingLag
        v32 = v11 * v14.FloatRate
        v30 = math.sin(v32) * v14.Float
        v28 = v11 * v14.FloatRate * 1.3 + 1
        v25 = math.sin(v28) * v14.Float
        v32 = -v14.Push * v20
        v24 = Vector3.new(v30, v25, v32)

        local Angles = CFrame.Angles

        v32 = Clock * 0.9 + i
        v30 = math.sin(v32) * v14.Wobble
        v31 = Clock * 0.7 + i * 2
        Angles = Angles(v30, 0, math.cos(v31) * v14.Wobble)
        v32 = "VortexRing" .. i
        v28 = v17 * CFrame.new(v24)
        v29 = Joints.Mouth
        v27 = Angles * CFrame.fromAxisAngle(v10, self.Spin[i])
        self:Place(v32, v28 * (CFrame.new(v29) * v27 * CFrame.new(-v29)))
    end

    self.Core = (self.Core + v13 * t1.CORE_RATE * p12) % 6.283185307179586

    if THRASH > 0 then
        Spine3 = Clock * 71
        v22 = math.sin(Spine3)
        v24 = Clock * 83 + 1
        Spine3 = math.sin(v24)
        v30 = Clock * 97 + 2
        v24 = math.sin(v30)
        v13 = Vector3.new(v22, Spine3, v24) * THRASH
    else
        v13 = Vector3.new(0, 0, 0)
    end

    v20 = Vector3.new(math.sin(Clock * v14.FloatRate) * v14.Float, math.sin(Clock * v14.FloatRate * 1.3 + 1) * v14.Float, -v14.Push * v20)
    v30 = v17 * CFrame.new(v13 + v20)
    v32 = Joints.Mouth
    v28 = CFrame.Angles(self.Core * 0.6, self.Core, 0)
    self:Place("VortexCore", v30 * (CFrame.new(v32) * v28 * CFrame.new(-v32)))
    v22 = math.rad(t1.FLAP.Deg) * v9
    v24 = 6.283185307179586 * Clock / t1.FLAP.Period + 3.141592653589793
    v17 = v22 * math.sin(v24) + math.rad(p15.Flap or 0)
    v14 = math.rad(t1.FLAP.SweepDeg) * v15 * math.sin(Phase)
    v30 = v21[2]
    v32 = Joints.FlipperHingeL
    v28 = CFrame.Angles(0, v14, -v17)
    self:Place("FlipperL", v30 * (CFrame.new(v32) * v28 * CFrame.new(-v32)))
    v30 = v21[2]
    v32 = Joints.FlipperHingeR
    v28 = CFrame.Angles(0, -v14, v17)
    self:Place("FlipperR", v30 * (CFrame.new(v32) * v28 * CFrame.new(-v32)))

    for i = 1, 5 do
        v24 = t1.CREST.Amp * v9
        v25 = 6.283185307179586 * Clock / t1.CREST.Period + i
        v17 = v24 * math.sin(v25)
        self:Place("Crest" .. i, v21[i] * CFrame.new(0, v17, 0))
    end

    self.Slices = {
        Neck = v12,
        Blowhole = v18,
        Spine1 = v18,
        Spine3 = v21[3],
        Spine5 = v21[5],
        TailJoint2 = t4[2],
        TailJoint4 = t4[4],
        FlipperHingeL = v21[2],
        FlipperHingeR = v21[2]
    }
    workspace:BulkMoveTo(self.Parts, self.Frames, Enum.BulkMoveMode.FireCFrameChanged)
end

return t1
