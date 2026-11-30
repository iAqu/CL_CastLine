-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local WorldGate = require(script.Parent.Parent.WorldGate)
local t1 = {
    Leaf = Color3.fromRGB(96, 214, 74),
    Sun = Color3.fromRGB(255, 196, 60),
    Wave = Color3.fromRGB(70, 210, 230)
}
local v1 = Color3.fromRGB(255, 200, 70)
local v2 = table.clone(WorldGate)

v2.WorldKey = "World 5"
v2.Palette = {
    Burst = Color3.fromRGB(150, 240, 120),
    Text = Color3.fromRGB(170, 255, 140)
}
v2.UnlockScene = "RootsAwaken"
v2.KeeperKey = require(script.Parent:WaitForChild("ShrineKeep"))

function v2.Rest(p1, p2) -- line: 43
    p1.Rests = p1.Rests or {}

    local v3 = p1.Rests[p2]

    if v3 then
        return v3
    end

    local v4 = if p2:IsA("Model") then p2:GetPivot() else p2.CFrame

    p1.Rests[p2] = v4

    return v4
end

function v2.Water(_, p4, p5) -- line: 53
    if p4 and p4:IsA("BasePart") then
        p4.Transparency = p5 and 0.25 or 1
    end
end

function v2.Spin(p6, p7) -- line: 59
    -- upvalues: RunService (copy)
    local v5 = p6:Rest(p7)
    local elapsed = os.clock()

    task.spawn(function() -- line: 62
        -- upvalues: p7 (copy), v5 (copy), elapsed (copy), RunService (copy)
        while p7.Parent do
            local v7 = math.clamp((os.clock() - elapsed) / 1.3, 0, 1)
            local v8 = 1 - (1 - v7) ^ 3

            p7:PivotTo(v5 * CFrame.Angles(v8 * 1.5 * 3.141592653589793 * 2, 0, 0))

            if v7 >= 1 then
                break
            end

            RunService.Heartbeat:Wait()
        end
    end)
end

function v2.ShowStep(p8, p9, p10, p11) -- line: 75
    -- upvalues: t1 (copy)
    local v9 = p8:StepModel(p9)

    if not v9 then
        return
    end

    local v10 = p10 == true
    local v11 = t1[p9]
    local SluiceGate = v9:FindFirstChild("SluiceGate")

    if SluiceGate and SluiceGate:IsA("BasePart") then
        SluiceGate.CFrame = p8:Rest(SluiceGate) + Vector3.new(0, v10 and 2.6 or 0, 0)
    end

    p8:Water(v9:FindFirstChild("Flow"), v10)
    p8:Water(v9:FindFirstChild("ChannelWater"), v10)
    p8:Glow(v9:FindFirstChild("Symbol"), if v10 then v11 else nil)
    p8:Light(v9, v10, if v10 then 0.7 else nil)

    local v14 = p8:GateModel()
    local Tablet = v14 and v14:FindFirstChild("Tablet")
    local v15 = Tablet and Tablet:FindFirstChild("Tablet_" .. p9)

    if not v10 then
        v11 = nil
    end

    p8:Glow(v15, v11)

    local Wheel = v9:FindFirstChild("Wheel")

    if p11 then
        if v10 and Wheel then
            p8:Spin(Wheel)

            local Flow = v9:FindFirstChild("Flow")

            if Flow then
                p8:Burst(Flow.Position, Color3.fromRGB(150, 240, 240), 30)
            end
        end

        if v10 then
            p8.LastTurned = p9
        end
    end

    if p11 and p8:State().Unlocked then
        return
    end

    p8:SetBasin(p8:BasinLevel(), if p11 then 2.2 else nil)

    if p11 and v10 then
        p8:BasinSound()
    end
end

function v2.BasinWater(p12) -- line: 113
    local v16 = p12:Room()
    local Basin = v16 and v16:FindFirstChild("Basin")
    local Water = Basin and Basin:FindFirstChild("Water")

    return if Water and Water:IsA("BasePart") then Water else nil
end

function v2.BasinLevel(p13) -- line: 120
    local v17 = p13:Gate()

    return p13.Config.WorldGateConfig.DoneCount(v17, p13:State().Steps) / #v17.Steps
end

function v2.SetBasin(p14, p15, p16) -- line: 125
    -- upvalues: TweenService (copy)
    local v18 = p14:BasinWater()

    if not v18 then
        return
    end

    if p14.BasinTween then
        p14.BasinTween:Cancel()
        p14.BasinTween = nil
    end

    local v21 = p14:Rest(v18) + Vector3.new(0, p15 * 1.6, 0)

    if p16 then
        p14.BasinTween = TweenService:Create(v18, TweenInfo.new(p16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = v21
        })
        p14.BasinTween:Play()
    else
        v18.CFrame = v21
    end
end

function v2.BasinSound(p17) -- line: 143
    -- upvalues: SoundService (copy), Debris (copy)
    local v22 = p17:BasinWater()
    local v23 = SoundService:FindFirstChild("U9WaterPour", true)

    if v22 and v23 and v23:IsA("Sound") then
        local clone = v23:Clone()

        clone.Volume = 0.35
        clone.RollOffMaxDistance = 60
        clone.Parent = v22
        clone:Play()
        Debris:AddItem(clone, math.max(clone.TimeLength, 4) + 1)
    end
end

function v2.LightBasin(p18, p19) -- line: 157
    -- upvalues: v1 (copy)
    local v24 = p18:Room()
    local Basin = v24 and v24:FindFirstChild("Basin")

    if not Basin then
        return
    end

    p18:Glow(Basin:FindFirstChild("Emblem"), if p19 then v1 else nil)
    p18:Light(Basin, p19, if p19 then 0.9 else nil)
end

function v2.LightGate(p20, p21) -- line: 167
    -- upvalues: v1 (copy)
    local v25 = p20:GateModel()

    if not v25 then
        return
    end

    p20:Glow(v25:FindFirstChild("Emblem"), if p21 then v1 else nil)

    for _, v26 in ipairs({
            v25:FindFirstChild("LeafL"),
            v25:FindFirstChild("LeafR")
        }) do
        p20:Glow(v26, if p21 then v1 else nil)
    end

    p20:Light(v25, p21, if p21 then 0.9 else nil)
end

function v2.ShowFinish(p22, p23, p24) -- line: 179
    if not (p24 and p23.Unlocked) then
        p22:LightBasin(p23.Unlocked)
        p22:LightGate(p23.Unlocked)
    end
end

function v2.AfterScene(p25) -- line: 187
    local Unlocked = p25:State().Unlocked

    p25:SetBasin(p25:BasinLevel())

    if not Unlocked then
        p25:LightBasin(false)
        p25:LightGate(false)
    end

    p25:SetGate(Unlocked and 1 or 0)
end

function v2.NearestStep(p26) -- line: 197
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local n1 = 1e999
    local v27

    for _, v28 in ipairs(p26:Gate().Steps) do
        local v29 = p26:StepModel(v28)
        local v30 = v29 and v29:FindFirstChild("PromptAnchor", true)

        if v30 and v30:IsA("BasePart") then
            local v31 = if HumanoidRootPart then (v30.Position - HumanoidRootPart.Position).Magnitude else 0

            if v31 < n1 then
                n1 = v31
                v27 = v28
            end
        end
    end

    return v27
end

function v2.PlayUnlockScene(p27, p28) -- line: 215
    -- upvalues: v1 (copy)
    local v32 = p27:Room()
    local Basin = v32 and v32:FindFirstChild("Basin")
    local v33 = p27:BasinWater()
    local v34 = p27:GateModel()

    p28 = p28 or p27:NearestStep()

    local v36 = p28 and p27:StepModel(p28)
    local Cutscene = p27.Controllers.Cutscene

    if Basin and v33 and v34 and v36 and p27:Leaves() and not Cutscene:IsBusy() then
        local v38 = #p27:Gate().Steps

        p27.Opening = true

        local v37 = Cutscene:PlayScene("RootsAwaken", {
            Rise = 1.6,
            Title = "THE ROOTS AWAKEN",
            Basin = Basin,
            WaterRest = p27:Rest(v33),
            From = (v38 - 1) / v38,
            Sluice = v36,
            Gate = v34,
            Color = p27.Palette.Burst,
            Gold = v1,
            SetBasin = function(p29, p30) -- SetBasin | line: 238
                -- upvalues: p27 (copy)
                p27:SetBasin(p29, p30)
            end,
            LightBasin = function(p31) -- LightBasin | line: 241
                -- upvalues: p27 (copy)
                p27:LightBasin(p31)
            end,
            LightGate = function(p32) -- LightGate | line: 244
                -- upvalues: p27 (copy)
                p27:LightGate(p32)
            end,
            SetGate = function(p33) -- SetGate | line: 247
                -- upvalues: p27 (copy)
                p27:SetGate(p33)
            end
        })

        p27.Opening = false

        if v37 then
            p27:AfterScene()
        end

        return v37
    end

    return false
end

function v2.PlayOpening(p34) -- line: 258
    -- upvalues: WorldGate (copy)
    p34.Opening = true
    task.wait(1.2)

    if p34.Started and p34:PlayUnlockScene(p34.LastTurned) then
        return
    end

    p34:SetBasin(1, 2.2)
    p34:LightBasin(true)
    p34:LightGate(true)
    p34:Notify(p34:Gate().Text.Unlocked, p34.Palette.Text, "Buy", "Success")
    p34.Opening = false
    WorldGate.PlayOpening(p34)
end

function v2.Creep(p35, p36, p37, p38) -- line: 272
    -- upvalues: TweenService (copy)
    if not (p36 and p36:IsA("BasePart")) then
        return
    end

    p35.RestSizes = p35.RestSizes or {}

    local v39 = p35.RestSizes[p36]

    if not v39 then
        v39 = p36.Size
        p35.RestSizes[p36] = v39
    end

    local v40 = p35:Rest(p36)
    local v42 = math.max(v39.Z * p37, 0.05)
    local t3 = {
        Size = Vector3.new(v39.X, v39.Y, v42),
        CFrame = v40 * CFrame.new(0, 0, (v39.Z - v42) / 2)
    }

    p36.Transparency = p37 > 0 and 0.25 or 1

    if p38 then
        TweenService:Create(p36, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t3):Play()
    else
        p36.Size = t3.Size
        p36.CFrame = t3.CFrame
    end
end

function v2.SunTint(p39, p40) -- line: 297
    -- upvalues: t1 (copy)
    local Sun = p39:StepModel("Sun")
    local SunFraction = p39.SunFraction

    if not (Sun and SunFraction) then
        return
    end

    local v43 = p39.ShownDay == false and 0.3 or 1

    p39:Tint(Sun:FindFirstChild("Symbol"), t1.Sun, SunFraction * v43, p40)
end

function v2.ShowPhase(p41, _) -- line: 307
    p41:SunTint(3)
end

function v2.ShowProgress(p43, p44, p45, p46, p47) -- line: 311
    -- upvalues: t1 (copy)
    if p44 == "Sun" then
        if p46 or p45 >= 1 then
            p43.SunFraction = nil
        else
            p43.SunFraction = p45
        end
    end

    if not p46 then
        local v44 = p43:StepModel(p44)

        if v44 then
            local Symbol = v44:FindFirstChild("Symbol")

            if p45 >= 1 then
                p43:Glow(Symbol, t1[p44])
                p43:Light(v44, true, 0.35)
            else
                if p44 == "Sun" then
                    p43:SunTint()
                else
                    p43:Tint(Symbol, t1[p44], p45)
                end

                p43:Light(v44, false)
            end

            if p44 == "Wave" then
                p43:Creep(v44:FindFirstChild("ChannelWater"), p45, p47)
            end
        end
    end
end

return v2
