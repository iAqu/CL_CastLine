-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local FXSprites = require(ReplicatedStorage.Shared.Modules.VFX.FXSprites)
local Sequence = require(ReplicatedStorage.Shared.Modules.VFX.Procedural).Sequence
local t1 = {}
local v1 = Color3.fromRGB(255, 248, 225)
local v2 = Color3.fromRGB(255, 214, 130)

local function emitter(p1, p2) -- line: 31
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(0, 0)

    for v3, v4 in pairs(p2) do
        ParticleEmitter[v3] = v4
    end

    ParticleEmitter.Parent = p1

    return ParticleEmitter
end

local function ownedSet(p3) -- line: 46
    local t2 = {}

    for v5 in pairs(p3 and p3.Rods or {}) do
        t2[v5] = true
    end

    return t2
end

function t1.Seed(p4) -- line: 56
    -- upvalues: ownedSet (copy)
    local v6 = p4.PlayerData:Get()

    if v6 and v6.RodEquipped then
        if p4.RodShown == nil then
            p4.RodShown = v6.RodEquipped
        end

        if p4.RodOwned == nil then
            p4.RodOwned = ownedSet(v6)
        end

        if p4.SkinShown == nil then
            p4.SkinShown = p4.Content.Item.Skin:GetShown(v6) or ""
        end

        return true
    end

    return false
end

function t1.Init(p5) -- line: 73
    -- upvalues: ownedSet (copy)
    p5.RodShown = nil
    p5.RodOwned = nil
    p5.RodBought = nil
    p5.RodToken = 0
    task.spawn(function() -- line: 78
        -- upvalues: p5 (copy)
        while not p5:Seed() do
            task.wait(0.5)
        end
    end)
    p5.PlayerData:OnUpdate("Rods", function() -- line: 83
        -- upvalues: p5 (copy), ownedSet (copy)
        local v7 = ownedSet(p5.PlayerData:Get())

        if p5.RodOwned then
            for v8 in pairs(v7) do
                if not p5.RodOwned[v8] then
                    p5.RodBought = v8
                end
            end
        end

        p5.RodOwned = v7
    end)
    p5.PlayerData:OnUpdate("RodEquipped", function() -- line: 94
        -- upvalues: p5 (copy)
        local v9 = p5.PlayerData:Get()
        local v10 = v9 and v9.RodEquipped
        local v11

        if not v10 or v10 == p5.RodShown then
            return
        else
            v11 = p5.RodBought == v10
        end

        p5.RodBought = nil

        if p5.RodShown ~= nil then
            p5.RodShown = v10
            p5:Await(v10, v11)
        else
            p5.RodShown = v10
        end
    end)

    local function onSkinChanged() -- line: 116
        -- upvalues: p5 (copy)
        local v13 = p5.PlayerData:Get()
        local v14 = if v13 then p5.Content.Item.Skin:GetShown(v13) or "" else nil

        if v14 == nil or v14 == p5.SkinShown then
            return
        end

        local v15 = p5.SkinShown == nil

        p5.SkinShown = v14

        local P13 = p5.Config.PolishConfig.P13
        local v16, v17

        if v15 then
            v17 = true
        elseif not P13.Enabled or v14 == "" then
            v17 = true
        elseif v13.RodEquipped then
            local v18 = p5.Content.Item.Skin.Items[v14]

            v16 = v18 and v18.Rarity
            v17 = false
        else
            v17 = true
        end

        if v17 then
            return
        end

        local v19 = if v16 then p5.Controllers.ThrowCinematic.Sub.Effects:RarityVFXColor(v16) else nil

        p5:Await(v13.RodEquipped, v16 ~= nil and P13.Full[v16] == true, v19)
    end

    p5.PlayerData:OnUpdate("SkinEquipped", onSkinChanged)
    p5.PlayerData:OnUpdate("SkinDisplayed", onSkinChanged)
end

function t1.PanelsOpen(p6) -- line: 137
    local v21 = p6.UI and p6.UI.Manager
    local v22 = v21 and v21.Opened

    return v22 ~= nil and #v22.Frames > 0
end

function t1.Await(p7, p8, p9, p10) -- line: 144
    -- upvalues: Players (copy)
    p7.RodToken += 1

    local RodToken = p7.RodToken

    task.spawn(function() -- line: 147
        -- upvalues: p7 (copy), p8 (copy), p9 (copy), p10 (copy), RodToken (copy), Players (copy)
        local v23 = os.clock() + 90

        while os.clock() < v23 and RodToken == p7.RodToken do
            local Character = Players.LocalPlayer.Character
            local v24 = Character and Character:FindFirstChild(p8)
            local ThrowCinematic = rawget(p7.Controllers, "ThrowCinematic")
            local v25 = ThrowCinematic and ThrowCinematic.Active

            if v24 and v24:IsA("Tool") and not p7:PanelsOpen() and not v25 then
                task.wait(0.2)

                if RodToken == p7.RodToken and v24.Parent == Character then
                    p7:Play(v24, p9, p10)
                end

                return
            end

            task.wait(0.25)
        end
    end)
end

function t1.Play(p11, p12, p13, p14) -- line: 166
    -- upvalues: Debris (copy), RunService (copy), FXSprites (copy), Sequence (copy), v1 (copy), v2 (copy), emitter (copy)
    local v26 = p14 or v2
    local Handle = p12:FindFirstChild("Handle")
    local v27 = p12:FindFirstChild("VFXTip", true) or p12:FindFirstChild("RodAttachment", true)

    if not (Handle and Handle:IsA("BasePart") and v27 and v27:IsA("Attachment") and v27.Parent and v27.Parent:IsA("BasePart")) then
        return
    end

    local Parent = v27.Parent
    local Magnitude = (v27.WorldPosition - Handle.Position).Magnitude

    if Magnitude < 0.5 then
        return
    end

    p11.Modules.Sound.Play("RodEquipShing")

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "RodShine"
    Attachment.Parent = Parent
    Attachment.WorldPosition = Handle.Position

    local v28 = emitter(Attachment, {
        ZOffset = 0.5,
        Rate = 90,
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(v1, v26),
        Lifetime = NumberRange.new(0.12, 0.18),
        Rotation = NumberRange.new(0, 90),
        Size = Sequence({
            {
                0,
                0.07 * Magnitude
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0.05 },
            { 1, 0.7 }
        })
    })
    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "RodShineTip"
    Attachment2.Parent = Parent
    Attachment2.WorldPosition = v27.WorldPosition

    local v29 = (if p13 then 0.45 else 0.3) * Magnitude
    local v30 = emitter(Attachment2, {
        ZOffset = 1,
        Texture = FXSprites.Spark,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.4),
        Rotation = NumberRange.new(0),
        Size = Sequence({
            { 0, 0 },
            { 0.2, v29 },
            {
                0.45,
                v29 * 0.35
            },
            { 1, 0 }
        }),
        Transparency = Sequence({
            { 0, 0 },
            { 0.6, 0.3 },
            { 1, 1 }
        })
    })
    local elapsed = os.clock()
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 214
        -- upvalues: p13 (copy), Handle (copy), Magnitude (copy), Attachment (copy), v28 (copy), Attachment2 (copy), v30 (copy), elapsed (copy), connection (ref), v27 (copy), v26 (copy), FXSprites (copy), Sequence (copy), v1 (copy), emitter (copy)
        local v31 = (os.clock() - elapsed) / 0.32

        if not Attachment.Parent or not Handle.Parent or not v27.Parent then
            connection:Disconnect()

            return
        end

        local v32 = 1 - (1 - math.min(v31, 1)) ^ 2

        Attachment.WorldPosition = Handle.Position:Lerp(v27.WorldPosition, v32)

        if not (v31 < 1) then
            connection:Disconnect()
            v28.Enabled = false
            v30:Emit(1)
            task.delay(0.07, function() -- line: 229
                -- upvalues: v30 (copy)
                if v30.Parent then
                    v30.Rotation = NumberRange.new(45)
                    v30:Emit(1)
                end
            end)

            if p13 then
                emitter(Attachment2, {
                    LightEmission = 0.7,
                    Texture = FXSprites.Ripple,
                    Orientation = Enum.ParticleOrientation.FacingCamera,
                    Color = ColorSequence.new(v26),
                    Lifetime = NumberRange.new(0.45),
                    Size = Sequence({
                        {
                            0,
                            0.1 * Magnitude
                        },
                        {
                            1,
                            0.9 * Magnitude
                        }
                    }),
                    Transparency = Sequence({
                        { 0, 0.3 },
                        { 1, 1 }
                    })
                }):Emit(1)
                emitter(Attachment2, {
                    LockedToPart = false,
                    Drag = 4,
                    Texture = FXSprites.Spark,
                    Color = ColorSequence.new(v1, v26),
                    SpreadAngle = Vector2.new(180, 180),
                    Speed = NumberRange.new(2, 5),
                    Lifetime = NumberRange.new(0.4, 0.7),
                    Rotation = NumberRange.new(0, 90),
                    Size = Sequence({
                        {
                            0,
                            0.08 * Magnitude
                        },
                        { 1, 0 }
                    })
                }):Emit(10)
            end
        end
    end)
    Debris:AddItem(Attachment, 1.5)
    Debris:AddItem(Attachment2, 1.5)
end

return t1
