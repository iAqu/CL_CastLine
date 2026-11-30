-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Kit = require(script.Kit)
local t1 = {}
local t2 = {}

for _, child in ipairs(script:GetChildren()) do
    if child:IsA("ModuleScript") and child.Name ~= "Kit" then
        local _require = require
        local ok, result = pcall(_require, child)

        if ok and type(result) == "table" then
            t2[child.Name] = result
        else
            warn(string.format("[AbilityFX] %s failed to load: %s", child.Name, (tostring(result))))
        end
    end
end

local function run(p1, p2, ...) -- line: 40
    local v1 = p1[p2]

    if not v1 then
        return true
    end

    local ok, result = pcall(v1, ...)

    if not ok then
        warn(string.format("[AbilityFX] %s failed: %s", p2, (tostring(result))))
    end

    return ok
end

local function rodOf(p3) -- line: 52
    local Tool = p3:FindFirstChildOfClass("Tool")

    if not Tool then
        return nil, nil
    end

    for _, descendant in ipairs(Tool:GetDescendants()) do
        if descendant:IsA("Attachment") and descendant.Name == "RodAttachment" and descendant.Parent and descendant.Parent:IsA("BasePart") then
            return descendant.Parent, descendant
        end
    end

    local Handle = Tool:FindFirstChild("Handle")

    if not (Handle and Handle:IsA("BasePart")) then
        return nil, nil
    end

    return Handle, nil
end

local function rodLine(p4, p5, p6) -- line: 69
    -- upvalues: Kit (copy)
    if not p4 then
        return nil
    end

    local Tool = p4:FindFirstAncestorOfClass("Tool")
    local Handle = Tool and Tool:FindFirstChild("Handle")
    local Position = if not (Handle and Handle:IsA("BasePart")) then p4.Position else Handle.Position
    local v2 = if p5 then p5.WorldPosition else p4.Position + p4.CFrame.UpVector * p4.Size.Y * 0.5
    local v3 = v2 - Position

    if v3.Magnitude < 0.5 then
        return nil
    end

    local AbilityRodLine = Kit.Block("AbilityRodLine")

    AbilityRodLine.Anchored = false
    AbilityRodLine.Transparency = 1
    AbilityRodLine.Size = Vector3.new(0.3, 0.3, v3.Magnitude)
    AbilityRodLine.CFrame = CFrame.lookAt(Position:Lerp(v2, 0.5), v2)

    local WeldConstraint = Instance.new("WeldConstraint")

    WeldConstraint.Part0 = p4
    WeldConstraint.Part1 = AbilityRodLine
    WeldConstraint.Parent = AbilityRodLine
    AbilityRodLine.Parent = p6

    return AbilityRodLine
end

local function groundBelow(p7, p8) -- line: 94
    local v4 = RaycastParams.new()

    v4.FilterType = Enum.RaycastFilterType.Exclude
    v4.FilterDescendantsInstances = { p8 }

    local v5 = workspace:Raycast(p7.Position, Vector3.new(0, -14, 0), v4)

    if v5 then
        return v5.Position
    end

    return p7.Position - Vector3.new(0, 3, 0)
end

function t1.Charge(p9, p10) -- line: 102
    -- upvalues: Players (copy), Kit (copy), t2 (copy), run (copy), rodOf (copy), rodLine (copy), groundBelow (copy)
    p9:StopCharge()

    local v6 = t2[p10]
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if v6 and v6.Charge and Character and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        local Folder = Instance.new("Folder")

        Folder.Name = "AbilityChargeFX"
        Folder.Parent = workspace

        local v7, v8 = rodOf(Character)
        local t3 = {
            Name = p10,
            Kind = v6,
            Character = Character,
            Root = HumanoidRootPart,
            Rod = v7,
            Tip = v8,
            Line = rodLine(v7, v8, Folder),
            Ground = groundBelow(HumanoidRootPart, Character),
            Folder = Folder,
            Tier = Kit.TierScale(),
            Live = {}
        }

        t3.Alive = function() -- line: 127
            -- upvalues: p9 (copy), Folder (copy), t3 (copy), HumanoidRootPart (copy)
            if p9.ChargeRun ~= t3 or HumanoidRootPart.Parent == nil then
                return false
            end

            return Folder.Parent ~= nil
        end

        t3.Gone = HumanoidRootPart.AncestryChanged:Connect(function() -- line: 130
            -- upvalues: p9 (copy), t3 (copy), HumanoidRootPart (copy)
            if p9.ChargeRun == t3 and not HumanoidRootPart:IsDescendantOf(workspace) then
                p9:StopCharge()
            end
        end)
        p9.ChargeRun = t3
        run(v6, "Charge", p9, t3)
    end
end

function t1.StopCharge(p11) -- line: 139
    -- upvalues: Debris (copy), run (copy)
    local ChargeRun = p11.ChargeRun

    if not ChargeRun then
        return
    end

    p11.ChargeRun = false

    if ChargeRun.Gone then
        ChargeRun.Gone:Disconnect()
    end

    for _, v9 in ipairs(ChargeRun.Live) do
        v9.Enabled = false

        if not v9:IsDescendantOf(ChargeRun.Folder) then
            Debris:AddItem(v9, 1.6)
        end
    end

    run(ChargeRun.Kind, "Release", p11, ChargeRun)
    Debris:AddItem(ChargeRun.Folder, 1.6)
end

function t1.Begin(p12, p13) -- line: 158
    -- upvalues: RunService (copy), Sea (copy), Kit (copy), t2 (copy), run (copy)
    p12:Finish()

    local v10 = type(p13) == "table"
    local Simple = if v10 then rawget(p12.Cinematic, "Simple") else nil

    if not v10 or Simple then
        return
    end

    local v11 = t2[p13.ability]
    local bait = p13.bait

    if v11 and typeof(bait) == "Instance" and bait:IsA("BasePart") then
        local Folder = Instance.new("Folder")

        Folder.Name = "AbilityCastFX"
        Folder.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "AbilityCast"
        Attachment.Parent = bait

        local v12 = ((if typeof(p13.landing) == "Vector3" then p13.landing else bait.Position) - bait.Position) * Vector3.new(1, 0, 1)
        local v13 = if v12.Magnitude > 1 then v12.Unit else Sea.CAST_AXIS
        local t4 = {
            Scale = 0,
            Landed = false,
            LandedAt = 0,
            Paid = false,
            PayDue = false,
            Velocity = Vector3.new(0, 0, 0),
            Name = p13.ability,
            Kind = v11,
            Bait = bait,
            Att = Attachment,
            Folder = Folder,
            Dir = v13,
            Right = v13:Cross((Vector3.new(0, 1, 0))).Unit,
            SurfaceY = Sea.SurfaceY() + 0.05,
            Diameter = math.max(bait.Size.X, 0.5),
            Tier = Kit.TierScale(),
            LastPosition = bait.Position,
            Emitters = {},
            Sized = {}
        }

        t4.Alive = function() -- line: 198
            -- upvalues: p12 (copy), t4 (copy)
            return p12.CastRun == t4
        end

        p12.CastRun = t4

        if run(v11, "Flight", p12, t4) then
            p12:Rescale(t4, 1)
            t4.Conn = RunService.Heartbeat:Connect(function(p14) -- line: 207
                -- upvalues: p12 (copy), t4 (copy)
                p12:Step(t4, p14)
            end)

            return
        end

        p12:Finish()
    end
end

function t1.Rescale(_, p16, p17) -- line: 212
    local v14 = math.clamp(p17, 1, 16)
    local v15 = p16.Scale > 0
    local v16 = if v15 then math.abs(v14 - p16.Scale) / p16.Scale < 0.08 else nil

    if v15 and v16 then
        return
    end

    p16.Scale = v14

    local v18 = p16.Diameter * v14

    for _, v19 in ipairs(p16.Sized) do
        v19(v14, v18)
    end
end

function t1.Step(p18, p19, p20) -- line: 224
    -- upvalues: run (copy)
    local Bait = p19.Bait
    local Cinematic = p18.Cinematic
    local elapsed, Position

    if not Bait.Parent or rawget(Cinematic, "ActiveBait") ~= Bait or not Cinematic.Active or rawget(Cinematic, "Returning") then
        p18:Finish()

        return
    else
        elapsed = os.clock()
        Position = Bait.Position

        if p20 > 0 then
            p19.Velocity = (Position - p19.LastPosition) / p20
        end
    end

    p19.LastPosition = Position

    if not p19.Landed then
        if rawget(Cinematic.Sub.Effects, "SplashedIn") then
            p19.Landed = true
            p19.LandedAt = elapsed
            p18:Rescale(p19, 1)
            run(p19.Kind, "Land", p18, p19, (Vector3.new(Position.X, p19.SurfaceY, Position.Z)))
        else
            p18:Rescale(p19, Cinematic.Sub.ThrowCamera.ZoomScale or 1)
        end
    end

    if p19.PayDue and p19.Landed then
        local v21 = elapsed - p19.LandedAt

        if v21 >= 1.5 or v21 >= 0.3 and p19.Velocity.Magnitude < 8 then
            p19.PayDue = false
            run(p19.Kind, "Payoff", p18, p19)
        end
    end

    if not run(p19.Kind, "Step", p18, p19, p20, elapsed) then
        p18:Finish()
    end
end

function t1.Payoff(p21) -- line: 259
    local CastRun = p21.CastRun

    if CastRun and not CastRun.Paid then
        CastRun.Paid = true
        CastRun.PayDue = true
    end
end

function t1.Rarest(p22, p23) -- line: 268
    -- upvalues: run (copy)
    local CastRun = p22.CastRun

    if CastRun then
        run(CastRun.Kind, "Rarest", p22, CastRun, p23)
    end
end

function t1.Grab(p24, p25) -- line: 275
    -- upvalues: run (copy)
    local CastRun = p24.CastRun

    if CastRun then
        run(CastRun.Kind, "Grab", p24, CastRun, p25)
    end
end

function t1.Finish(p26) -- line: 282
    -- upvalues: Debris (copy), TweenService (copy)
    local CastRun = p26.CastRun

    if not CastRun then
        return
    end

    p26.CastRun = false

    if CastRun.Conn then
        CastRun.Conn:Disconnect()
    end

    for _, v22 in ipairs(CastRun.Emitters) do
        v22.Enabled = false
    end

    Debris:AddItem(CastRun.Att, 1.6)

    for _, descendant in ipairs(CastRun.Folder:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false
        elseif descendant:IsA("BasePart") and descendant.Transparency < 1 then
            TweenService:Create(descendant, TweenInfo.new(0.25), {
                Transparency = 1
            }):Play()
        end
    end

    Debris:AddItem(CastRun.Folder, 1.6)
end

function t1.Init(p27) -- line: 305
    -- upvalues: ContentProvider (copy), Kit (copy)
    p27.ChargeRun = false
    p27.CastRun = false
    task.spawn(function() -- line: 308
        -- upvalues: ContentProvider (copy), Kit (copy)
        local t5 = {}

        for _, v23 in pairs(Kit.TEX) do
            table.insert(t5, v23)
        end

        local function v24() -- line: 313
            -- upvalues: t5 (copy), ContentProvider (copy)
            ContentProvider:PreloadAsync(t5)
        end

        local ok, result = pcall(v24)

        if not ok then
            warn(string.format("[AbilityFX] preload failed: %s", (tostring(result))))
        end
    end)
end

return t1
