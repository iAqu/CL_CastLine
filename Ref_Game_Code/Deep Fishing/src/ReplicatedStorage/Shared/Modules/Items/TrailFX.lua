-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TrailConfig = require(ReplicatedStorage.Shared.Config.TrailConfig)
local t1 = {}

t1.__index = t1
t1.ROOT_NAME = "TrailFX"

local function folder() -- line: 25
    -- upvalues: ReplicatedStorage (copy)
    local Prefabs = ReplicatedStorage:FindFirstChild("Prefabs")
    local Effects = Prefabs and Prefabs:FindFirstChild("Effects")

    return Effects and Effects:FindFirstChild("Trails")
end

local function scaleSequence(p1, p2) -- line: 31
    local t2 = {}

    for _, v1 in p1.Keypoints do
        table.insert(t2, NumberSequenceKeypoint.new(v1.Time, v1.Value * p2, v1.Envelope * p2))
    end

    return NumberSequence.new(t2)
end

function t1.Attach(p3, p4) -- line: 39
    -- upvalues: ReplicatedStorage (copy), TrailConfig (copy), t1 (copy)
    local v4 = TrailConfig.Get(p4)
    local Prefabs = ReplicatedStorage:FindFirstChild("Prefabs")
    local Effects = Prefabs and Prefabs:FindFirstChild("Effects")
    local Trails = Effects and Effects:FindFirstChild("Trails")
    local v5 = v4 and Trails and Trails:FindFirstChild(v4.Effect)

    if not v5 or not p3 then
        return nil
    end

    local clone = v5:Clone()

    clone.Name = t1.ROOT_NAME

    local v6 = setmetatable({
        Scale = 1,
        Stopped = false,
        Name = p4,
        Part = p3,
        Root = clone,
        Emitters = {},
        Bursts = {},
        Nested = {},
        Dir = p3.CFrame.LookVector
    }, t1)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            if descendant:GetAttribute("EmitCount") then
                descendant.Enabled = false
                table.insert(v6.Bursts, descendant)
            else
                table.insert(v6.Emitters, {
                    Emitter = descendant,
                    Size = descendant.Size,
                    Speed = descendant.Speed
                })
            end
        elseif descendant:IsA("Attachment") then
            table.insert(v6.Nested, {
                Attachment = descendant,
                Position = descendant.Position
            })
        end
    end

    clone.Parent = p3
    v6:Step(Vector3.new(0, 0, 0), 1)

    return v6
end

function t1.Launch(p5) -- line: 78
    for _, v7 in p5.Bursts do
        local v8 = tonumber(v7:GetAttribute("EmitCount")) or 1
        local v9 = tonumber(v7:GetAttribute("EmitDelay")) or 0

        task.delay(v9, function() -- line: 82
            -- upvalues: p5 (copy), v7 (copy), v8 (copy)
            if not v7.Parent or p5.Stopped then
                return
            end

            v7:Emit(v8)
        end)
    end
end

function t1.SetScale(p6, p7) -- line: 90
    -- upvalues: scaleSequence (copy)
    if math.abs(p7 - p6.Scale) < 0.01 then
        return
    end

    p6.Scale = p7

    for _, v11 in p6.Emitters do
        v11.Emitter.Size = scaleSequence(v11.Size, p7)
        v11.Emitter.Speed = NumberRange.new(v11.Speed.Min * p7, v11.Speed.Max * p7)
    end

    for _, v12 in p6.Nested do
        v12.Attachment.Position = v12.Position * p7
    end
end

function t1.Step(p8, p9, p10) -- line: 104
    local v13 = true

    if p8.Stopped then
    elseif p8.Root.Parent then
        if p9.Magnitude > 0.1 then
            p8.Dir = p9.Unit
        end

        v13 = false
    end

    if v13 then
        return
    end

    local Dir = p8.Dir
    local v14 = p8.Up or Vector3.new(0, 1, 0)
    local v15 = v14 - Dir * v14:Dot(Dir)

    if v15.Magnitude < 0.001 then
        v15 = Vector3.new(0, 1, 0) - Dir * Dir.Y

        if v15.Magnitude < 0.001 then
            v15 = Vector3.new(1, 0, 0) - Dir * Dir.X
        end
    end

    local Unit = v15.Unit

    p8.Up = Unit
    p8.Root.WorldCFrame = CFrame.fromMatrix(p8.Part.Position, Dir, Unit)
    p8:SetScale(p10 or 1)
end

function t1.Stop(p11) -- line: 129
    if p11.Stopped then
        return
    end

    p11.Stopped = true

    for _, v16 in p11.Emitters do
        v16.Emitter.Enabled = false
        v16.Emitter.TimeScale = 6
    end

    local Root = p11.Root

    task.delay(1.6, function() -- line: 140
        -- upvalues: Root (copy)
        Root:Destroy()
    end)
end

return t1
