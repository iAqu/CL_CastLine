-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local _ = {
    B = 3,
    C = 6.6,
    D = 7.1,
    E = 8.5,
    G = 11.35,
    H = 13.3,
    I = 15.4,
    End = 17
}
local t1 = {
    A = {
        Back = 300,
        Side = -70,
        Up = 40,
        Push = 0.06,
        Fov = 48
    },
    B = {
        Back = 85,
        BackEnd = 72,
        Side = 48,
        Up = 3,
        Sway = 1.5,
        Fov = 36
    },
    C = {
        FovTo = 31,
        Snap = 0.18
    },
    D = {
        Back = 110,
        Up = 34,
        HeadShare = 0.4,
        FovTo = 52
    },
    E = {
        Back = 320,
        Side = -60,
        Up = 18,
        Fov = 50,
        Kick = 7,
        LookRate = 7
    },
    F = {
        Push = 0.05
    },
    G = {
        Back = 180,
        Side = 110,
        Up = 45,
        LookUp = 10,
        Fov = 50
    },
    H = {
        Ahead = 235,
        Back = 150,
        Up = 36,
        LookUp = 12,
        Fov = 50
    },
    I = {
        Back = 12,
        Up = 3,
        Side = 5,
        Lead = 0.21,
        LookUp = 6,
        Fov = 55
    }
}
local t2 = {
    Blur = 10,
    Time = 0.3
}
local _ = {
    At = 9.55,
    Hold = 1.45,
    Out = 0.3,
    Subtitle = "Halloween Boss"
}
local _ = {
    Clip = "rbxassetid://507770453",
    After = 0.25,
    Speed = 1
}
local _ = {
    Amp = 0.022,
    Decay = 2.6
}

return function(p1, p2) -- line: 38
    -- upvalues: Players (copy), Smoothstep (copy), t1 (copy), t2 (copy)
    local v1 = p2 and p2.Jack
    local v2 = p2 and p2.View

    if v1 and v2 and v2.Path then
        local v3 = v1:Entry()
        local Right, ToShore, Post = v2.Right, v2.ToShore, v2.Post

        local function showTime() -- line: 46
            -- upvalues: v2 (copy)
            return v2.Clock or 0
        end

        local function head() -- line: 49
            -- upvalues: Post (copy), v2 (copy)
            return v2.Head or Post
        end

        local function lantern() -- line: 52
            -- upvalues: Post (copy), v2 (copy)
            return v2.LureWorld or v2.Head or Post
        end

        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v4

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            local v5 = HumanoidRootPart.Position.Y - HumanoidRootPart.Size.Y / 2 - (if Humanoid then Humanoid.HipHeight else 2)
            local v6 = Vector3.new(HumanoidRootPart.Position.X, v5, HumanoidRootPart.Position.Z)
            local v7 = (Post - v6) * Vector3.new(1, 0, 1)
            local v8 = if v7.Magnitude > 1 then v7.Unit else -ToShore

            v4 = p1:CloneRig(CFrame.lookAt(v6, v6 + v8))
        end

        v1.SceneImpact = function(p3) -- line: 73
            -- upvalues: p1 (copy)
            p1:Shake(0.022 * p3, 2.6)
        end

        p1:Track(function() -- line: 76
            -- upvalues: v1 (copy)
            if v1.SceneImpact then
                v1.SceneImpact = false
            end
        end)

        local v9 = Post
        local Fov = t1.A.Fov
        local t3 = {}

        local function softCut(p4) -- line: 85
            -- upvalues: p1 (copy), t3 (copy)
            if not t3[p4] then
                t3[p4] = true
                p1:Punch(0, 10, 0.3)
            end
        end

        local v10
        local v11 = nil

        p1:Letterbox(true, 0.5)
        p1:Shot(function(_, p6) -- line: 97
            -- upvalues: p1 (copy), Right (copy), ToShore (copy), Post (copy), v4 (ref), v9 (ref), Fov (ref), t3 (copy), v10 (ref), v11 (ref), v2 (copy), Smoothstep (copy), t1 (copy), t2 (copy)
            local v12 = v2.Clock or 0
            local LureWorld, v13, Fov2

            if v12 < 3 then
                local A = t1.A
                local v14 = Smoothstep(v12 / 3)

                v13 = (Post + ToShore * A.Back + Right * A.Side + Vector3.new(0, 1, 0) * A.Up):Lerp(Post, A.Push * v14)
                LureWorld = Post + Vector3.new(0, 5, 0)
                Fov2 = A.Fov
            elseif v12 < 6.6 then
                if not t3.B then
                    t3.B = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local B = t1.B
                local v15 = Smoothstep((v12 - 3) / 3.5999999999999996)

                LureWorld = v2.LureWorld or v2.Head or Post
                v13 = LureWorld + ToShore * (B.Back + (B.BackEnd - B.Back) * v15) + Right * (B.Side + B.Sway * math.sin(v12 * 1.7)) + Vector3.new(0, 1, 0) * B.Up
                Fov2 = B.Fov
                v10 = v13
            elseif v12 < 7.1 then
                local C = t1.C

                v13 = v10 or (v2.LureWorld or v2.Head or Post) + ToShore * t1.B.BackEnd + Right * t1.B.Side + Vector3.new(0, 1, 0) * t1.B.Up
                LureWorld = v2.LureWorld or v2.Head or Post

                local v20 = math.clamp((v12 - 6.6) / C.Snap, 0, 1)
                local v21 = (v20 - 1) ^ 3 * 2.2 + 1 + (v20 - 1) ^ 2 * 1.2

                Fov2 = t1.B.Fov + (C.FovTo - t1.B.Fov) * v21
            elseif v12 < 8.5 then
                local D = t1.D
                local v22 = Smoothstep((v12 - 7.1) / 1.4000000000000004)

                v13 = (v10 or (v2.LureWorld or v2.Head or Post) + ToShore * t1.B.BackEnd) + ToShore * D.Back * v22 + Vector3.new(0, 1, 0) * D.Up * v22

                local LureWorld2 = v2.LureWorld or v2.Head or Post
                local v23 = v2.Head or Post

                LureWorld = LureWorld2:Lerp(Vector3.new(v23.X, math.max(v23.Y, v2.WaterY - 30), v23.Z), D.HeadShare * v22)
                Fov2 = t1.C.FovTo + (D.FovTo - t1.C.FovTo) * v22
            elseif v12 < 11.35 then
                if not t3.E then
                    t3.E = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local E = t1.E
                local v26 = Post + ToShore * E.Back + Right * E.Side + Vector3.new(0, 1, 0) * E.Up
                local v27 = Smoothstep((v12 - 10.3) / 1.049999999999999) * t1.F.Push

                v13 = v26:Lerp(v2.Head or Post, v27)

                local v28 = v2.Head or Post

                v9 = v9:Lerp(v28, 1 - math.exp(-E.LookRate * p6))
                LureWorld = v9

                local v33 = math.max(0, 1 - math.abs(v12 - 8.65) / 0.45)

                Fov2 = E.Fov + E.Kick * v33
            elseif v12 < 13.3 then
                if not t3.G then
                    t3.G = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local G = t1.G
                local v34 = v2.Path.Marks.Slam or 0
                local v35 = v2.PointFn(v34)
                local v36 = Vector3.new(v35.X, v2.WaterY, v35.Z)

                v13 = v36 + ToShore * G.Back + Right * G.Side + Vector3.new(0, 1, 0) * G.Up
                LureWorld = v36 + Vector3.new(0, 1, 0) * G.LookUp
                Fov2 = G.Fov
            elseif v12 < 15.4 then
                if not t3.H then
                    t3.H = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local H = t1.H
                local v37 = v2.Head or Post

                if not v11 then
                    local v38 = if v2.Root then v2.Root.LookVector * Vector3.new(1, 0, 1) else Right

                    v11 = if v38.Magnitude > 0.001 then v38.Unit else Right
                end

                v13 = v37 + v11 * H.Ahead + ToShore * H.Back + Vector3.new(0, 1, 0) * H.Up
                LureWorld = v37 + Vector3.new(0, 1, 0) * H.LookUp
                Fov2 = H.Fov
            else
                if not t3.I then
                    t3.I = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local I = t1.I
                local v40 = if v4 then v4.Root.Position else Post + ToShore * 330
                local v41 = ((v2.Head or Post) - v40) * Vector3.new(1, 0, 1)
                local v42 = if v41.Magnitude > 1 then v41.Unit else -ToShore
                local v43 = v42:Cross((Vector3.new(0, 1, 0)))

                v13 = v40 - v42 * I.Back + Vector3.new(0, 1, 0) * I.Up + v43 * I.Side

                local v44 = v2.Head or Post
                local Magnitude = ((v44 - v13) * Vector3.new(1, 0, 1)).Magnitude

                LureWorld = v44 + Vector3.new(0, 1, 0) * I.LookUp - v43 * (Magnitude * I.Lead)
                Fov2 = I.Fov
            end

            if v12 < 8.5 or v12 >= 11.35 then
                v9 = LureWorld
            end

            Fov = Fov2

            return CFrame.lookAt(v13, LureWorld, (Vector3.new(0, 1, 0))), Fov
        end)

        local v45 = os.clock() + 17 + 3

        local function waitFor(p7) -- line: 187
            -- upvalues: p1 (copy), v45 (copy), v1 (copy), v2 (copy)
            while true do
                if not ((v2.Clock or 0) < p7) then
                    return true
                end

                if v1.View == v2 then
                    if os.clock() > v45 then
                        break
                    end

                    p1:Wait(0.05)
                    continue
                end

                break
            end

            return false
        end

        if waitFor(9.55) then
            local v46 = p1:Title(string.upper(v3.DisplayName), "Halloween Boss", Color3.fromHex(v3.Color), {
                Slam = true
            })

            p1:Wait(1.45)

            if v46 then
                v46(0.3)
            end

            if v4 and v4.IsR15 and waitFor(15.65) then
                p1:Play(p1:LoadAnim(v4.Animator, "rbxassetid://507770453"), 0.15, 1)
            end

            waitFor(17)
        end

        if v4 and HumanoidRootPart then
            p1:PlaceCharacter(HumanoidRootPart.CFrame)
        end

        p1:Letterbox(false, 0.6)
        p1:GlideBack(1.6)
    end
end
