-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ContextActionService = game:GetService("ContextActionService")
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local t1 = {}
local v1 = Color3.fromRGB(105, 255, 78)
local v2 = Color3.fromRGB(255, 96, 76)
local v3 = Color3.new(1, 1, 1)
local v4 = Color3.fromRGB(120, 120, 120)
local v5 = UDim2.fromScale(0.3, 0)
local t2 = {
    { "HUD_Clip", "Right" },
    { "HUD", "Left", "PartyPC" }
}
local DPadRight, DPadUp, ButtonB = Enum.KeyCode.DPadRight, Enum.KeyCode.DPadUp, Enum.KeyCode.ButtonB

local function backOut(p1) -- line: 52
    local v6 = p1 - 1

    return v6 * 2.4 * v6 * v6 + 1 + v6 * 1.4 * v6
end

function t1.Add(p2, p3, p4) -- line: 58
    -- upvalues: Sea (copy)
    local v7

    if type(p3) ~= "table" or p2.Units[p3.Id] then
        return
    else
        v7 = p2.Templates and p2.Templates:FindFirstChild(p3.Tier)
    end

    local v9 = p2.Config.TreasureConfig.Tier(p3.Tier)

    if v7 and v9 then
        local clone = v7:Clone()
        local Base = clone:FindFirstChild("Base")

        if not Base or not Base:IsA("BasePart") then
            clone:Destroy()

            return
        end

        clone:PivotTo(CFrame.new(p3.X, Sea.SurfaceY(), p3.Z))

        local t3 = {
            Sinking = nil,
            Settled = false,
            Id = p3.Id,
            ExpiresAt = tonumber(p3.ExpiresAt) or 1e999,
            Model = clone,
            Base = Base,
            Position = Base.Position,
            View = v9.View,
            T = (v9.Index - 1) / 6,
            Shafts = {},
            Streaks = {},
            Emitters = {},
            Born = if p4 then os.clock() else os.clock() - 1.1 - 1,
            RockPhase = p2.Rng:NextNumber(0, 6.283185307179586),
            Held = p3.Held == true
        }

        for _, descendant in ipairs(Base:GetDescendants()) do
            if descendant:IsA("Beam") and descendant.Attachment0 and descendant.Attachment1 then
                local t4 = {
                    Beam = descendant,
                    Foot = descendant.Attachment0,
                    Tip = descendant.Attachment1,
                    Foot0 = descendant.Attachment0.Position,
                    Tip0 = descendant.Attachment1.Position,
                    W0 = descendant.Width0,
                    W1 = descendant.Width1,
                    Phase = p2.Rng:NextNumber(0, 6.283185307179586),
                    Rate = p2.Rng:NextNumber(0.7, 1.3),
                    Delay = if p4 then p2.Rng:NextNumber(0, 0.25) else 0,
                    Core = descendant.Name == "Core"
                }

                table.insert(if descendant.Name:match("^Streak") then t3.Streaks else t3.Shafts, t4)
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false
                table.insert(t3.Emitters, descendant)
            end
        end

        t3.Spin = 0.06 + 0.1 * t3.T
        t3.Prompt = p2:AddPrompt(t3, Base, v9)
        clone.Parent = p2.Folder
        p2.Units[p3.Id] = t3
        p2.PromptsDirty = true
        p2:Step(t3, os.clock(), true)
    end
end

function t1.AddPrompt(p5, p6, p7, p8) -- line: 120
    local ProximityPrompt = Instance.new("ProximityPrompt")

    ProximityPrompt.Name = "ReelPrompt"
    ProximityPrompt.ActionText = "Reel"
    ProximityPrompt.ObjectText = p8.Name .. " Treasure"
    p6.PromptTitle = ProximityPrompt.ObjectText
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
    ProximityPrompt.GamepadKeyCode = Enum.KeyCode.ButtonX
    ProximityPrompt.HoldDuration = 0
    ProximityPrompt.MaxActivationDistance = p5.Config.TreasureConfig.ClaimRadius
    ProximityPrompt.RequiresLineOfSight = false
    ProximityPrompt.Enabled = false
    ProximityPrompt.Parent = p7
    ProximityPrompt.Triggered:Connect(function() -- line: 133
        -- upvalues: p5 (copy), p6 (copy)
        if not p5.Reel then
            p5.Events.Client("Treasure"):Fire(true, "Reel", p6.Id)
        end
    end)

    return ProximityPrompt
end

function t1.CanReel(p9) -- line: 141
    if p9.Reel then
        return false
    end

    local Boat = p9.Controllers.Boat
    local Drive = rawget(Boat, "Drive")
    local Seat = rawget(Boat, "Seat")

    if Drive == nil or Seat == nil then
        return false
    end

    return Seat == Drive.Seat
end

function t1.Riding(p10) -- line: 151
    if p10.Reel then
        return false
    end

    return rawget(p10.Controllers.Boat, "Seat") ~= nil
end

function t1.PaintPrompt(p11, p12, p13, p14, p15) -- line: 158
    local PolishConfig = p11.Config.PolishConfig
    local v11 = p12.Held and PolishConfig.U2_07.Enabled
    local v12 = if p14 or p15 then not p12.Sinking and (v11 or not p12.Held) else p15

    if p13.Enabled ~= v12 then
        p13.Enabled = v12
    end

    if not v12 then
        return
    end

    local v13 = p12.PromptTitle or p13.ObjectText
    local v14 = "Reel"

    if v11 then
        v14 = PolishConfig.U2_07.BusyAction
        v13 = PolishConfig.U2_07.BusyText
    elseif p15 then
        v14 = "Reel"

        if not p14 then
            v13 = PolishConfig.U2_08.PassengerText
        end
    end

    if p13.ActionText ~= v14 then
        p13.ActionText = v14
    end

    if p13.ObjectText ~= v13 then
        p13.ObjectText = v13
    end
end

function t1.Sink(p16, p17) -- line: 182
    local v15 = p16.Units[p17]

    if not v15 or v15.Sinking then
        return
    end

    v15.Sinking = os.clock()
    p16.PromptsDirty = true

    for _, v16 in ipairs(v15.Emitters) do
        v16.Enabled = false
    end

    task.delay(3.1, function() -- line: 192
        -- upvalues: p16 (copy), p17 (copy), v15 (copy)
        if p16.Units[p17] == v15 then
            p16.Units[p17] = nil
        end

        v15.Model:Destroy()
    end)
end

function t1.SetTutorialHidden(p18, p19) -- line: 200
    if p19 == p18.TutorialHidden then
        return
    end

    p18.TutorialHidden = p19

    if not p19 then
        p18.Stagger = true
    end

    p18:ApplyHidden()
end

function t1.SetAway(p20, p21) -- line: 211
    if p21 == p20.Away then
        return
    end

    p20.Away = p21

    if p21 then
        p20:Clear()
    else
        p20.Events.Client("Treasure"):Fire(true, "Sync")
    end

    p20:ApplyHidden()
end

function t1.ApplyHidden(p22) -- line: 224
    local v17 = p22.TutorialHidden or p22.Away

    if v17 ~= (p22.Folder.Parent == nil) then
        if v17 then
            p22.Folder.Parent = nil
        else
            local elapsed = os.clock()

            for _, v18 in pairs(p22.Units) do
                if p22.Stagger then
                    v18.Born = elapsed + p22.Rng:NextNumber(0, 0.4)
                end

                v18.Settled = false
                v18.NextStep = nil
            end

            p22.Stagger = false
            p22.PromptsDirty = true
            p22.Folder.Parent = workspace
        end
    end
end

function t1.Clear(p23) -- line: 246
    for v19, v20 in pairs(p23.Units) do
        v20.Model:Destroy()
        p23.Units[v19] = nil
    end
end

function t1.Step(p24, p25, p26, p27, p28, p29) -- line: 253
    if not p25.Sinking and (p28 or workspace:GetServerTimeNow()) >= p25.ExpiresAt + 1 then
        p24:Sink(p25.Id)
    end

    local v21, v22

    if p29 then
        v22 = p29
    else
        v21 = workspace.CurrentCamera
        v22 = v21 and v21.CFrame
    end

    v21 = if v22 then p25.Position - v22.Position else Vector3.new(0, 0, 0)

    local v23 = v21.Magnitude
    local v24 = v22 ~= nil and v23 > 40 and v22.LookVector:Dot(v21) < -0.25 * v23
    local v25

    if p25.View == 1e999 then
        v21 = 1
    else
        v25 = (p25.View - v23) / 80
        v21 = math.clamp(v25, 0, 1)
    end

    v22 = v21 > 0

    if p25.Visible ~= v22 then
        p25.Visible = v22

        for _, v26 in ipairs({
                p25.Shafts,
                p25.Streaks
            }) do
            for _, v27 in ipairs(v26) do
                v27.Beam.Enabled = v22
            end
        end
    end

    local v28 = v22 and not p25.Sinking and not p25.Held and v23 <= 250

    if p25.Particles ~= v28 then
        p25.Particles = v28

        for _, v29 in ipairs(p25.Emitters) do
            v29.Enabled = v28
        end
    end

    if not v22 then
        return
    end

    v28 = p26 - p25.Born
    v22 = if p25.Held then 0.7 else 1

    if (v23 > 200 or v24) and not p27 and not p25.Sinking and v28 >= 1.4000000000000001 and (p25.HeldK or 1) == v22 then
        if p26 < (p25.NextStep or 0) then
            return
        end

        p25.NextStep = p26 + 0.1
    end

    local Settled

    if p25.Sinking then
        Settled = 1 - (p26 - p25.Sinking) / 0.6
        v24 = math.clamp(Settled, 0, 1)
    else
        v24 = 1
    end

    v25 = p25.HeldK or 1

    if math.abs(v25 - v22) > 0.005 then
        v25 += (v22 - v25) * 0.08
    else
        v25 = v22
    end

    p25.HeldK = v25
    v24 *= v25
    Settled = v28 < 1.4000000000000001 or v25 ~= v22

    local v30

    if v23 > 700 and not Settled and not p25.Sinking and v21 >= 1 then
        v30 = p25.Settled

        if not v30 or p27 then
            p25.Settled = true
            Settled = p25.Settled
            v30 = CFrame.Angles

            local v31 = if Settled then 0 else p26 * p25.Spin

            v30 = v30(0, v31, 0)

            if Settled then
                v23 = Vector3.new(0, 0, 0)
            else
                v31 = p26 * 0.7 + p25.RockPhase
                v23 = Vector3.new(math.sin(v31), 0, (math.cos(p26 * 0.53 + p25.RockPhase))) * 0.08
            end

            local v34, v35, v36, v37

            for _, v38 in ipairs(p25.Shafts) do
                v35 = (v28 - v38.Delay) / 1.1
                v34 = math.clamp(v35, 0, 1)

                local v39

                if v34 > 0 then
                    v39 = v34 - 1
                    v37 = v39 * 2.4 * v39 * v39 + 1 + v39 * 1.4 * v39
                else
                    v37 = 0
                end

                v34 = v37 * v24 * v24 * v21

                if Settled then
                    v35 = 0
                else
                    v36 = p26 * 1.6 * v38.Rate + v38.Phase
                    v35 = math.sin(v36)
                end

                local v40 = v38.Core

                if v40 then
                    v40 = v38.Tip0.Y * v34 * (v35 * 0.06 + 1)
                    v36 = v38.Tip
                    v39 = v23.X * v40
                    v36.Position = Vector3.new(v39, v40, v23.Z * v40)
                    v38.Beam.Width0 = v38.W0 * (v35 * 0.15 + 1) * math.min(v34, 1)
                    v36 = v38.Beam

                    if Settled then
                        v36.Brightness = 1.2
                    else
                        v36.Brightness = (math.sin(p26 * 3.1 + v38.Phase) * 0.5 + 0.5) * 0.35 + 1
                    end
                else
                    v40 = v38.Tip0 - v38.Foot0
                    v36 = CFrame.Angles

                    if Settled then
                        v39 = 0
                    else
                        local v42 = p26 * 0.9 * v38.Rate + v38.Phase

                        v39 = math.sin(v42) * 0.35
                    end

                    v36 = v36(0, v39, 0)
                    v37 = v35 * 0.15 + 1
                    v39 = v36 * Vector3.new(v40.X * v37, v40.Y * (v35 * 0.05 + 1), v40.Z * v37)
                    v39 += v23 * v39.Y
                    v38.Foot.Position = v30 * v38.Foot0
                    v38.Tip.Position = v30 * (v38.Foot0 + v39 * v34)
                    v38.Beam.Width1 = v38.W1 * ((if Settled then 0 else math.sin(p26 * 1.1 * v38.Rate + v38.Phase * 2)) * 0.12 + 1) * math.max(v34, 0)
                    v38.Beam.Width0 = v38.W0 * math.min(v34, 1)
                end
            end

            for _, v45 in ipairs(p25.Streaks) do
                v35 = (v28 - v45.Delay) / 1.1
                v34 = math.clamp(v35, 0, 1)

                if v34 > 0 then
                    v37 = v34 - 1
                    v36 = v37 * 2.4 * v37 * v37 + 1 + v37 * 1.4 * v37
                else
                    v36 = 0
                end

                v25 = v36 * v24 * v24 * v21
                v45.Beam.Width0 = v45.W0 * math.min(v25, 1)
                v45.Beam.Width1 = v45.W1 * math.max(v25, 0)
            end
        end
    else
        p25.Settled = false
        Settled = p25.Settled
        v30 = CFrame.Angles

        local v46 = if Settled then 0 else p26 * p25.Spin

        v30 = v30(0, v46, 0)

        if Settled then
            v23 = Vector3.new(0, 0, 0)
        else
            v46 = p26 * 0.7 + p25.RockPhase
            v23 = Vector3.new(math.sin(v46), 0, (math.cos(p26 * 0.53 + p25.RockPhase))) * 0.08
        end

        local v49, v50, v51, v52

        for _, v53 in ipairs(p25.Shafts) do
            v50 = (v28 - v53.Delay) / 1.1
            v49 = math.clamp(v50, 0, 1)

            local v54

            if v49 > 0 then
                v54 = v49 - 1
                v52 = v54 * 2.4 * v54 * v54 + 1 + v54 * 1.4 * v54
            else
                v52 = 0
            end

            v49 = v52 * v24 * v24 * v21

            if Settled then
                v50 = 0
            else
                v51 = p26 * 1.6 * v53.Rate + v53.Phase
                v50 = math.sin(v51)
            end

            local v55 = v53.Core

            if v55 then
                v55 = v53.Tip0.Y * v49 * (v50 * 0.06 + 1)
                v51 = v53.Tip
                v54 = v23.X * v55
                v51.Position = Vector3.new(v54, v55, v23.Z * v55)
                v53.Beam.Width0 = v53.W0 * (v50 * 0.15 + 1) * math.min(v49, 1)
                v51 = v53.Beam

                if Settled then
                    v51.Brightness = 1.2
                else
                    v51.Brightness = (math.sin(p26 * 3.1 + v53.Phase) * 0.5 + 0.5) * 0.35 + 1
                end
            else
                v55 = v53.Tip0 - v53.Foot0
                v51 = CFrame.Angles

                if Settled then
                    v54 = 0
                else
                    local v57 = p26 * 0.9 * v53.Rate + v53.Phase

                    v54 = math.sin(v57) * 0.35
                end

                v51 = v51(0, v54, 0)
                v52 = v50 * 0.15 + 1
                v54 = v51 * Vector3.new(v55.X * v52, v55.Y * (v50 * 0.05 + 1), v55.Z * v52)
                v54 += v23 * v54.Y
                v53.Foot.Position = v30 * v53.Foot0
                v53.Tip.Position = v30 * (v53.Foot0 + v54 * v49)
                v53.Beam.Width1 = v53.W1 * ((if Settled then 0 else math.sin(p26 * 1.1 * v53.Rate + v53.Phase * 2)) * 0.12 + 1) * math.max(v49, 0)
                v53.Beam.Width0 = v53.W0 * math.min(v49, 1)
            end
        end

        for _, v60 in ipairs(p25.Streaks) do
            v50 = (v28 - v60.Delay) / 1.1
            v49 = math.clamp(v50, 0, 1)

            if v49 > 0 then
                v52 = v49 - 1
                v51 = v52 * 2.4 * v52 * v52 + 1 + v52 * 1.4 * v52
            else
                v51 = 0
            end

            v25 = v51 * v24 * v24 * v21
            v60.Beam.Width0 = v60.W0 * math.min(v25, 1)
            v60.Beam.Width1 = v60.W1 * math.max(v25, 0)
        end
    end
end

function t1.ChestModel(p30) -- line: 349
    -- upvalues: PrefabFolder (copy)
    if p30.ChestSource == nil then
        local v61 = PrefabFolder.Get("Treasures", 2)

        p30.ChestSource = v61 and v61:FindFirstChild("Sunken Treasure") or false
    end

    local ChestSource = p30.ChestSource

    if not (ChestSource and ChestSource:IsA("Model")) then
        local Model = Instance.new("Model")
        local Part = Instance.new("Part")

        Part.Size = Vector3.new(3, 2, 2)
        Part.Color = Color3.fromRGB(127, 85, 48)
        Part.Anchored = true
        Part.CanCollide = false
        Part.Parent = Model
        Model.PrimaryPart = Part

        return Model
    end

    local clone = ChestSource:Clone()
    local _, BoundingBox = clone:GetBoundingBox()

    clone:ScaleTo(clone:GetScale() * (3.2 / math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z)))

    for _, descendant in ipairs(clone:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        elseif descendant:IsA("Script") or descendant:IsA("LocalScript") then
            descendant:Destroy()
        end
    end

    return clone
end

function t1.Haul(p31, p32) -- line: 381
    -- upvalues: RunService (copy), Sea (copy)
    if type(p32) ~= "table" then
        return
    end

    local v62 = p31.Config.TreasureConfig.Tier(p32.Tier)
    local v63 = Sea.SurfaceY()
    local v64 = p31:ChestModel()
    local _, BoundingBox = v64:GetBoundingBox()
    local v65 = CFrame.new(p32.X, v63 - BoundingBox.Y, p32.Z)
    local v66 = CFrame.new(p32.X, v63 + 3 + BoundingBox.Y / 2, p32.Z)
    local v67 = v66
    local CurrentCamera = workspace.CurrentCamera
    local v68 = CurrentCamera and CurrentCamera.CFrame.Position
    local v69 = if v68 then Vector3.new(v68.X - p32.X, 0, v68.Z - p32.Z) else Vector3.new(0, 0, 0)

    if v69.Magnitude > 0.1 then
        local v72 = CFrame.lookAt(Vector3.new(0, 0, 0), v69)

        v65 = CFrame.new(v65.Position) * v72.Rotation
        v67 = CFrame.new(v66.Position) * v72.Rotation
    end

    v64:PivotTo(v65)
    v64.Parent = p31.Folder

    local Part = Instance.new("Part")

    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(p32.X, v63 + 0.2, p32.Z)
    Part.Parent = p31.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxassetid://10176632695"
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(226, 240, 250))
    ParticleEmitter.LightEmission = 0.6
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Speed = NumberRange.new(0.01)
    ParticleEmitter.Lifetime = NumberRange.new(0.9, 1.1)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 9)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Rate = 0
    ParticleEmitter.Parent = Attachment

    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Texture = "rbxassetid://6490035152"
    ParticleEmitter2.Color = ColorSequence.new(v62 and v62.Color or Color3.new(1, 1, 1))
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter2.SpreadAngle = Vector2.new(50, 50)
    ParticleEmitter2.Speed = NumberRange.new(10, 18)
    ParticleEmitter2.Drag = 3
    ParticleEmitter2.Acceleration = Vector3.new(0, -12, 0)
    ParticleEmitter2.Lifetime = NumberRange.new(0.7, 1.2)
    ParticleEmitter2.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.Parent = Attachment
    ParticleEmitter:Emit(2)

    local elapsed = os.clock()
    local v74 = false
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 443
        -- upvalues: v62 (copy), v64 (copy), v65 (ref), v67 (ref), Part (copy), ParticleEmitter2 (copy), elapsed (copy), v74 (ref), connection (ref)
        local v75 = os.clock() - elapsed

        if v75 < 0.9 then
            local v76 = v65
            local v77 = v67
            local v78 = v75 / 0.9 - 1

            v64:PivotTo(v76:Lerp(v77, v78 * 2.4 * v78 * v78 + 1 + v78 * 1.4 * v78))
        elseif v75 < 1.6 then
            if not v74 then
                v74 = true
                ParticleEmitter2:Emit(math.floor(14 * ((v62 and v62.Index or 1) - 1) / 6) + 10)
            end

            local v81 = math.sin((v75 - 0.9) * 6) * 0.15

            v64:PivotTo(v67 * CFrame.new(0, v81, 0) * CFrame.Angles(0, (v75 - 0.9) * 1.2, 0))
        elseif v75 < 2.1 then
            local v82 = (v75 - 0.9 - 0.7) / 0.5

            v64:PivotTo((v67 * CFrame.Angles(0, 0.84, 0)):Lerp(v65, v82 * v82))
        else
            connection:Disconnect()
            v64:Destroy()
            task.delay(1.5, function() -- line: 460
                -- upvalues: Part (copy)
                Part:Destroy()
            end)
        end
    end)
end

function t1.SetHeld(p33, p34, p35, p36) -- line: 468
    local v85 = p33.Units[p34]

    if v85 then
        v85.Held = p35
        v85.Settled = false
        p33.PromptsDirty = true

        if tonumber(p36) then
            v85.ExpiresAt = math.max(v85.ExpiresAt, p36)
        end
    end

    local Reel = p33.Reel

    if not p35 and Reel and Reel.Id == p34 and not Reel.Done then
        p33:FinishReel(Reel, false)
    end
end

function t1.ReelFrame(p37) -- line: 484
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local TreasureReel = PlayerGui and PlayerGui:FindFirstChild("TreasureReel")
    local Reel = TreasureReel and TreasureReel:FindFirstChild("Reel")

    if Reel and Reel:IsA("Frame") then
        if not p37.ReelHome then
            p37.ReelHome = Reel.Position
        end

        local Exit = Reel:FindFirstChild("Exit")

        if Exit and Exit:IsA("GuiButton") and p37.ExitWired ~= Exit then
            p37.ExitWired = Exit
            Exit.Activated:Connect(function() -- line: 497
                -- upvalues: p37 (copy)
                if p37.Reel and not p37.Reel.Done then
                    p37:FinishReel(p37.Reel, false)
                end
            end)
        end

        return Reel
    end

    return nil
end

function t1.SuppressHud(p38, p39) -- line: 506
    -- upvalues: Players (copy), t2 (copy)
    if p39 then
        if not p38.Suppressed then
            p38.Suppressed = {}

            local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

            for _, v86 in ipairs(t2) do
                local v87 = PlayerGui

                for _, v88 in ipairs(v86) do
                    v87 = v87 and v87:FindFirstChild(v88)
                end

                if v87 and v87:IsA("GuiObject") then
                    local t5 = {
                        Gui = v87,
                        Wanted = v87.Visible
                    }

                    v87.Visible = false

                    local Visible = v87:GetPropertyChangedSignal("Visible")
                    local v89 = v87

                    t5.Connection = Visible:Connect(function() -- line: 522
                        -- upvalues: t5 (copy), v89 (copy)
                        if v89.Visible then
                            t5.Wanted = true
                            v89.Visible = false
                        end
                    end)
                    table.insert(p38.Suppressed, t5)
                end
            end
        end
    else
        for _, v90 in ipairs(p38.Suppressed or {}) do
            v90.Connection:Disconnect()

            if v90.Gui.Parent then
                v90.Gui.Visible = v90.Wanted
            end
        end

        p38.Suppressed = nil
    end
end

function t1.BindReelInput(p40, p41) -- line: 542
    -- upvalues: ContextActionService (copy)
    if p41 then
        ContextActionService:BindActionAtPriority("TreasureReel", function(_, p43) -- line: 547
            -- upvalues: p40 (copy)
            local Reel = p40.Reel

            if Reel then
                if p43 == Enum.UserInputState.Begin then
                    Reel.Holding = true
                elseif p43 == Enum.UserInputState.End or p43 == Enum.UserInputState.Cancel then
                    Reel.Holding = false
                end
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2)
    else
        ContextActionService:UnbindAction("TreasureReel")
    end
end

function t1.SlideReel(p44, p45, p46) -- line: 562
    -- upvalues: TweenService (copy), v5 (copy)
    local ReelHome = p44.ReelHome

    if p44.ReelTween then
        p44.ReelTween:Cancel()
    end

    if p46 then
        p45.Position = ReelHome + v5
        p45.Visible = true
        p44.ReelTween = TweenService:Create(p45, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = ReelHome
        })
    else
        p44.ReelTween = TweenService:Create(p45, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = ReelHome + v5
        })
        p44.ReelTween.Completed:Connect(function(p47) -- line: 573
            -- upvalues: p44 (copy), p45 (copy)
            if p47 == Enum.PlaybackState.Completed and not p44.Reel then
                p45.Visible = false
            end
        end)
    end

    p44.ReelTween:Play()
end

function t1.StartReel(p48, p49) -- line: 582
    -- upvalues: RunService (copy)
    if type(p49) ~= "table" or p48.Reel then
        return
    end

    local TreasureConfig = p48.Config.TreasureConfig
    local v91 = TreasureConfig.Tier(p49.Tier)
    local v92 = p48:ReelFrame()
    local Treasure = p48.Events.Client("Treasure")

    if v91 and v91.Reel and v92 then
        local Reel = v91.Reel
        local v93 = Random.new(tonumber(p49.Seed) or 1)
        local t6 = {
            Net = 0.3,
            NetVel = 0,
            ChestVel = 0,
            Retarget = 0.8,
            DashedAt = (-1e999),
            Elapsed = 0,
            Unseated = 0,
            Holding = false,
            Done = false,
            Id = p49.Id,
            Tier = v91,
            Spec = Reel,
            Frame = v92,
            Rng = v93,
            Chest = v93:NextNumber(0.45, 0.75),
            Target = v93:NextNumber(0.2, 0.8),
            Dash = Reel.DashEvery or 1e999,
            Catch = TreasureConfig.Reel.StartCatch,
            StartedAt = os.clock()
        }

        p48.Reel = t6

        local Bar = v92:FindFirstChild("Bar")
        local Net = Bar and Bar:FindFirstChild("Net")
        local Chest = Bar and Bar:FindFirstChild("Chest")

        if Net then
            Net.Size = UDim2.fromScale(Net.Size.X.Scale, Reel.Net)
        end

        if Chest then
            p48:FadeChest(Chest, false, 0)

            local Icon = Chest:FindFirstChild("Icon")

            if Icon and Icon:IsA("GuiObject") then
                Icon.Rotation = 0
                t6.Icon = Icon
            end

            if Chest:IsA("GuiObject") then
                p48.ChestSize = p48.ChestSize or Chest.Size
                Chest.Size = p48.ChestSize
                Chest.Visible = true
            end
        end

        local Title = v92:FindFirstChild("Title")

        if Title and Title:IsA("TextLabel") then
            local v95 = p48.Modules.Interaction.Device:Get()

            if v95 == "Mobile" then
                Title.Text = "Tap and Hold"
            elseif v95 == "Console" then
                Title.Text = "Hold A"
            else
                Title.Text = "Hold to Reel"
            end
        end

        local Tier = v92:FindFirstChild("Tier")

        if Tier and Tier:IsA("TextLabel") then
            Tier.Text = v91.Name
            Tier.TextColor3 = v91.Color
        end

        p48:PaintReel(t6, false)

        local v96 = game:GetService("SoundService"):FindFirstChild("Reel", true)

        if v96 and v96:IsA("Sound") then
            local clone = v96:Clone()

            clone.Name = "TreasureReelLoop"
            clone.Looped = true
            clone.Volume = 0
            clone.Parent = v96.Parent
            clone:Play()
            t6.Whir = clone
        end

        p48.Controllers.Boat.InputPaused = true
        p48:SuppressHud(true)
        p48:BindReelInput(true)
        t6.Connection = RunService.Heartbeat:Connect(function(p50) -- line: 668
            -- upvalues: p48 (copy), t6 (copy)
            local StepReel = p48.StepReel
            local ok, result = pcall(StepReel, p48, t6, p50)

            if not ok then
                warn("treasure_reel_step:", result)
                p48:FinishReel(t6, false)
            end
        end)
        p48:SlideReel(v92, true)
    else
        if not p48.ReelWarned then
            p48.ReelWarned = true
            warn("treasure_no_reel: missing Reel config or StarterGui.TreasureReel.Reel")
        end

        Treasure:Fire(true, "Snapped", p49.Id)
    end
end

function t1.StepReel(p51, p52, p53) -- line: 678
    if p52.Done then
        return
    end

    local v97 = math.min(p53, 0.05)
    local Spec = p52.Spec
    local Reel = p51.Config.TreasureConfig.Reel

    p52.Elapsed += v97
    p52.NetVel = math.clamp(p52.NetVel + (if p52.Holding then Reel.Lift else -Reel.Fall) * v97, -Reel.MaxNetSpeed, Reel.MaxNetSpeed)
    p52.Net += p52.NetVel * v97

    local v100 = Spec.Net / 2

    if p52.Net < v100 then
        local v102 = math.max(-p52.NetVel * 0.3, 0)

        p52.Net = v100
        p52.NetVel = v102
    elseif p52.Net > 1 - v100 then
        local v103 = 1 - v100
        local v105 = math.min(-p52.NetVel * 0.3, 0)

        p52.Net = v103
        p52.NetVel = v105
    end

    p52.Retarget -= v97

    if p52.Retarget <= 0 then
        p52.Target = p52.Rng:NextNumber(0.08, 0.92)
        p52.Retarget = p52.Rng:NextNumber(0.7, 1.6) / Spec.Jerk
    end

    p52.Dash -= v97

    if p52.Dash <= 0 then
        p52.Dash = Spec.DashEvery or 1e999

        local v106 = if p52.Chest > 0.5 then -1 else 1

        p52.Target = math.clamp(p52.Chest + v106 * 0.35, 0.08, 0.92)
        p52.ChestVel = v106 * Spec.Speed * 2.5
        p52.DashedAt = p52.Elapsed
    end

    p52.ChestVel += ((p52.Target - p52.Chest) * 14 - p52.ChestVel * 7) * v97

    local v108 = if p52.Elapsed - p52.DashedAt < 0.3 then Spec.Speed * 2.5 else Spec.Speed

    p52.ChestVel = math.clamp(p52.ChestVel, -v108, v108)
    p52.Chest = math.clamp(p52.Chest + p52.ChestVel * v97, 0.05, 0.95)

    local v112 = math.abs(p52.Chest - p52.Net) <= v100

    p52.Catch = math.clamp(p52.Catch + (if v112 then Spec.Gain else -Spec.Drain) * v97, 0, 1)
    p51:PaintReel(p52, v112)

    if p52.Whir then
        local v114 = if v112 then 0.2 else 0
        local Whir = p52.Whir

        Whir.Volume = Whir.Volume + (v114 - p52.Whir.Volume) * math.min(v97 * 8, 1)
    end

    local Icon = p52.Icon

    if Icon then
        local v117 = if v112 then 0 else math.sin(p52.Elapsed * 12) * 8

        Icon.Rotation = Icon.Rotation + (v117 - Icon.Rotation) * math.min(v97 * 10, 1)
    end

    if rawget(p51.Controllers.Boat, "Seat") ~= nil then
        p52.Unseated = 0
    else
        p52.Unseated += v97
    end

    local v121 = os.clock() - p52.StartedAt >= Reel.TimeLimit

    if p52.Catch >= 1 then
        p51:FinishReel(p52, true)
    elseif p52.Catch <= 0 or v121 or p52.Unseated > 0.5 then
        p51:FinishReel(p52, false)
    end
end

function t1.PaintReel(_, p55, p56) -- line: 735
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    local Frame = p55.Frame
    local Bar = Frame:FindFirstChild("Bar")
    local Net2 = Bar and Bar:FindFirstChild("Net")
    local Chest2 = Bar and Bar:FindFirstChild("Chest")
    local Edge, v123

    if Net2 then
        Net2.Position = UDim2.fromScale(Net2.Position.X.Scale, 1 - p55.Net)
        Edge = Net2:FindFirstChild("Edge")

        if Edge and Edge:IsA("UIStroke") then
            v123 = if p56 then v3 else v4
            Edge.Color = v123
        end
    end

    if Chest2 then
        Chest2.Position = UDim2.fromScale(Chest2.Position.X.Scale, 1 - p55.Chest)
    end

    local Catch = Frame:FindFirstChild("Catch")
    local Fill = Catch and Catch:FindFirstChild("Fill")

    if not Fill then
        return
    end

    Fill.Size = UDim2.fromScale(Fill.Size.X.Scale, p55.Catch)

    if p55.Catch < 0.35 then
        Fill.BackgroundColor3 = v2:Lerp(v1, p55.Catch / 0.35)
    else
        Fill.BackgroundColor3 = v1
    end
end

function t1.FadeChest(p57, p58, p59, p60) -- line: 760
    -- upvalues: TweenService (copy)
    p57.ChestLooks = p57.ChestLooks or {}

    for _, v124 in ipairs(p57.ChestTweens or {}) do
        v124:Cancel()
    end

    p57.ChestTweens = {}

    local Descendants = p58:GetDescendants()

    table.insert(Descendants, p58)

    for _, v125 in ipairs(Descendants) do
        local v126 = if v125:IsA("ImageLabel") or v125:IsA("ImageButton") then "ImageTransparency"
            elseif v125:IsA("UIStroke") then "Transparency"
            elseif v125:IsA("GuiObject") then "BackgroundTransparency"
            else nil

        if v126 then
            if p57.ChestLooks[v125] == nil then
                p57.ChestLooks[v125] = v125[v126]
            end

            local v127 = if p59 then 1 else p57.ChestLooks[v125]

            if p60 > 0 then
                local tween = TweenService:Create(v125, TweenInfo.new(p60), {
                    [v126] = v127
                })

                table.insert(p57.ChestTweens, tween)
                tween:Play()
            else
                v125[v126] = v127
            end
        end
    end
end

function t1.FinishReel(p61, p62, p63) -- line: 789
    -- upvalues: TweenService (copy)
    if p62.Done then
        return
    end

    p62.Done = true

    if p62.Connection then
        p62.Connection:Disconnect()
    end

    p61:BindReelInput(false)
    p61:SuppressHud(false)
    p61.Controllers.Boat.InputPaused = false

    if p61.Reel == p62 then
        p61.Reel = nil
    end

    p61.Events.Client("Treasure"):Fire(true, p63 and "Reeled" or "Snapped", p62.Id)

    local Whir = p62.Whir

    if Whir then
        p62.Whir = nil

        local tween = TweenService:Create(Whir, TweenInfo.new(0.25), {
            Volume = 0
        })

        tween.Completed:Connect(function() -- line: 808
            -- upvalues: Whir (copy)
            Whir:Destroy()
        end)
        tween:Play()
    end

    p61.Modules.Sound.Play(if p63 then {
        Name = "WaterPop",
        Volume = 0.4
    } else {
        Name = "FightSnap",
        Volume = 0.45
    })

    local Frame = p62.Frame
    local Bar = Frame:FindFirstChild("Bar")
    local Chest = Bar and Bar:FindFirstChild("Chest")

    if Chest and Chest:IsA("GuiObject") then
        p61:FadeChest(Chest, true, 0.35)

        local tween = TweenService:Create(Chest, TweenInfo.new(0.35, Enum.EasingStyle.Quad, if p63 then Enum.EasingDirection.Out else Enum.EasingDirection.In), {
            Position = UDim2.fromScale(Chest.Position.X.Scale, p63 and -0.15 or 1.15)
        })

        table.insert(p61.ChestTweens, tween)
        tween:Play()
    end

    task.delay(0.35, function() -- line: 826
        -- upvalues: p61 (copy), Frame (copy)
        if not p61.Reel then
            p61:SlideReel(Frame, false)
        end
    end)
end

function t1.Count(p64, p65) -- line: 833
    local v129 = p64.PlayerData:Get()
    local n1 = 0

    for _, v130 in pairs(v129 and v129.Inventory or {}) do
        if type(v130) == "table" and v130.Type == "Treasure" and v130.Name == p65 then
            n1 += type(v130.Data) == "table" and tonumber(v130.Data.Amount) or 1
        end
    end

    return n1
end

function t1.UnbindFathom(p66) -- line: 844
    if p66.Dialog then
        p66.Dialog:Clean()

        if p66.Dialog.Proximity then
            p66.Dialog.Proximity.Clear()
        end

        p66.Dialog = false
    end

    p66.FathomNpc = nil
end

function t1.OnWorld(p67, p68) -- line: 855
    local TreasureConfig = p67.Config.TreasureConfig
    local v132 = p68 and p68:FindFirstChild(TreasureConfig.CoveName)

    p67:SetAway(v132 == nil)

    local v133 = v132 and v132:FindFirstChild(TreasureConfig.NpcName)

    if v133 ~= p67.FathomNpc then
        p67:UnbindFathom()

        if v133 then
            p67:BindFathom(v133)
        end
    end
end

function t1.BindFathom(p69, p70) -- line: 869
    -- upvalues: DPadRight (copy), DPadUp (copy), ButtonB (copy)
    p69.FathomNpc = p70

    local TreasureConfig = p69.Config.TreasureConfig
    local Treasure = p69.Events.Client("Treasure")
    local PearlCost, FathomLines = TreasureConfig.PearlCost, TreasureConfig.FathomLines

    p69.Dialog = p69.Modules.Interaction.Dialog.New(p70):AddHeader({
        Text = FathomLines[1]
    }):AddProximity({
        Name = "TalkProximity",
        ActionText = "Talk",
        ObjectText = "Captain Fathom",
        MaxActivationDistance = 10,
        RequiresLineOfSight = false,
        Parent = p70
    }):AddSelection({
        Text = function() -- Text | line: 887
            -- upvalues: p69 (copy), PearlCost (copy)
            local U2_08 = p69.Config.PolishConfig.U2_08
            local v135 = if U2_08.Enabled then U2_08.TradeText else "Trade %d Doubloons for a Pearl (%d)"

            return string.format(v135, PearlCost, p69:Count("Doubloon"))
        end,
        Button = DPadRight,
        Callback = function(p71) -- Callback | line: 893
            -- upvalues: p69 (copy), Treasure (copy), PearlCost (copy)
            if p69:Count("Doubloon") < PearlCost then
                p71:Talk(string.format("Bring me %d Doubloons, matey!", PearlCost))
            else
                Treasure:Fire(true, "Trade")
                p71:Talk("Let me count those coins...")
            end
        end
    }):AddSelection({
        Text = "Tell me about your treasure",
        Button = DPadUp,
        Callback = function(p72) -- Callback | line: 905
            p72:Talk("Hollowjaw sank it. Now it's rising!")
        end
    }):AddSelection({
        Text = "Goodbye",
        Button = ButtonB,
        Callback = function(p73) -- Callback | line: 912
            p73:Talk("Fair winds, sailor!")
        end
    })

    local v136 = p69.Dialog.Proximity and p69.Dialog.Proximity.Instance

    if v136 and v136:IsA("ProximityPrompt") then
        local Dialog = p69.Dialog

        v136.PromptShown:Connect(function() -- line: 920
            -- upvalues: p69 (copy), FathomLines (copy), Dialog (copy)
            if p69.Dialog == Dialog and Dialog.Default then
                Dialog.Default.HeaderText = FathomLines[p69.Rng:NextInteger(1, #FathomLines)]
            end
        end)
    end
end

function t1.Pearled(p74) -- line: 928
    -- upvalues: Players (copy), FXSprites (copy)
    local U4_04 = p74.Config.PolishConfig.U4_04

    if U4_04.Enabled then
        local Character = Players.LocalPlayer.Character

        Character = Character and (Character:FindFirstChild("RightHand") or Character:FindFirstChild("HumanoidRootPart"))

        if not (Character and Character:IsA("BasePart")) then
            return
        end

        local Part = Instance.new("Part")

        Part.Name = "PearlBurst"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(Character.Position)

        local ParticleEmitter = Instance.new("ParticleEmitter")

        ParticleEmitter.Texture = FXSprites.SoftBall
        ParticleEmitter.Color = ColorSequence.new(U4_04.BeadColor, U4_04.BeadEdge)
        ParticleEmitter.LightEmission = U4_04.Light
        ParticleEmitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, U4_04.BeadSize * 0.2),
            NumberSequenceKeypoint.new(0.45, U4_04.BeadSize),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.7, 0.35),
            NumberSequenceKeypoint.new(1, 1)
        })
        ParticleEmitter.Lifetime = NumberRange.new(U4_04.Life * 0.7, U4_04.Life)
        ParticleEmitter.Speed = NumberRange.new(U4_04.Speed * 0.5, U4_04.Speed)
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter.Acceleration = Vector3.new(0, U4_04.Rise, 0)
        ParticleEmitter.Drag = U4_04.Drag
        ParticleEmitter.Rate = 0
        ParticleEmitter.Parent = Part

        local ParticleEmitter2 = Instance.new("ParticleEmitter")

        ParticleEmitter2.Texture = FXSprites.Spark
        ParticleEmitter2.Color = ColorSequence.new(Color3.new(1, 1, 1))
        ParticleEmitter2.LightEmission = U4_04.Light
        ParticleEmitter2.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.3, U4_04.GlintSize),
            NumberSequenceKeypoint.new(1, 0)
        })
        ParticleEmitter2.Lifetime = NumberRange.new(U4_04.Life * 0.4, U4_04.Life * 0.6)
        ParticleEmitter2.Speed = NumberRange.new(U4_04.Speed * 0.3, U4_04.Speed * 0.6)
        ParticleEmitter2.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter2.Rotation = NumberRange.new(0, 360)
        ParticleEmitter2.RotSpeed = NumberRange.new(-90, 90)
        ParticleEmitter2.Rate = 0
        ParticleEmitter2.Parent = Part
        Part.Parent = workspace
        ParticleEmitter:Emit(U4_04.Beads)
        ParticleEmitter2:Emit(U4_04.Glints)
        task.delay(U4_04.Life + 0.5, function() -- line: 990
            -- upvalues: Part (copy)
            Part:Destroy()
        end)
    end
end

function t1.Init(p75) -- line: 995
    -- upvalues: RunService (copy), PrefabFolder (copy)
    p75.Units = {}
    p75.Rng = Random.new()
    p75.TutorialHidden = false
    p75.Away = false
    p75.Stagger = false
    p75.PromptsDirty = true

    local Folder = Instance.new("Folder")

    Folder.Name = "TreasureBeamsLive"
    Folder.Parent = workspace
    p75.Folder = Folder
    p75.PlayerData:OnUpdate("Tutorial", function(p76) -- line: 1006
        -- upvalues: p75 (copy)
        p75:SetTutorialHidden((tonumber(p76) or 0) < 100)
    end)

    local Treasure = p75.Events.Client("Treasure")

    Treasure:Connect(function(p77, p78, p79) -- line: 1011
        -- upvalues: p75 (copy)
        if p77 == "Spawn" then
            p75:Add(p78, true)
        elseif p77 == "Sync" then
            p75:Clear()

            for _, v137 in ipairs(p78 or {}) do
                p75:Add(v137, false)
            end
        elseif p77 == "Gone" then
            p75:Sink(p78)
        elseif p77 == "Reward" then
            p75:Haul(p78)
        elseif p77 == "Reel" then
            p75:StartReel(p78)
        elseif p77 == "Held" then
            p75:SetHeld(p78, true, p79)
        elseif p77 == "Free" then
            p75:SetHeld(p78, false)
        elseif p77 == "Pearled" then
            p75:Pearled()
        end
    end)
    task.spawn(function() -- line: 1033
        -- upvalues: p75 (copy), Treasure (copy), PrefabFolder (copy)
        p75.Templates = PrefabFolder.Get("TreasureBeams")

        if not p75.Templates then
            warn("treasure_no_templates: Prefabs.Effects.TreasureBeams not found, beams will not draw")
        end

        Treasure:Fire(true, "Sync")
    end)
    RunService.Heartbeat:Connect(function() -- line: 1041
        -- upvalues: p75 (copy)
        if not p75.TutorialHidden and not p75.Away then
            local elapsed = os.clock()
            local ServerTimeNow = workspace:GetServerTimeNow()
            local CurrentCamera = workspace.CurrentCamera
            local v138 = CurrentCamera and CurrentCamera.CFrame

            for _, v139 in pairs(p75.Units) do
                p75:Step(v139, elapsed, nil, ServerTimeNow, v138)
            end

            local v140 = p75:CanReel()
            local v141 = not v140 and p75.Config.PolishConfig.U2_08.Enabled and p75:Riding()

            if not p75.PromptsDirty and v140 == p75.PromptCanReel and v141 == p75.PromptRiding then
                return
            end

            p75.PromptsDirty = false
            p75.PromptCanReel = v140
            p75.PromptRiding = v141

            for _, v142 in pairs(p75.Units) do
                local Prompt = v142.Prompt

                if Prompt then
                    p75:PaintPrompt(v142, Prompt, v140, v141)
                end
            end
        end
    end)
    task.spawn(function() -- line: 1068
        -- upvalues: p75 (copy)
        local Islands = p75.Controllers.Islands
        local v143 = os.clock() + 30

        while not rawget(Islands, "WorldReadyCallbacks") and os.clock() < v143 do
            task.wait(0.2)
        end

        p75.Controllers.Map:OnWorldReady(function(p80) -- line: 1074
            -- upvalues: p75 (copy)
            p75:OnWorld(p80)
        end)
    end)
end

return t1
