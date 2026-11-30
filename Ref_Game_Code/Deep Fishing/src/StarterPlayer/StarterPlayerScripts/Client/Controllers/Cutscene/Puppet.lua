-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {}

t1.__index = t1

local t2 = {
    Root = "LowerTorso",
    Waist = "UpperTorso",
    Neck = "Head",
    LeftShoulder = "LeftUpperArm",
    LeftElbow = "LeftLowerArm",
    LeftWrist = "LeftHand",
    RightShoulder = "RightUpperArm",
    RightElbow = "RightLowerArm",
    RightWrist = "RightHand",
    LeftHip = "LeftUpperLeg",
    LeftKnee = "LeftLowerLeg",
    LeftAnkle = "LeftFoot",
    RightHip = "RightUpperLeg",
    RightKnee = "RightLowerLeg",
    RightAnkle = "RightFoot"
}
local t3 = {
    Root = 0,
    Waist = 0.035,
    Neck = 0.09,
    LeftShoulder = 0.06,
    RightShoulder = 0.05,
    LeftElbow = 0.1,
    RightElbow = 0.09,
    LeftWrist = 0.14,
    RightWrist = 0.13,
    LeftHip = 0.02,
    RightHip = 0.03,
    LeftKnee = 0.05,
    RightKnee = 0.06,
    LeftAnkle = 0.08,
    RightAnkle = 0.09
}
local t4 = {
    Root = 0.8,
    Waist = 0.9,
    Neck = 1.25,
    LeftShoulder = 1,
    RightShoulder = 1,
    LeftElbow = 1.15,
    RightElbow = 1.15,
    LeftWrist = 1.3,
    RightWrist = 1.3,
    LeftHip = 0.9,
    RightHip = 0.9,
    LeftKnee = 1,
    RightKnee = 1,
    LeftAnkle = 1.1,
    RightAnkle = 1.1
}

local function skewedBreath(p1) -- line: 97
    local v1 = p1 % 1

    if v1 < 0.4 then
        return -math.cos(v1 / 0.4 * 3.141592653589793)
    end

    return (math.cos((v1 - 0.4) / 0.6 * 3.141592653589793))
end

local function spring(p2, p3, p4, p5) -- line: 105
    local v4 = 6.283185307179586 * p4

    p2.v += (v4 * v4 * (p3 - p2.x) - 2 * v4 * p2.v) * p5
    p2.x += p2.v * p5
end

local function channels(p6) -- line: 111
    return {
        (p6[1] or 0) * 0.017453292519943295,
        (p6[2] or 0) * 0.017453292519943295,
        (p6[3] or 0) * 0.017453292519943295,
        p6[4] or 0,
        p6[5] or 0,
        p6[6] or 0
    }
end

function t1.new(p7, p8) -- line: 122
    -- upvalues: RunService (copy), t1 (copy), t2 (copy)
    p8 = p8 or {}

    local self = setmetatable({}, t1)

    self.Model = p7
    self.Mode = p8.Mode or "Own"
    self.Speed = p8.Speed
    self.Root = p7:FindFirstChild("HumanoidRootPart")
    self.Head = p7:FindFirstChild("Head")
    self.Joints = {}
    self.State = {}

    for v7, v8 in pairs(t2) do
        local v9 = p8.Joints and p8.Joints[v7]

        if not p8.Joints then
            local v10 = p7:FindFirstChild(v8)

            v9 = v10 and v10:FindFirstChild(v7)
        end

        if v9 and (v9:IsA("Motor6D") or v9:IsA("AnimationConstraint")) then
            self.Joints[v7] = v9
            self.State[v7] = {
                Hz = 2,
                Zeta = 1,
                X = {
                    0, 0, 0, 0, 0, 0
                },
                V = {
                    0, 0, 0, 0, 0, 0
                },
                Goal = {
                    0, 0, 0, 0, 0, 0
                }
            }
        end
    end

    self.Animated = {}
    self.Written = {}
    self.Holds = {}
    self.Layers = {}
    self.Clock = 0
    self.Seed = math.random() * 100
    self.Intensity = 1
    self.IntensityTarget = 1
    self.BreathPhase = math.random()
    self.BreathPeriod = 4
    self.BreathAmp = 1

    local t7 = {
        x = 0,
        v = 0
    }

    self.NeckYaw = {
        x = 0,
        v = 0
    }
    self.NeckPitch = t7
    self.WaistYaw = {
        x = 0,
        v = 0
    }
    self.Connection = RunService.PreSimulation:Connect(function(p9) -- line: 162
        -- upvalues: self (copy)
        local v11 = if self.Speed then self.Speed() else 1

        self:Step(math.min(p9, 0.03333333333333333) * v11)
        self:Write()
    end)

    return self
end

function t1:Key(p11, p12, p13) -- line: 172
    -- upvalues: t3 (copy), t4 (copy), channels (copy)
    p13 = p13 or {}

    local v13 = p13.Zeta or 0.8
    local v14 = 4.7 / math.max(p12, 0.03) / 6.283185307179586

    for v15, v16 in pairs(p11) do
        local v17 = self.State[v15]

        if v17 then
            local v18 = if p13.NoLag then 0 else p13.Lag and p13.Lag[v15] or t3[v15] or 0

            v17.Pending = {
                Goal = channels(v16),
                Hz = v14 * (t4[v15] or 1),
                Zeta = v13,
                At = self.Clock + v18 + (p13.Delay or 0)
            }
        end
    end
end

function t1:Set(p15) -- line: 191
    -- upvalues: channels (copy)
    for v19, v20 in pairs(p15) do
        local v21 = self.State[v19]

        if v21 then
            local v22 = channels(v20)

            v21.Goal = v22
            v21.X = table.clone(v22)
            v21.V = { 0, 0, 0, 0, 0, 0 }
            v21.Pending = nil
        end
    end
end

function t1:Kick(p17, p18) -- line: 206
    -- upvalues: channels (copy)
    local v23 = self.State[p17]

    if not v23 then
        return
    end

    local v24 = channels(p18)

    v23.V[1] += v24[1]
    v23.V[2] += v24[2]
    v23.V[3] += v24[3]
    v23.V[4] += v24[4]
    v23.V[5] += v24[5]
    v23.V[6] += v24[6]
end

function t1:Hold(p20, p21, p22) -- line: 221
    -- upvalues: t3 (copy), channels (copy)
    for v25, v26 in pairs(p20) do
        if self.Joints[v25] then
            local v27 = channels(v26)
            local v28 = self.Holds[v25] or {
                W = 0
            }

            v28.Target = CFrame.new(v27[4], v27[5], v27[6]) * CFrame.fromEulerAnglesYXZ(v27[1], v27[2], v27[3])
            v28.From = v28.W
            v28.Goal = p21
            v28.Start = self.Clock + (t3[v25] or 0)
            v28.Time = math.max(p22, 0.01)
            self.Holds[v25] = v28
        end
    end
end

function t1:Layer(p24, p25) -- line: 237
    self.Layers[p24] = p25
end

function t1:LookAt(p27) -- line: 241
    self.Target = p27
end

function t1:SetIntensity(p29) -- line: 246
    self.IntensityTarget = p29
end

function t1:Breathe(p31, p32, p33) -- line: 250
    self.BreathPeriod = p31
    self.BreathAmp = p32
    self.BreathUntil = self.Clock + p31 * p33
end

function t1:Settle() -- line: 257
    self.SnapLook = true
end

function t1:LookAngles() -- line: 261
    local Target = self.Target

    if not (Target and self.Root and self.Head) then
        return 0, 0
    end

    local v29 = if typeof(Target) == "Vector3" then Target elseif typeof(Target) == "Instance" then Target.Position else nil

    if not v29 then
        return 0, 0
    end

    local v30 = self.Root.CFrame:VectorToObjectSpace(v29 - self.Head.Position)

    return math.atan2(-v30.X, -v30.Z), (math.atan2(v30.Y, (math.sqrt(v30.X * v30.X + v30.Z * v30.Z))))
end

function t1:Step(p37) -- line: 274
    if p37 <= 0 then
        return
    end

    self.Clock += p37

    for _, v36 in pairs(self.State) do
        local Pending = v36.Pending

        if Pending and self.Clock >= Pending.At then
            v36.Goal = Pending.Goal
            v36.Hz = Pending.Hz
            v36.Zeta = Pending.Zeta
            v36.Pending = nil
        end

        local v37 = 6.283185307179586 * v36.Hz
        local v40 = math.max(1, (math.ceil(v37 * p37 / 0.35)))
        local v41 = p37 / v40
        local X, V, Goal = v36.X, v36.V, v36.Goal
        local v42 = 2 * v36.Zeta * v37

        for _ = 1, v40 do
            for i = 1, 6 do
                V[i] += (v37 * v37 * (Goal[i] - X[i]) - v42 * V[i]) * v41
                X[i] += V[i] * v41
            end
        end
    end

    for _, v43 in pairs(self.Holds) do
        local v45 = math.clamp((self.Clock - v43.Start) / v43.Time, 0, 1)

        v43.W = v43.From + (v43.Goal - v43.From) * v45 * v45 * (3 - v45 * 2)
    end

    self.Intensity = self.Intensity + (self.IntensityTarget - self.Intensity) * (1 - math.exp(p37 * -6))

    if self.BreathUntil and self.Clock >= self.BreathUntil then
        self.BreathUntil = nil
        self.BreathPeriod = 4
        self.BreathAmp = 1
    end

    self.BreathPhase += p37 / self.BreathPeriod

    local v48, v49 = self:LookAngles()
    local v51 = math.clamp(v48 * 0.6, -1.1344640137963142, 1.1344640137963142)
    local v53 = math.clamp(v48 * 0.3, -0.4886921905584123, 0.4886921905584123)
    local v54 = math.clamp(v49, -0.6981317007977318, 0.5235987755982988)

    if not self.Target then
        v54 = 0
        v51 = 0
        v53 = 0
    end

    if self.SnapLook then
        self.SnapLook = false
        self.NeckYaw = {
            v = 0,
            x = v51
        }
        self.NeckPitch = {
            v = 0,
            x = v54
        }
        self.WaistYaw = {
            v = 0,
            x = v53
        }
    end

    local NeckYaw = self.NeckYaw

    NeckYaw.v += (77.37769850454056 * (v51 - NeckYaw.x) - 17.59291886010284 * NeckYaw.v) * p37
    NeckYaw.x += NeckYaw.v * p37

    local NeckPitch = self.NeckPitch

    NeckPitch.v += (77.37769850454056 * (v54 - NeckPitch.x) - 17.59291886010284 * NeckPitch.v) * p37
    NeckPitch.x += NeckPitch.v * p37

    local WaistYaw = self.WaistYaw

    WaistYaw.v += (19.34442462613514 * (v53 - WaistYaw.x) - 8.79645943005142 * WaistYaw.v) * p37
    WaistYaw.x += WaistYaw.v * p37
end

function t1:Alive() -- line: 331
    local Intensity, Clock, Seed = self.Intensity, self.Clock, self.Seed

    local function n(p39, p40) -- line: 335
        -- upvalues: Clock (copy), Seed (copy)
        return math.noise(Clock * p39, Seed + p40)
    end

    local v55 = self.BreathPhase % 1
    local v59 = (if v55 < 0.4 then -math.cos(v55 / 0.4 * 3.141592653589793) else math.cos((v55 - 0.4) / 0.6 * 3.141592653589793)) * self.BreathAmp * Intensity
    local v60 = 0.017453292519943295 * math.noise(Clock * 0.1, Seed + 2) * Intensity

    return {
        Root = CFrame.new(math.noise(Clock * 0.1, Seed + 1) * 0.045 * Intensity, 0, 0) * CFrame.Angles(0, 0, v60),
        Waist = CFrame.Angles(-0.015707963267948967 * v59, self.WaistYaw.x, -v60 * 0.6),
        Neck = CFrame.fromEulerAnglesYXZ(self.NeckPitch.x + 0.01021017612416683 * v59 + 0.020943951023931952 * math.noise(Clock * 0.25, Seed + 4) * Intensity, self.NeckYaw.x + 0.04363323129985824 * math.noise(Clock * 0.3, Seed + 3) * Intensity, 0.013962634015954637 * math.noise(Clock * 0.2, Seed + 5) * Intensity),
        LeftShoulder = CFrame.new(0, 0.025 * v59, 0),
        RightShoulder = CFrame.new(0, 0.02125 * v59, 0)
    }
end

function t1:Write() -- line: 354
    local v61 = self:Alive()
    local t8 = {}

    for v62, v63 in pairs(self.Layers) do
        local Clock = self.Clock
        local ok, result = pcall(v63, Clock)

        if ok then
            if type(result) == "table" then
                table.insert(t8, result)
            end
        else
            warn(string.format("[Cutscene] Puppet layer %s: %s", tostring(v62), (tostring(result))))
            self.Layers[v62] = nil
        end
    end

    for v64, v65 in pairs(self.Joints) do
        local X = self.State[v64].X
        local v66 = CFrame.new(X[4], X[5], X[6]) * CFrame.fromEulerAnglesYXZ(X[1], X[2], X[3])

        if v61[v64] then
            v66 *= v61[v64]
        end

        for _, v67 in ipairs(t8) do
            if v67[v64] then
                v66 *= v67[v64]
            end
        end

        if self.Mode == "Own" then
            v65.Transform = v66
        else
            local Transform = v65.Transform
            local v68 = self.Written[v64]

            if v68 and Transform:FuzzyEq(v68, 1E-05) then
                Transform = self.Animated[v64]
            end

            local v69 = v66 * Transform
            local v70 = self.Holds[v64]

            if v70 and v70.W > 0 then
                v69 = v69:Lerp(v70.Target, v70.W)
            end

            self.Animated[v64] = Transform
            self.Written[v64] = v69
            v65.Transform = v69
        end
    end
end

function t1:Destroy() -- line: 396
    if self.Connection then
        self.Connection:Disconnect()
        self.Connection = nil
    end

    if self.Mode ~= "Own" then
        for v71, v72 in pairs(self.Joints) do
            local v73 = self.Written[v71]
            local Transform = v72.Transform

            if v73 and self.Animated[v71] and Transform:FuzzyEq(v73, 1E-05) then
                v72.Transform = self.Animated[v71]
            end
        end
    end
end

return t1
