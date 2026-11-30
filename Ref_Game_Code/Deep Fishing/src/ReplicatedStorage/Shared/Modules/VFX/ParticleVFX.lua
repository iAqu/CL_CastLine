-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MutationAura = require(script.Parent.MutationAura)
local t1 = {}
local Particles = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder).Get("Particles")

local function inRig(p1, p2) -- line: 30
    local Rig = p2:FindFirstChild("Rig")

    return Rig ~= nil and (p1:IsDescendantOf(Rig))
end

local function thinEmitter(p3, p4) -- line: 40
    p3.Rate *= p4
end

local function scaleEmitter(p5, p6) -- line: 44
    local t2 = {}

    for v1, v2 in ipairs(p5.Size.Keypoints) do
        t2[v1] = NumberSequenceKeypoint.new(v2.Time, v2.Value * p6, v2.Envelope * p6)
    end

    p5.Size = NumberSequence.new(t2)
    p5.Speed = NumberRange.new(p5.Speed.Min * p6, p5.Speed.Max * p6)
    p5.Acceleration *= p6
end

local function collect(p7, p8) -- line: 66
    -- upvalues: scaleEmitter (copy)
    local v3 = p8 and p8.Scale
    local v4 = p8 and p8.Density
    local t3 = {}
    local n1 = 0

    for _, descendant in ipairs(p7:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Rig = p7:FindFirstChild("Rig")

            if Rig == nil or not descendant:IsDescendantOf(Rig) then
                local clone = descendant:Clone()

                clone.Enabled = true

                if v3 and v3 ~= 1 then
                    scaleEmitter(clone, v3)
                end

                if v4 and v4 ~= 1 then
                    clone.Rate *= v4
                end

                table.insert(t3, clone)
                n1 = math.max(n1, clone.Lifetime.Max)
            end
        end
    end

    return t3, n1
end

function t1.Play(p9, p10, p11) -- line: 90
    -- upvalues: Debris (copy), collect (copy)
    if not p9 or not p10 then
        return nil
    end

    local v5, v6 = collect(p10, nil)

    if #v5 == 0 then
        return nil
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Name = "VFX_" .. p10.Name

    for _, v7 in ipairs(v5) do
        v7.Parent = Attachment
    end

    Attachment.Parent = p9
    task.delay(p11, function() -- line: 107
        -- upvalues: v6 (copy), Attachment (copy), Debris (copy)
        if Attachment.Parent then
            for _, child in ipairs(Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false
                end
            end

            Debris:AddItem(Attachment, v6 + 0.25)
        end
    end)

    return Attachment
end

function t1.Attach(p12, p13, p14) -- line: 132
    -- upvalues: collect (copy)
    if not p12 or not p13 then
        return nil
    end

    local v8 = collect(p13, p14)

    if #v8 == 0 then
        return nil
    end

    if not (p14 and p14.Spread) then
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "VFX_" .. p13.Name

        for _, v9 in ipairs(v8) do
            v9.Parent = Attachment
        end

        Attachment.Parent = p12

        return Attachment
    end

    for _, v10 in ipairs(v8) do
        v10.Name = string.format("VFX_%s_%s", p13.Name, v10.Name)
        v10.Parent = p12
    end

    return p12
end

function t1.Wear(p15, p16, p17) -- line: 188
    -- upvalues: MutationAura (copy), scaleEmitter (copy)
    if not p15 or not p16 then
        return false
    end

    local v11 = "VFX_" .. p16.Name

    for _, child in ipairs(p15:GetChildren()) do
        if child.Name == v11 or child.Name:sub(1, #v11 + 1) == v11 .. "_" then
            return false
        end
    end

    local Size = p15.Size
    local v12 = (Size.X * Size.Y * Size.Z) ^ 0.3333333333333333 / 3.12
    local v14 = p17 and p17.Base or 1
    local v13 = p17 and p17.Exponent or 0.6
    local v16 = math.clamp(v12 ^ v13, 0.7, 2.4) * v14
    local v18 = math.clamp(v12 ^ 0.8, 0.7, 3.5) * v14
    local v20 = math.clamp(v12 ^ 0.6, 0.75, 1.8) * (p17 and p17.Density or 1)
    local Attachment

    for _, descendant in ipairs(p16:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Rig = p16:FindFirstChild("Rig")

            if Rig == nil or not descendant:IsDescendantOf(Rig) then
                local clone = descendant:Clone()

                clone.Enabled = true

                if descendant:FindFirstAncestorWhichIsA("Attachment") then
                    scaleEmitter(clone, v18)

                    if not Attachment then
                        Attachment = Instance.new("Attachment")
                        Attachment.Name = v11 .. "_Core"
                        Attachment.Parent = p15
                    end

                    clone.Parent = Attachment
                else
                    scaleEmitter(clone, v16)
                    clone.Rate *= v20
                    clone.Name = string.format("%s_%s", v11, clone.Name)
                    clone.Parent = p15
                end
            end
        end
    end

    MutationAura.Wear(p15, p16, v14)

    return true
end

function t1.Unwear(p18) -- line: 236
    -- upvalues: MutationAura (copy)
    if not p18 then
        return
    end

    for _, child in ipairs(p18:GetChildren()) do
        if child.Name:sub(1, 4) == "VFX_" then
            if child:IsA("ParticleEmitter") or child:IsA("Beam") then
                child.Enabled = false
            elseif child:IsA("Attachment") then
                for _, child in ipairs(child:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false
                    end
                end
            end
        end
    end

    MutationAura.Stop(p18)
end

function t1.Effect(p19) -- line: 257
    -- upvalues: Particles (copy)
    local VFX = Particles:FindFirstChild("VFX")

    return VFX and VFX:FindFirstChild(p19)
end

function t1.Mutation(p20) -- line: 264
    -- upvalues: Particles (copy)
    if not p20 then
        return nil
    end

    local Mutations = Particles:FindFirstChild("Mutations")

    return Mutations and Mutations:FindFirstChild(p20)
end

return t1
