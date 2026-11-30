-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local _ = {
    B = 2.2,
    C = 4.2,
    D = 6.2,
    E = 8.6,
    End = 10.6
}
local t1 = {
    Out = 300,
    Deep = -175,
    Cruise = 12,
    Drift = 5,
    Ghost = 0.7,
    BowYaw = -0.45,
    BowPitch = -0.13,
    BowRoll = -0.06,
    Float = 30,
    Rise = { 0.8, 4 },
    Bow = { 4.3, 5.4 },
    Strikes = { 5, 6.1 },
    Dissolve = { 8.6, 10 }
}
local t2 = {
    A = {
        Back = 16,
        Up = 5,
        Side = 6,
        LookUp = 40,
        Push = 0.05,
        Fov = 55
    },
    B = {
        Side = 18,
        Up = 2,
        Back = 4,
        Fov = 48,
        TiltRate = 3
    },
    C = {
        Toward = 200,
        Ahead = 130,
        Up = 36,
        Back = 0.4,
        LookUp = 72,
        Fov = 58
    },
    D = {
        Side = 26,
        Back = 6,
        Up = 6,
        Share = 0.35,
        LookUp = 12,
        Fov = 50
    },
    E = {
        Back = 20,
        Up = 8,
        LookUp = 70,
        Fov = 55
    }
}
local _ = {
    From = 6.2,
    To = 8.4,
    Speed = 170,
    Rate = 46,
    Beam = "rbxassetid://14050983225"
}
local _ = {
    At = 6.4,
    Hold = 1.8,
    Out = 0.35,
    Subtitle = "Relic: x3 Secret & Exotic odds"
}
local _ = {
    Clip = "rbxassetid://507770677",
    At = 7.1,
    Speed = 1
}
local t3 = {
    Blur = 10,
    Time = 0.3
}
local t4 = {
    Density = 0.22,
    Haze = 0.8,
    In = 1.5,
    Color = Color3.fromRGB(112, 116, 172),
    Decay = Color3.fromRGB(64, 66, 108)
}

return function(p1, p2) -- line: 53
    -- upvalues: Players (copy), Smoothstep (copy), Sea (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local v1 = p2 and p2.Wraith
    local v2 = v1 and v1.Kit
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if v1 and v2 and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        local v3 = v1:Entry()
        local Rig, FX = v2.Rig, v2.FX
        local v4 = Sea.SurfaceY()
        local CAST_AXIS, CAST_RIGHT = Sea.CAST_AXIS, Sea.CAST_RIGHT
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local v5 = HumanoidRootPart.Position.Y - HumanoidRootPart.Size.Y / 2 - (if Humanoid then Humanoid.HipHeight else 2)
        local v6 = Vector3.new(HumanoidRootPart.Position.X, v5, HumanoidRootPart.Position.Z)
        local v7 = p1:CloneRig(CFrame.lookAt(v6, v6 + CAST_AXIS))
        local Position = if v7 then v7.Root.Position else HumanoidRootPart.Position
        local v8 = v1:Present(p1.Folder)

        if not v8 then
            return
        end

        local v9 = Vector3.new(Position.X, v4, Position.Z) + CAST_AXIS * t1.Out
        local v10 = v9 + CAST_RIGHT * -v8.Rig.Neck.Z
        local elapsed = os.clock()
        local v11 = tonumber(p2.Hold)

        local function elapsed2() -- line: 86
            -- upvalues: elapsed (copy)
            return os.clock() - elapsed
        end

        local function clock() -- line: 89
            -- upvalues: elapsed (copy), v11 (copy)
            return v11 or os.clock() - elapsed
        end

        local function rise(p3) -- line: 92
            -- upvalues: Smoothstep (copy), t1 (copy)
            local v12 = Smoothstep((p3 - t1.Rise[1]) / (t1.Rise[2] - t1.Rise[1]))
            local v13 = t1.Float * Smoothstep((p3 - t1.Dissolve[1]) / (t1.Dissolve[2] - t1.Dissolve[1]))

            return t1.Deep + (t1.Cruise - t1.Deep) * v12 + v13
        end

        local t5 = {}

        p1:Track((p1:OnStep(function(p4) -- line: 98
            -- upvalues: Rig (copy), FX (copy), v4 (copy), CAST_RIGHT (copy), v8 (copy), v10 (copy), elapsed (copy), v11 (copy), rise (copy), t5 (copy), Smoothstep (copy), t1 (copy)
            local v14 = v11 or os.clock() - elapsed
            local v15 = Smoothstep((v14 - t1.Bow[1]) / (t1.Bow[2] - t1.Bow[1])) * (1 - Smoothstep((v14 - 8.2) / 1))
            local v16 = Smoothstep((v14 - t1.Dissolve[1]) / (t1.Dissolve[2] - t1.Dissolve[1]))
            local v17 = rise(v14)
            local v18 = t1.Drift * v14
            local n1 = 0

            for _, v19 in ipairs(t1.Strikes) do
                if v19 <= v14 then
                    n1 = math.max(n1, (math.exp(-(v14 - v19) * 2.2)))
                end
            end

            Rig.Pose(v8, {
                Arc = 100,
                Calm = 0.4,
                Wave = 0.5,
                Beat = 0.32,
                Fin = 0.8,
                Lanterns = 1.3,
                PitchFollow = 0,
                DepthFade = true,
                Point = function(p5) -- Point | line: 111
                    -- upvalues: v17 (copy), v18 (copy), CAST_RIGHT (copy), v10 (copy)
                    return v10 + CAST_RIGHT * (p5 - 100 + v18) + Vector3.new(0, v17, 0)
                end,
                Clock = v14,
                Dt = p4,
                HeadYaw = t1.BowYaw * v15,
                HeadPitch = 0.06 * (1 - v15) + t1.BowPitch * v15,
                Bank = t1.BowRoll * v15,
                Jaw = n1 * 0.18 + 0.05,
                Eyes = n1 * 0.7 + 1.3,
                Windows = n1 * 0.6 + 1.4,
                Ghost = t1.Ghost,
                Fade = v16
            })

            local t7 = {}

            for i = 1, 6 do
                local v22 = v8.Rig.Points["Spire" .. i]
                local v23 = v8.Root and v22 and v8.Root * v22
                local v24 = if not (v23 and v23.Y > v4 + 1.5) then 0 else 1 - v16

                t5[i] = (t5[i] or 0) + (v24 - (t5[i] or 0)) * (1 - math.exp(-3 * p4))
                t7[i] = t5[i]
            end

            local v28 = if not (t1.Rise[1] + 1 < v14 and v14 < t1.Rise[2] + 1.2) then 0 else 1

            FX.Step(v8, {
                Flames = t7,
                Spirits = 0.6 + 1.4 * v16,
                Pour = v28,
                Ghost = t1.Ghost * (1 - v16),
                Lantern = 1 - v16,
                Shadow = v14 < t1.Rise[1] + 1.5 and 1 or 0
            }, nil)

            local v29 = Smoothstep((v14 - 4.5) / 0.4) * (1 - Smoothstep((v14 - 7.4) / 0.6))
            local n2 = 0

            for _, v30 in ipairs(t1.Strikes) do
                local v31 = v14 - v30 + 0.4

                if v31 > 0 then
                    n2 += math.sin(6.283185307179586 * v31 / 1.6) * 0.36 * math.exp(-v31 * 0.9)
                end
            end

            FX.PoseBell(v8, v29 * (1 - v16), n2, n1 * 1.5 + 0.7)
        end)))

        local t9 = {}

        local function strikeBell(p6) -- line: 164
            -- upvalues: p1 (copy), FX (copy), v4 (copy), v8 (copy), t9 (copy)
            if t9[p6] then
                return
            end

            t9[p6] = true

            local Root = v8.Root and v8.Rig.Points.Bell and v8.Root * v8.Rig.Points.Bell

            if Root then
                FX.Toll(v8, Vector3.new(Root.X, v4, Root.Z), p6 == 1 and 1 or 0.6)
            end

            p1:Sound("WraithToll", p6 == 1 and 0.9 or 0.8, p6 == 1 and 0.6 or 0.4)

            if p6 == 1 then
                p1:Sound("WraithWhomp", 0.85, 0.4)
                p1:Shake(0.006, 2)
            end
        end

        local t10 = {}

        local function softCut(p7) -- line: 181
            -- upvalues: p1 (copy), t10 (copy)
            if not t10[p7] then
                t10[p7] = true
                p1:Punch(0, 10, 0.3)
            end
        end

        local function headWorld() -- line: 187
            -- upvalues: v8 (copy), v9 (copy)
            local Mouth = v8.Rig.Points.Mouth

            if not v8.Root or not Mouth then
                return v9 + Vector3.new(0, 20, 0)
            end

            return v8.Root * Mouth
        end

        local function spireWorld() -- line: 191
            -- upvalues: v8 (copy), v9 (copy)
            local Spire1 = v8.Rig.Points.Spire1

            if not v8.Root or not Spire1 then
                return v9 + Vector3.new(0, 120, 0)
            end

            return v8.Root * Spire1
        end

        local v38 = CAST_AXIS:Cross((Vector3.new(0, 1, 0)))
        local v39

        p1:Letterbox(true, 0.4)
        p1:Atmosphere({
            Density = t4.Density,
            Haze = t4.Haze,
            Color = t4.Color,
            Decay = t4.Decay
        }, t4.In)

        local Position2 = Position

        p1:Shot(function(_, p9) -- line: 201
            -- upvalues: p1 (copy), v4 (copy), CAST_AXIS (copy), CAST_RIGHT (copy), v8 (copy), v9 (copy), elapsed (copy), v11 (copy), t10 (copy), v38 (copy), v39 (ref), Position2 (copy), Smoothstep (copy), t2 (copy), t3 (copy)
            local v40 = v11 or os.clock() - elapsed
            local v41, v42, Fov

            if v40 < 2.2 then
                local A = t2.A
                local v43 = Smoothstep(v40 / 2.2)

                v41 = (Position2 - CAST_AXIS * A.Back + Vector3.new(0, 1, 0) * A.Up + v38 * A.Side):Lerp(v9, A.Push * v43)
                v42 = v9 + Vector3.new(0, 1, 0) * A.LookUp
                Fov = A.Fov
            elseif v40 < 4.2 then
                if not t10.B then
                    t10.B = true
                    p1:Punch(0, t3.Blur, t3.Time)
                end

                local B = t2.B

                v41 = Position2 + v38 * B.Side + Vector3.new(0, 1, 0) * B.Up - CAST_AXIS * B.Back

                local Spire1 = v8.Rig.Points.Spire1
                local v44 = if not v8.Root or not Spire1 then v9 + Vector3.new(0, 120, 0) else v8.Root * Spire1
                local v48 = Vector3.new(v44.X, math.max(v44.Y - 40, v4 + 8), v44.Z)

                if v39 then
                    v48 = v39:Lerp(v48, 1 - math.exp(-B.TiltRate * p9))
                end

                v39 = v48
                v42 = v39
                Fov = B.Fov
            elseif v40 < 6.2 then
                if not t10.C then
                    t10.C = true
                    p1:Punch(0, t3.Blur, t3.Time)
                end

                local C = t2.C
                local Mouth = v8.Rig.Points.Mouth
                local v51 = if not v8.Root or not Mouth then v9 + Vector3.new(0, 20, 0) else v8.Root * Mouth

                v41 = v51 - CAST_AXIS * C.Toward + CAST_RIGHT * C.Ahead + Vector3.new(0, 1, 0) * C.Up
                v42 = v51:Lerp(Vector3.new(v9.X, v51.Y, v9.Z), C.Back) + Vector3.new(0, 1, 0) * C.LookUp
                Fov = C.Fov
            elseif v40 < 8.6 then
                if not t10.D then
                    t10.D = true
                    p1:Punch(0, t3.Blur, t3.Time)
                end

                local D = t2.D

                v41 = Position2 + v38 * D.Side - CAST_AXIS * D.Back + Vector3.new(0, 1, 0) * D.Up
                v42 = Position2:Lerp(v9, D.Share) + Vector3.new(0, 1, 0) * D.LookUp
                Fov = D.Fov
            else
                if not t10.E then
                    t10.E = true
                    p1:Punch(0, t3.Blur, t3.Time)
                end

                local E = t2.E
                local v52 = Smoothstep((v40 - 8.6) / 2)

                v41 = Position2 - CAST_AXIS * E.Back + Vector3.new(0, 1, 0) * E.Up
                v42 = v9 + Vector3.new(0, 1, 0) * (E.LookUp + 40 * v52)
                Fov = E.Fov
            end

            return CFrame.lookAt(v41, v42, (Vector3.new(0, 1, 0))), Fov
        end)
        p1:Sound("WraithToll", 0.55, 0.3)

        local v53 = p1:Loop("WraithGlory", 0, 1)

        p1:FadeSound(v53, 0.32, 2.5)

        local function waitUntil(p10) -- line: 246
            -- upvalues: p1 (copy), elapsed (copy)
            local v54 = p10 - (os.clock() - elapsed)

            if v54 > 0 then
                p1:Wait(v54)
            end
        end

        local v55 = 0.8 - (os.clock() - elapsed)

        if v55 > 0 then
            p1:Wait(v55)
        end

        p1:Sound("WraithPresence", 1, 0.3)

        local v56 = 1.9 - (os.clock() - elapsed)

        if v56 > 0 then
            p1:Wait(v56)
        end

        p1:Sound("TravelSplash", 0.7, 0.45)

        local v57 = 3.4 - (os.clock() - elapsed)

        if v57 > 0 then
            p1:Wait(v57)
        end

        p1:Sound("WraithMoan", 0.55, 0.45)

        local v58 = t1.Strikes[1] - (os.clock() - elapsed)

        if v58 > 0 then
            p1:Wait(v58)
        end

        strikeBell(1)

        local v59 = t1.Strikes[2] - (os.clock() - elapsed)

        if v59 > 0 then
            p1:Wait(v59)
        end

        if not t9[2] then
            t9[2] = true

            local Root = v8.Root and v8.Rig.Points.Bell and v8.Root * v8.Rig.Points.Bell

            if Root then
                FX.Toll(v8, Vector3.new(Root.X, v4, Root.Z), 0.6)
            end

            p1:Sound("WraithToll", 0.8, 0.4)
        end

        local v60 = 6.2 - (os.clock() - elapsed)

        if v60 > 0 then
            p1:Wait(v60)
        end

        if v7 then
            Position = v7.Root.Position
        end

        local v61 = Position + Vector3.new(0, 1.5, 0)
        local v62 = if v8.Root then v8.Root * Vector3.new(0, 40, -60) else v9 + Vector3.new(0, 40, 0)
        local Magnitude = (v61 - v62).Magnitude
        local v63 = p1:Anchor(v62)

        v63.Parent.CFrame = CFrame.lookAt(v62, v61)

        local v64 = p1:Emitter(v63, {
            LightEmission = 1,
            LightInfluence = 0,
            Texture = FX.Tex.Wisp,
            Color = FX.Color.Spirit,
            Size = FX.Numbers(0, 2, 0.2, 7, 0.85, 5, 1, 0),
            Transparency = FX.Numbers(0, 0.6, 0.15, 0.15, 0.85, 0.25, 1, 1),
            Lifetime = NumberRange.new(Magnitude / 170),
            Speed = NumberRange.new(170),
            SpreadAngle = Vector2.new(4, 4),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-90, 90),
            EmissionDirection = Enum.NormalId.Front
        })

        v64.Rate = 46
        v64.Enabled = true

        local v65 = p1:Anchor(v61)
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = v63
        Beam.Attachment1 = v65
        Beam.Texture = "rbxassetid://14050983225"
        Beam.TextureMode = Enum.TextureMode.Stretch
        Beam.FaceCamera = true
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Width0 = 14
        Beam.Width1 = 5
        Beam.Color = ColorSequence.new(Color3.fromRGB(214, 190, 255))
        Beam.Transparency = FX.Numbers(0, 0.55, 0.5, 0.7, 1, 0.5)
        Beam.Parent = v63
        p1:Sound("U11GenGhostRise", 0.9, 0.55)

        local v66 = 6.4 - (os.clock() - elapsed)

        if v66 > 0 then
            p1:Wait(v66)
        end

        local v67 = p1:Title(string.upper(v3.DisplayName), "Relic: x3 Secret & Exotic odds", Color3.fromHex(v3.Color), {
            Slam = true
        })

        p1:Sound("U10GenShinySting", 1, 0.5)
        p1:Emitter(v65, {
            LightEmission = 1,
            Texture = FX.Tex.Glow,
            Color = FX.Color.Spirit,
            Size = FX.Numbers(0, 3, 0.4, 9, 1, 0),
            Transparency = FX.Numbers(0, 0.2, 1, 1),
            Lifetime = NumberRange.new(0.6, 1),
            Speed = NumberRange.new(4, 12),
            SpreadAngle = Vector2.new(180, 180),
            Rotation = NumberRange.new(0, 360)
        }):Emit(18)

        if v7 then
            local Highlight = Instance.new("Highlight")

            Highlight.FillColor = Color3.fromRGB(220, 200, 255)
            Highlight.OutlineColor = Color3.fromRGB(255, 246, 255)
            Highlight.FillTransparency = 0.55
            Highlight.OutlineTransparency = 0.2
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Adornee = v7.Model
            Highlight.Parent = p1.Folder
            task.delay(1.6, function() -- line: 326
                -- upvalues: Highlight (copy)
                if Highlight.Parent then
                    Highlight.FillTransparency = 0.85
                    Highlight.OutlineTransparency = 0.7
                end
            end)
        end

        local v68 = 7.1 - (os.clock() - elapsed)

        if v68 > 0 then
            p1:Wait(v68)
        end

        if v7 and v7.IsR15 then
            p1:Play(p1:LoadAnim(v7.Animator, "rbxassetid://507770677"), 0.2, 1)
        end

        local v69 = 8.200000000000001 - (os.clock() - elapsed)

        if v69 > 0 then
            p1:Wait(v69)
        end

        if v67 then
            v67(0.35)
        end

        local v70 = 8.4 - (os.clock() - elapsed)

        if v70 > 0 then
            p1:Wait(v70)
        end

        v64.Enabled = false
        Beam.Enabled = false

        local v71 = t1.Dissolve[1] - (os.clock() - elapsed)

        if v71 > 0 then
            p1:Wait(v71)
        end

        FX.Emit(v8.FX.Spirits, 60, v8.FX.Tier)
        p1:Sound("U9ShockwaveWhoosh", 0.55, 0.35)
        p1:FadeSound(v53, 0.45, 1.2)

        local v72 = 10.2 - (os.clock() - elapsed)

        if v72 > 0 then
            p1:Wait(v72)
        end

        p1:FadeSound(v53, 0, 1.8, true)
        p1:Atmosphere(nil, 1.5)
        p1:PlaceCharacter(HumanoidRootPart.CFrame)
        p1:Letterbox(false, 0.6)
        p1:GlideBack(1.6)
    end
end
