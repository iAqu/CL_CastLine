-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Kit = require(script.Parent.Kit)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(225, 245, 255)

function t1.new(p1) -- line: 20
    -- upvalues: t1 (copy)
    local self = setmetatable({}, t1)

    self.T = p1
    self.D = p1.D

    local Controllers = p1.Cutscene.Controllers

    self.Cinematic = Controllers and Controllers.ThrowCinematic
    self.Effects = self.Cinematic and self.Cinematic.Sub and self.Cinematic.Sub.Effects

    if not self.Effects then
        warn("[Trailer] ThrowCinematic.Effects not reachable -- cast effects are skipped")
    end

    return self
end

local function call(p2, p3, ...) -- line: 33
    local Effects = p2.Effects

    if Effects and Effects[p3] then
        local v3 = Effects[p3]
        local ok, result = pcall(v3, Effects, ...)

        if ok then
            return result
        end

        warn(string.format("[Trailer] Effects:%s failed: %s", p3, (tostring(result))))
    end

    return nil
end

function t1.Splash(p4, p5, p6, p7, p8) -- line: 47
    -- upvalues: call (copy)
    call(p4, "Splash", p5, p6, p7, p8)
end

function t1.Breach(p9, p10, p11, p12) -- line: 52
    -- upvalues: v1 (copy), call (copy)
    call(p9, "Breach", p10, p11, p12 or v1)
end

function t1.Hook(p13, p14, p15, p16, p17, p18) -- line: 57
    -- upvalues: call (copy)
    local v4 = p14 and p14.PrimaryPart

    if not v4 then
        return
    end

    call(p13, "HookBurst", v4, p15, p16, p17 == true, p18 or 1)
    task.delay(0.07, function() -- line: 63
        -- upvalues: p13 (copy), p14 (copy), p15 (copy), p16 (copy), v4 (copy), call (copy)
        if v4.Parent then
            call(p13, "HookFlash", p14, p15, p16)
        end
    end)
end

function t1.Discovery(p19, p20) -- line: 71
    -- upvalues: call (copy)
    local v5 = p20 and p20.PrimaryPart

    if v5 then
        call(p19, "DiscoveryBurst", v5)
    end
end

function t1.CatchText(p21, p22, p23, p24) -- line: 79
    -- upvalues: call (copy)
    local v6 = p23 and p23.PrimaryPart

    if v6 then
        call(p21, "ShowCatchText", p22, v6, p24)
    end
end

function t1.CatchTextAt(p25, p26, p27, p28, p29) -- line: 88
    -- upvalues: Debris (copy), call (copy)
    local Part = Instance.new("Part")

    Part.Name = "CatchTextAnchor"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.CFrame = CFrame.new(p27)
    Part.Parent = p28
    call(p25, "ShowCatchText", p26, Part, p29)
    Debris:AddItem(Part, 1.3)
end

function t1.RarityColor(p30, p31) -- line: 103
    -- upvalues: call (copy)
    return call(p30, "RarityVFXColor", p31) or Color3.new(1, 1, 1)
end

function t1.Sting(p32, p33) -- line: 107
    -- upvalues: call (copy)
    call(p32, "PlayRaritySting", p33)
end

function t1.PerfectFire(p34, p35, p36) -- line: 111
    -- upvalues: call (copy)
    if p35 then
        call(p34, "StartPerfectFire", p35)
        call(p34, "ScalePerfectFire", p36 or 1)
    else
        call(p34, "StopPerfectFire")
    end
end

function t1:Submerge(p38) -- line: 122
    -- upvalues: call (copy)
    if not p38 or self.Submerged then
        if not p38 then
            self.Submerged = false
        end
    else
        self.Submerged = true
        self.D:Track(function() -- line: 125
            -- upvalues: self (copy), call (copy)
            if self.Submerged then
                self.Submerged = false
                call(self, "SetSubmerged", false)
            end
        end)
    end

    call(self, "SetSubmerged", p38)
end

function t1.Depth(p39, p40) -- line: 137
    -- upvalues: call (copy)
    call(p39, "UpdateDepthLook", p40)
end

function t1:Bubbles(p42, p43, p44, p45) -- line: 142
    -- upvalues: Kit (copy), v1 (copy)
    local v7 = self.D:Anchor(p42, 3)
    local v8 = self.D:Emitter(v7, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.5,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 10, 0),
        Drag = 1.2,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.6, 1.4),
        Speed = NumberRange.new(2, 6 * (p44 or 1)),
        SpreadAngle = Vector2.new(180, 180),
        Size = Kit.seq({
            {
                0,
                0.15 * (p45 or 1)
            },
            {
                0.5,
                0.45 * (p45 or 1)
            },
            {
                1,
                0.1 * (p45 or 1)
            }
        }),
        Transparency = Kit.seq({
            { 0, 0.2 },
            { 1, 1 }
        })
    })

    v8:Emit(p43)

    return v8
end

function t1:BubbleTrail(p47, p48, p49) -- line: 162
    -- upvalues: Kit (copy), v1 (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p47

    return self.D:Emitter(Attachment, {
        Texture = "rbxassetid://77024587778878",
        LightEmission = 0.5,
        LightInfluence = 0,
        Acceleration = Vector3.new(0, 6, 0),
        Enabled = true,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.8, 1.6),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(30, 30),
        Size = Kit.seq({
            {
                0,
                0.1 * (p49 or 1)
            },
            {
                1,
                0.3 * (p49 or 1)
            }
        }),
        Transparency = Kit.seq({
            { 0, 0.3 },
            { 1, 1 }
        }),
        Rate = p48
    })
end

function t1:MarineSnow(p51, p52) -- line: 182
    -- upvalues: Debris (copy), Kit (copy)
    local v9 = self.D:Anchor(p51())
    local Parent = v9.Parent

    Parent.Size = Vector3.new(40, 30, 40)

    local v10 = self.D:Emitter(v9, {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        LightEmission = 0.4,
        LightInfluence = 0,
        Enabled = true,
        Color = ColorSequence.new(Color3.fromRGB(200, 235, 255)),
        Lifetime = NumberRange.new(2, 3.5),
        Speed = NumberRange.new(0.2, 0.8),
        SpreadAngle = Vector2.new(180, 180),
        Size = Kit.seq({
            { 0, 0 },
            { 0.2, 0.18 },
            { 0.8, 0.12 },
            { 1, 0 }
        }),
        Transparency = Kit.seq({
            { 0, 0.4 },
            { 1, 1 }
        }),
        Rate = p52 or 40,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    })
    local v11 = self.D:OnStep(function() -- line: 201
        -- upvalues: p51 (copy), Parent (copy)
        if Parent.Parent then
            Parent.CFrame = CFrame.new(p51())
        end
    end)

    return function() -- line: 206
        -- upvalues: Parent (copy), v10 (copy), v11 (copy), Debris (copy)
        v11()
        v10.Enabled = false
        Debris:AddItem(Parent, 4)
    end
end

function t1:RodGlints(p54, p55) -- line: 214
    -- upvalues: Debris (copy), Kit (copy)
    local Handle = p54 and p54:FindFirstChild("Handle")

    if Handle and Handle:IsA("BasePart") then
        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Handle
        Debris:AddItem(Attachment, 1.5)
        self.D:Emitter(Attachment, {
            Texture = "rbxassetid://122774206578249",
            LightEmission = 1,
            LightInfluence = 0,
            Drag = 3,
            Color = ColorSequence.new(Color3.new(1, 1, 1), p55),
            Lifetime = NumberRange.new(0.35, 0.7),
            Speed = NumberRange.new(4, 10),
            SpreadAngle = Vector2.new(180, 180),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-180, 180),
            Size = Kit.seq({
                { 0, 0.2 },
                { 0.3, 0.55 },
                { 1, 0 }
            }),
            Transparency = Kit.seq({
                { 0, 0 },
                { 0.7, 0.3 },
                { 1, 1 }
            })
        }):Emit(14)
        self.D:Emitter(Attachment, {
            Texture = "rbxassetid://10176632695",
            LightEmission = 1,
            LightInfluence = 0,
            LockedToPart = true,
            Color = ColorSequence.new(p55),
            Lifetime = NumberRange.new(0.4),
            Speed = NumberRange.new(0),
            Size = Kit.seq({
                { 0, 0.5 },
                { 1, 4.5 }
            }),
            Transparency = Kit.seq({
                { 0, 0.1 },
                { 1, 1 }
            })
        }):Emit(1)
    end
end

function t1:SpeedStreaks(p57, p58) -- line: 252
    -- upvalues: Debris (copy), Kit (copy)
    local Part = Instance.new("Part")

    Part.Name = "Streaks"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(26, 16, 2)
    Part.Parent = self.D.Folder

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Part

    local v12 = self.D:Emitter(Attachment, {
        Texture = "rbxassetid://10439119562",
        LightEmission = 0.6,
        LightInfluence = 0,
        Enabled = true,
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Back,
        Lifetime = NumberRange.new(0.12, 0.22),
        Speed = NumberRange.new(160, 240),
        Size = Kit.seq({
            { 0, 0.35 },
            { 1, 0.1 }
        }),
        Transparency = Kit.seq({
            { 0, 0.55 },
            { 1, 1 }
        }),
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        Rate = p58
    })
    local v13 = self.D:OnStep(function() -- line: 280
        -- upvalues: p57 (copy), Part (copy)
        Part.CFrame = p57()
    end)

    return function() -- line: 283
        -- upvalues: Part (copy), v12 (copy), v13 (copy), Debris (copy)
        v13()
        v12.Enabled = false
        Debris:AddItem(Part, 0.5)
    end
end

function t1:Mist(p60, p61, p62) -- line: 291
    -- upvalues: Kit (copy), v1 (copy)
    local v14 = self.D:Anchor(p60, 5)

    self.D:Emitter(v14, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.15,
        Drag = 1,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(p61 * 4, p61 * 10),
        SpreadAngle = Vector2.new(180, 30),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-30, 30),
        Size = Kit.seq({
            {
                0,
                p61 * 6
            },
            {
                1,
                p61 * 18
            }
        }),
        Transparency = Kit.seq({
            { 0, 0.5 },
            { 1, 1 }
        })
    }):Emit(p62 or 10)
end

function t1:Pour(p64, p65, p66) -- line: 310
    -- upvalues: Kit (copy), v1 (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = p64

    return self.D:Emitter(Attachment, {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        LightEmission = 0.2,
        Acceleration = Vector3.new(0, -70, 0),
        Enabled = true,
        Color = ColorSequence.new(v1),
        Lifetime = NumberRange.new(0.8, 1.3),
        Speed = NumberRange.new(2, 6),
        SpreadAngle = Vector2.new(60, 60),
        Rotation = NumberRange.new(0, 360),
        Size = Kit.seq({
            {
                0,
                p65 * 2
            },
            {
                1,
                p65 * 4
            }
        }),
        Transparency = Kit.seq({
            { 0, 0.45 },
            { 1, 1 }
        }),
        Shape = Enum.ParticleEmitterShape.Box,
        Rate = p66
    })
end

return t1
