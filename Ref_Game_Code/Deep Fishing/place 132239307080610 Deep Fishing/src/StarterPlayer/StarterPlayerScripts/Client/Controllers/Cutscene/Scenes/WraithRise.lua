-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Smoothstep = require(game:GetService("ReplicatedStorage").Shared.Modules.Math.Smoothstep)
local _ = {
    B = 3.6,
    C = 7.6,
    D = 10.6,
    E = 13,
    F = 15.6,
    G = 18.6,
    End = 21
}
local t1 = {
    A = {
        Back = 330,
        Side = -150,
        Up = 22,
        Push = 0.08,
        LookAt = Vector3.new(-330, 0, -120),
        Fov = 50
    },
    B = {
        Up = 120,
        Back = 110,
        Lead = -40,
        Fov = 54,
        Rate = 3
    },
    C = {
        Back = 150,
        Side = 70,
        Up = 4,
        Fov = 46,
        TiltRate = 4
    },
    D = {
        Ahead = 130,
        Back = 200,
        Up = 22,
        Push = 40,
        Fov = 44
    },
    E = {
        Back = 300,
        Side = 40,
        Up = 26,
        Fov = 56,
        Kick = 6,
        LookUp = 45
    },
    F = {
        Side = 260,
        Ahead = 60,
        Up = 40,
        Fov = 50,
        Rate = 2.5
    },
    G = {
        Back = 12,
        Up = 3,
        Side = 5,
        Lead = 0.21,
        LookUp = 30,
        Fov = 55
    }
}
local t2 = {
    Blur = 10,
    Time = 0.3
}
local _ = {
    At = 13.15,
    Hold = 1.8,
    Out = 0.35,
    Subtitle = "Halloween Boss"
}
local _ = {
    Clip = "rbxassetid://507770453",
    After = 0.3,
    Speed = 1
}
local _ = {
    Amp = 0.018,
    Decay = 2.2
}

return function(p1, p2) -- line: 36
    -- upvalues: Players (copy), Smoothstep (copy), t1 (copy), t2 (copy)
    local v1 = p2 and p2.Wraith
    local v2 = p2 and p2.View

    if v1 and v2 and v2.Path then
        local v3 = v1:Entry()
        local Right, ToShore, Post, WaterY = v2.Right, v2.ToShore, v2.Post, v2.WaterY

        local function showTime() -- line: 46
            -- upvalues: v2 (copy)
            return v2.Clock or 0
        end

        local function local_(p3) -- line: 49
            -- upvalues: Right (copy), ToShore (copy), Post (copy)
            return Post + Right * p3.X + Vector3.new(0, 1, 0) * p3.Y + ToShore * p3.Z
        end

        local function head() -- line: 52
            -- upvalues: Post (copy), v2 (copy)
            return v2.Head or Post
        end

        local function neckAtWater() -- line: 55
            -- upvalues: Post (copy), WaterY (copy), v2 (copy)
            local v4 = v2.Neck or Post

            return (Vector3.new(v4.X, WaterY, v4.Z))
        end

        local function spire() -- line: 59
            -- upvalues: Post (copy), v2 (copy)
            local Root = v2.Root
            local v5 = Root and v2.Rig.Points.Spire1

            if v5 then
                return Root * v5
            end

            return v2.Head or Post
        end

        local function bell() -- line: 64
            -- upvalues: Post (copy), v2 (copy)
            local Root = v2.Root
            local v6 = Root and v2.Rig.Points.Bell

            if v6 then
                return Root * v6
            end

            return v2.Head or Post
        end

        local function nave() -- line: 71
            -- upvalues: Post (copy), v2 (copy)
            local Root = v2.Root

            if Root then
                return Root * Vector3.new(0, 66, -39)
            end

            return v2.Head or Post
        end

        local function heading() -- line: 75
            -- upvalues: Right (copy), v2 (copy)
            local v7 = v2.Root and v2.Root.LookVector * Vector3.new(1, 0, 1) or Right

            if v7.Magnitude > 0.001 then
                return v7.Unit
            end

            return Right
        end

        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v8

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            local v9 = HumanoidRootPart.Position.Y - HumanoidRootPart.Size.Y / 2 - (if Humanoid then Humanoid.HipHeight else 2)
            local v10 = Vector3.new(HumanoidRootPart.Position.X, v9, HumanoidRootPart.Position.Z)
            local v11 = (Post - v10) * Vector3.new(1, 0, 1)
            local v12 = if v11.Magnitude > 1 then v11.Unit else -ToShore

            v8 = p1:CloneRig(CFrame.lookAt(v10, v10 + v12))
        end

        v1.SceneImpact = function(p4) -- line: 93
            -- upvalues: p1 (copy)
            p1:Shake(0.018 * p4, 2.2)
        end

        p1:Track(function() -- line: 96
            -- upvalues: v1 (copy)
            if v1.SceneImpact then
                v1.SceneImpact = false
            end
        end)

        local t3 = {}

        local function softCut(p5) -- line: 103
            -- upvalues: p1 (copy), t3 (copy)
            if not t3[p5] then
                t3[p5] = true
                p1:Punch(0, 10, 0.3)
            end
        end

        local v13, v14, v15, v16, v17
        local v18 = nil

        p1:Letterbox(true, 0.5)
        p1:Shot(function(_, p7) -- line: 115
            -- upvalues: p1 (copy), Right (copy), ToShore (copy), Post (copy), WaterY (copy), v8 (ref), t3 (copy), v13 (ref), v14 (ref), v15 (ref), v16 (ref), v17 (ref), v18 (ref), v2 (copy), Smoothstep (copy), t1 (copy), t2 (copy)
            local v19 = v2.Clock or 0
            local v20, v21, v22

            if v19 < 3.6 then
                local A = t1.A
                local v23 = Smoothstep(v19 / 3.6)
                local v24 = Post + ToShore * A.Back + Right * A.Side + Vector3.new(0, 1, 0) * A.Up
                local LookAt = A.LookAt

                v21 = (Post + Right * LookAt.X + Vector3.new(0, 1, 0) * LookAt.Y + ToShore * LookAt.Z):Lerp(Post, 0.25 * v23)
                v20 = v24:Lerp(v21, A.Push * v23)
                v22 = A.Fov
            elseif v19 < 7.6 then
                if not t3.B then
                    t3.B = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local B = t1.B
                local v25 = v2.Neck or Post
                local v26 = Vector3.new(v25.X, WaterY, v25.Z)
                local v27 = v2.Root and v2.Root.LookVector * Vector3.new(1, 0, 1) or Right
                local v28 = v26 + (if v27.Magnitude > 0.001 then v27.Unit else Right) * B.Lead
                local v29 = v28 + Vector3.new(0, 1, 0) * B.Up + ToShore * B.Back

                if v13 then
                    v29 = v13:Lerp(v29, 1 - math.exp(-B.Rate * p7))
                end

                v13 = v29

                if v14 then
                    v28 = v14:Lerp(v28, 1 - math.exp(-B.Rate * 2 * p7))
                end

                v14 = v28
                v20 = v13
                v21 = v14
                v22 = B.Fov
            elseif v19 < 10.6 then
                if not t3.C then
                    t3.C = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local C = t1.C
                local Root = v2.Root
                local v34 = Root and v2.Rig.Points.Spire1
                local v35 = if v34 then Root * v34 else v2.Head or Post

                v20 = Vector3.new(v35.X, WaterY, v35.Z) + ToShore * C.Back + Right * C.Side + Vector3.new(0, 1, 0) * C.Up

                local v39 = Vector3.new(v35.X, math.max(v35.Y - 30, WaterY + 6), v35.Z)

                if v15 then
                    v39 = v15:Lerp(v39, 1 - math.exp(-C.TiltRate * p7))
                end

                v15 = v39
                v21 = v15
                v22 = C.Fov
            elseif v19 < 13 then
                if not t3.D then
                    t3.D = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local D = t1.D
                local v42 = v2.Head or Post

                if not v18 then
                    local v43 = v2.Root and v2.Root.LookVector * Vector3.new(1, 0, 1) or Right

                    v18 = if v43.Magnitude > 0.001 then v43.Unit else Right
                end

                local v44 = Smoothstep((v19 - 10.6) / 2.4000000000000004)

                v20 = v42 + v18 * (D.Ahead - D.Push * v44) + ToShore * D.Back + Vector3.new(0, 1, 0) * D.Up
                v21 = v42 + Vector3.new(0, 10, 0)
                v22 = D.Fov
            elseif v19 < 15.6 then
                if not t3.E then
                    t3.E = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local E = t1.E
                local Root = v2.Root
                local v46 = Root and v2.Rig.Points.Bell
                local v47 = if v46 then Root * v46 else v2.Head or Post
                local v48 = Vector3.new(v47.X, WaterY, v47.Z)

                v20 = v48 + ToShore * E.Back + Right * E.Side + Vector3.new(0, 1, 0) * E.Up
                v21 = v48 + Vector3.new(0, 1, 0) * E.LookUp

                local v51 = math.max(0, 1 - math.abs(v19 - 13.08) / 0.5)

                v22 = E.Fov + E.Kick * v51
            elseif v19 < 18.6 then
                if not t3.F then
                    t3.F = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local F = t1.F
                local v52 = v2.Head or Post
                local Root = v2.Root
                local v53 = v52:Lerp(if Root then Root * Vector3.new(0, 66, -39) else v2.Head or Post, 0.4)
                local v54 = v2.Root and v2.Root.LookVector * Vector3.new(1, 0, 1) or Right
                local v55 = if v54.Magnitude > 0.001 then v54.Unit else Right
                local v56 = v53 + ToShore * F.Side + v55 * F.Ahead + Vector3.new(0, 1, 0) * F.Up

                if v16 then
                    v56 = v16:Lerp(v56, 1 - math.exp(-F.Rate * p7))
                end

                v16 = v56

                if v17 then
                    v53 = v17:Lerp(v53, 1 - math.exp(-F.Rate * 2 * p7))
                end

                v17 = v53
                v20 = v16
                v21 = v17
                v22 = F.Fov
            else
                if not t3.G then
                    t3.G = true
                    p1:Punch(0, t2.Blur, t2.Time)
                end

                local G = t1.G
                local v61 = if v8 then v8.Root.Position else Post + ToShore * 360
                local v62 = ((v2.Head or Post) - v61) * Vector3.new(1, 0, 1)
                local v63 = if v62.Magnitude > 1 then v62.Unit else -ToShore
                local v64 = v63:Cross((Vector3.new(0, 1, 0)))

                v20 = v61 - v63 * G.Back + Vector3.new(0, 1, 0) * G.Up + v64 * G.Side

                local v65 = v2.Head or Post
                local Magnitude = ((v65 - v20) * Vector3.new(1, 0, 1)).Magnitude

                v21 = v65 + Vector3.new(0, 1, 0) * G.LookUp - v64 * (Magnitude * G.Lead)
                v22 = G.Fov
            end

            return CFrame.lookAt(v20, v21, (Vector3.new(0, 1, 0))), v22
        end)

        local v66 = os.clock() + 21 + 3

        local function waitFor(p8) -- line: 189
            -- upvalues: p1 (copy), v66 (copy), v1 (copy), v2 (copy)
            while true do
                if not ((v2.Clock or 0) < p8) then
                    return true
                end

                if v1.View == v2 then
                    if os.clock() > v66 then
                        break
                    end

                    p1:Wait(0.05)
                    continue
                end

                break
            end

            return false
        end

        if waitFor(13.15) then
            local v67 = p1:Title(string.upper(v3.DisplayName), "Halloween Boss", Color3.fromHex(v3.Color), {
                Slam = true
            })

            p1:Wait(1.8)

            if v67 then
                v67(0.35)
            end

            if v8 and v8.IsR15 and waitFor(18.900000000000002) then
                p1:Play(p1:LoadAnim(v8.Animator, "rbxassetid://507770453"), 0.15, 1)
            end

            waitFor(21)
        end

        if v8 and HumanoidRootPart then
            p1:PlaceCharacter(HumanoidRootPart.CFrame)
        end

        p1:Letterbox(false, 0.6)
        p1:GlideBack(1.6)
    end
end
