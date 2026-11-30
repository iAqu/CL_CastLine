-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Colors = require(ReplicatedStorage.Shared.Content.Colors)
local v1 = Color3.fromRGB(18, 18, 18)
local v2 = Color3.fromRGB(126, 232, 96)
local v3 = Color3.fromRGB(190, 190, 190)
local v4 = Color3.fromRGB(235, 60, 60)
local v5 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v6 = TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local Back = Enum.EasingStyle.Back
local v8 = Color3.new(0, 0, 0)
local v9 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v10 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v11 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v12 = NumberRange.new(0.94, 1.06)
local t1 = {
    Epic = {
        Name = "DecorSpinEpic",
        Volume = 0.6
    },
    Legendary = {
        Name = "DecorSpinLegendary",
        Volume = 0.4
    }
}
local t2 = {
    Common = 1,
    Uncommon = 2,
    Rare = 3,
    Epic = 4,
    Legendary = 5
}
local t3 = {
    SpinBusy = true,
    SpinFar = true,
    SpinCash = true
}
local t4 = {
    Active = false,
    Watching = false,
    Stall = false,
    Frog = false,
    FrogPivot = false,
    Lever = false,
    LeverPrompt = false,
    LeverTween = false,
    Shown = false,
    Spinning = false,
    Spin = false,
    Hop = false,
    Generation = 0,
    Pads = {},
    Celebrated = {}
}

local function inert(p1) -- line: 92
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end
end

local function sparkles(p2) -- line: 103
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "StallSparkles"
    ParticleEmitter.Enabled = false
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.1)
    ParticleEmitter.Speed = NumberRange.new(5, 9)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Acceleration = Vector3.new(0, -9, 0)
    ParticleEmitter.Drag = 2
    ParticleEmitter.LightEmission = 0.8
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.55),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Parent = p2

    return ParticleEmitter
end

local function leverRig(p3, p4) -- line: 122
    local v13 = p3:FindFirstChild("Handle", true)

    if not (v13 and v13:IsA("BasePart")) then
        return false
    end

    local _CFrame, Size = v13.CFrame, v13.Size
    local n1 = 0
    local n2 = 1e999
    local Unit

    for _, v14 in ipairs({
            {
                _CFrame.RightVector,
                Size.X
            },
            {
                _CFrame.UpVector,
                Size.Y
            },
            {
                _CFrame.LookVector,
                Size.Z
            }
        }) do
        n1 += math.abs(v14[1].Y) * v14[2]

        local v15 = Vector3.new(v14[1].X, 0, v14[1].Z)

        if v15.Magnitude > 0.7 and v14[2] < n2 then
            n2 = v14[2]
            Unit = v15.Unit
        end
    end

    if not Unit then
        return false
    end

    local v17 = v13.Position - Vector3.new(0, n1 / 2, 0)
    local v18 = CFrame.lookAt(v17, v17 + Unit)
    local t5 = {}

    for _, v19 in ipairs({
            v13,
            p3:FindFirstChild("Head", true)
        }) do
        if v19:IsA("BasePart") then
            table.insert(t5, {
                Part = v19,
                Rest = v19.CFrame,
                Offset = v18:ToObjectSpace(v19.CFrame)
            })
        end
    end

    return {
        Hinge = v18,
        Pieces = t5,
        Side = v18.RightVector:Dot(p4 - v17) > 0 == true and 1 or -1
    }
end

local function offerKey(p5) -- line: 152
    if p5 then
        return (table.concat(p5, "|"))
    end

    return ""
end

function t4.Start(p6, p7) -- line: 156
    -- upvalues: RunService (copy), v8 (copy), sparkles (copy), leverRig (copy)
    p6:Stop()

    local PondStallConfig = p6.Config.PondStallConfig
    local Interactable = p7:FindFirstChild("Interactable")
    local v20 = Interactable and Interactable:FindFirstChild(PondStallConfig.Model)
    local Slots = v20 and v20:FindFirstChild("Slots")

    if not Slots then
        return
    end

    p6.Active = true
    p6.Stall = v20
    p6.StallPosition = v20:GetPivot().Position

    local Shop = v20:FindFirstChild("Shop")
    local Frog = Shop and Shop:FindFirstChild("Frog")

    p6.Frog = Frog or false
    p6.FrogPivot = if Frog then Frog:GetPivot() else false

    for i = 1, #PondStallConfig.Slots do
        local v22 = Slots:FindFirstChild("Slot" .. i)
        local v23, v24

        if v22 then
            v24 = v22:FindFirstChild("Display")
            v23 = v22:FindFirstChild("Plaque")
        else
            v23 = v22
            v24 = v22
        end

        local Tag = v23 and v23:FindFirstChild("Tag")
        local PromptAttachment = v24 and v24:FindFirstChild("PromptAttachment")

        if v24 and Tag and PromptAttachment then
            local Highlight = Instance.new("Highlight")

            Highlight.Name = "StallSilhouette"
            Highlight.FillColor = v8
            Highlight.OutlineColor = v8
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Enabled = false
            Highlight.Parent = v22

            local t8 = {
                Name = false,
                Entry = false,
                Hidden = false,
                Pop = 1,
                GrowFrom = 0,
                GrowFor = false,
                Fade = false,
                PopTween = false,
                Prompt = false,
                Index = i,
                Model = v22,
                Tag = Tag,
                Glow = v22:FindFirstChild("Glow"),
                Base = CFrame.new(v24.Position - Vector3.new(0, v24.Size.Y / 2, 0)),
                Fit = i == 2 and 2.3 or 1.9,
                Sparkles = sparkles(v24),
                Silhouette = Highlight,
                Names = {},
                Pool = {}
            }

            for v26, v27 in pairs(PondStallConfig.Slots[i]) do
                if v27 > 0 then
                    for _, v28 in ipairs(PondStallConfig.Pool[v26] or {}) do
                        table.insert(t8.Names, v28)
                    end
                end
            end

            t8.Prompt = p6.Modules.Interaction.Proximity.Create(function() -- line: 218
                -- upvalues: p6 (copy), t8 (copy)
                p6:Buy(t8)
            end, {
                ActionText = "Buy",
                ObjectText = "",
                HoldDuration = 0.3,
                MaxActivationDistance = 10,
                Parent = PromptAttachment,
                HighlightParent = v22
            }) or false
            p6.Pads[i] = t8
            continue
        end

        warn(string.format("decor_stall_slot_missing: Slot%d", i))
    end

    local v29 = Interactable:FindFirstChild(PondStallConfig.LeverModel)
    local v30, v31

    if v29 then
        v31 = v29:FindFirstChild("PromptAttachment", true)
        v30 = leverRig(v29, v20:GetPivot().Position)
    else
        v31 = v29
    end

    p6.Lever = not not (v29 and v30) and v30

    if v31 then
        p6.LeverPrompt = p6.Modules.Interaction.Proximity.Create(function() -- line: 235
            -- upvalues: p6 (copy)
            p6:Pull()
        end, {
            ActionText = "Spin",
            ObjectText = "",
            HoldDuration = 0.3,
            MaxActivationDistance = 10,
            Parent = v31,
            HighlightParent = v29
        }) or false
    else
        warn("decor_stall_lever_missing")
    end

    p6:EnsureWatch()
    p6:Draw(false)
    p6:Tick()
    p6.Spin = RunService.Heartbeat:Connect(function() -- line: 252
        -- upvalues: p6 (copy)
        p6:Animate()
    end)
    p6.Generation += 1

    local Generation = p6.Generation

    task.spawn(function() -- line: 257
        -- upvalues: p6 (copy), Generation (copy)
        p6:FillPools(Generation)
    end)
    task.spawn(function() -- line: 260
        -- upvalues: p6 (copy), Generation (copy)
        while p6.Generation == Generation do
            task.wait(1)

            if p6.Generation == Generation then
                p6:Tick()
            end
        end
    end)
end

function t4.Stop(p8) -- line: 270
    p8.Active = false
    p8.Generation += 1

    local Spinning = p8.Spinning

    p8.Spinning = false

    if Spinning then
        for _, v32 in pairs(Spinning.Built) do
            v32.Model:Destroy()
        end
    end

    if p8.Spin then
        p8.Spin:Disconnect()
        p8.Spin = false
    end

    if p8.Hop then
        p8.Hop:Cancel()
        p8.Hop = false
    end

    if p8.LeverTween then
        p8.LeverTween:Cancel()
        p8.LeverTween = false
    end

    if p8.Frog and p8.FrogPivot then
        p8.Frog:PivotTo(p8.FrogPivot)
    end

    if p8.Lever then
        for _, v33 in ipairs(p8.Lever.Pieces) do
            v33.Part.CFrame = v33.Rest
        end
    end

    if p8.LeverPrompt then
        p8.LeverPrompt.Clear()
    end

    for _, v34 in pairs(p8.Pads) do
        if v34.Prompt then
            v34.Prompt.Clear()
        end

        if v34.Fade then
            v34.Fade:Cancel()
        end

        if v34.PopTween then
            v34.PopTween:Cancel()
        end

        if v34.Entry and not v34.Entry.Pooled then
            v34.Entry.Model:Destroy()
        end

        for _, v35 in ipairs(v34.Pool) do
            v35.Model:Destroy()
        end

        v34.Sparkles:Destroy()
        v34.Silhouette:Destroy()
    end

    p8.Pads = {}
    p8.Stall = false
    p8.Frog = false
    p8.FrogPivot = false
    p8.Lever = false
    p8.LeverPrompt = false
    p8.Shown = false
end

function t4.EnsureWatch(p9) -- line: 331
    -- upvalues: t3 (copy)
    if p9.Watching then
        return
    end

    p9.Watching = true
    p9.PlayerData:OnUpdate("DecorStall", function() -- line: 336
        -- upvalues: p9 (copy)
        if p9.Active then
            if p9.Spinning then
                p9:PaintBought(true)
            else
                p9:Sync()
            end
        end
    end)
    p9.Events.Client("DecorStall"):Connect(function(p10, p11) -- line: 346
        -- upvalues: p9 (copy), t3 (copy)
        if p9.Active then
            if p10 == "Spun" then
                p9:Answer(p11)
            elseif p10 == "Denied" and t3[p11] then
                p9:Refused()
            end
        end
    end)
end

function t4.Tick(p12) -- line: 358
    local v36 = p12.LeverPrompt and p12.LeverPrompt.Instance

    if not v36 then
        return
    end

    local v37 = p12.Config.PondStallConfig.SpinPrice(p12.PlayerData:Get())
    local v38 = "Spin $" .. p12.Vendors.MoneyLib.DealWithPoints(v37)

    if v36.ActionText ~= v38 then
        v36.ActionText = v38
    end
end

function t4.Sync(p13) -- line: 370
    local v39 = p13.Config.PondStallConfig.Offer(p13.PlayerData:Get())

    if v39 or p13.Shown == "" then
        if (if v39 then table.concat(v39, "|") else "") == p13.Shown then
            p13:PaintBought(true)
        else
            p13:Draw(false)
        end
    end
end

function t4.Draw(p14, p15) -- line: 382
    local v40 = p14.Config.PondStallConfig.Offer(p14.PlayerData:Get())

    if v40 then
        p14.Shown = table.concat(v40, "|")
    else
        p14.Shown = ""
    end

    p14.Celebrated = {}

    for v41, v42 in pairs(p14.Pads) do
        local v43 = v40 and v40[v41]

        if type(v43) == "string" then
            p14:Place(v42, p14:Build(v42, v43))
            v42.Name = v43
            p14:Unhide(v42, p15)
            p14:Paint(v42, p15)
        else
            v42.Name = false

            if not v42.Hidden or not v42.Entry then
                p14:Place(v42, p14:PoolEntry(v42))
            end

            p14:Hide(v42, p15)
        end
    end

    p14:PaintBought(false)
    p14:SetLeverEnabled(true)
end

function t4.SetLeverEnabled(p16, p17) -- line: 405
    if p16.LeverPrompt then
        p16.Modules.Interaction.Proximity.SetEnabled(p16.LeverPrompt.Instance, p17)
    end
end

function t4.Build(p18, p19, p20) -- line: 411
    -- upvalues: inert (copy)
    local function v44() -- line: 412
        -- upvalues: p18 (copy), p20 (copy)
        return p18.Content.Item.Decoration:GetInstance(p20)
    end

    local ok, result = pcall(v44)

    if not ok or not result then
        warn(string.format("decor_stall_no_model: %s", (tostring(p20))))

        return nil
    end

    inert(result)
    result:PivotTo(CFrame.new(p19.Base.Position))

    local _, BoundingBox = result:GetBoundingBox()
    local v46 = math.max(Vector2.new(BoundingBox.X, BoundingBox.Z).Magnitude / 2, 0.01)
    local v49 = math.min(p19.Fit / v46, 4.2 / math.max(BoundingBox.Y, 0.01), 1.6)

    result:ScaleTo(result:GetScale() * v49)

    local BoundingBox2, BoundingBox3 = result:GetBoundingBox()

    result.Name = "StallItem"

    return {
        Pooled = false,
        Name = p20,
        Model = result,
        FromBox = BoundingBox2:ToObjectSpace(result:GetPivot()),
        Half = BoundingBox3.Y / 2,
        Scale = result:GetScale()
    }
end

function t4.Grow(p21, p22) -- line: 437
    local t9 = {}

    for _, v50 in ipairs(p22.Pool) do
        t9[v50.Name] = true
    end

    local t10 = {}

    for _, v51 in ipairs(p22.Names) do
        if not t9[v51] then
            table.insert(t10, v51)
        end
    end

    if #t10 == 0 then
        return nil
    end

    local v52 = p21:Build(p22, t10[math.random(#t10)])

    if v52 then
        v52.Pooled = true
        table.insert(p22.Pool, v52)
    end

    return v52
end

function t4.PoolEntry(p23, p24) -- line: 459
    if #p24.Pool < 2 then
        p23:Grow(p24)
    end

    local t11 = {}

    for _, v53 in ipairs(p24.Pool) do
        if v53 ~= p24.Entry then
            table.insert(t11, v53)
        end
    end

    if #t11 == 0 then
        return p24.Entry or nil
    end

    return t11[math.random(#t11)]
end

function t4.FillPools(p25, p26) -- line: 475
    for _ = 1, 6 do
        for _, v54 in pairs(p25.Pads) do
            if p25.Generation ~= p26 then
                return
            end

            if #v54.Pool < math.min(6, #v54.Names) then
                p25:Grow(v54)
            end

            task.wait()
        end
    end
end

function t4.Place(p27, p28, p29) -- line: 489
    local Entry = p28.Entry

    if Entry == p29 then
        return
    end

    if p28.PopTween then
        p28.PopTween:Cancel()
        p28.PopTween = false
    end

    if Entry then
        if Entry.Pooled then
            Entry.Model.Parent = nil
        else
            Entry.Model:Destroy()
        end
    end

    p28.Entry = p29 or false
    p28.Pop = 1
    p28.GrowFor = false

    if not p29 then
        return
    end

    if math.abs(p29.Model:GetScale() - p29.Scale) > 0.001 then
        p29.Model:ScaleTo(p29.Scale)
    end

    p29.Model.Parent = p28.Model
    p28.Silhouette.Adornee = p29.Model
    p27:Pose(p28, os.clock())
end

function t4.Pose(p30, p31, p32) -- line: 518
    -- upvalues: TweenService (copy), Back (copy)
    local Entry = p31.Entry

    if not Entry then
        return
    end

    if p31.GrowFor then
        local v59 = math.clamp((p32 - p31.GrowFrom) / p31.GrowFor, 0, 1)

        p30:SetScale(p31, (math.max(TweenService:GetValue(v59, Back, Enum.EasingDirection.Out), 0.05)))

        if v59 >= 1 then
            p31.GrowFor = false
        end
    end

    local v60 = p32 / 14 * 3.141592653589793 * 2 + p31.Index * 2.1
    local v62 = math.sin(p32 / 3.2 * 3.141592653589793 * 2 + p31.Index) * 0.12
    local Pop = p31.Pop
    local v63 = if Pop == 1 then Entry.FromBox else Entry.FromBox.Rotation + Entry.FromBox.Position * Pop
    local v64 = p31.Base * CFrame.new(0, Entry.Half * Pop + 0.12 + v62, 0) * CFrame.Angles(0, v60, 0)

    Entry.Model:PivotTo(v64 * v63)
end

function t4.SetScale(_, p34, p35) -- line: 538
    local Entry = p34.Entry

    if Entry and p34.Pop ~= p35 then
        p34.Pop = p35
        Entry.Model:ScaleTo(Entry.Scale * p35)
    end
end

function t4.GrowIn(p36, p37, p38) -- line: 547
    p37.GrowFrom = os.clock()
    p37.GrowFor = math.max(p38, 0.01)
    p36:Pose(p37, p37.GrowFrom)
end

function t4.Glow(_, p40, p41, p42) -- line: 553
    -- upvalues: TweenService (copy)
    if p40.Glow then
        for _, descendant in ipairs(p40.Glow:GetDescendants()) do
            if descendant:IsA("BasePart") then
                if p42 then
                    TweenService:Create(descendant, p42, {
                        Color = p41
                    }):Play()
                else
                    descendant.Color = p41
                end
            end
        end
    end
end

function t4.Paint(p43, p44, p45) -- line: 568
    -- upvalues: Colors (copy), v9 (copy)
    local PondStallConfig = p43.Config.PondStallConfig
    local Name = p44.Name
    local v65 = PondStallConfig.RarityOf(Name) or "Common"
    local v66 = Colors:RarityToColor3(v65)

    p43:Glow(p44, v66:Lerp(Color3.new(0, 0, 0), 0.4), if p45 then v9 else nil)

    local Tag = p44.Tag

    Tag.ItemName.Text = PondStallConfig.DisplayName(Name)
    Tag.Rarity.Text = v65
    p43.Utils.Text.Visuals.PaintRarity(Tag.Rarity, v65)

    if p44.Prompt then
        p44.Prompt.Instance.ObjectText = PondStallConfig.DisplayName(Name)
        p44.Prompt.SetObjectColor(v66)
    end

    p44.Sparkles.Color = ColorSequence.new(v66)

    return v65
end

function t4.Hide(p46, p47, p48) -- line: 586
    -- upvalues: TweenService (copy), v1 (copy), v7 (copy)
    local Hidden = p47.Hidden

    p47.Hidden = true

    if p47.Fade then
        p47.Fade:Cancel()
        p47.Fade = false
    end

    p46:Ghost(p47, false)

    local Silhouette = p47.Silhouette

    Silhouette.Enabled = true

    if not p48 or Hidden then
        Silhouette.FillTransparency = 0
        Silhouette.OutlineTransparency = 0
    else
        Silhouette.FillTransparency = 1
        Silhouette.OutlineTransparency = 1
        p47.Fade = TweenService:Create(Silhouette, v7, {
            FillTransparency = 0,
            OutlineTransparency = 0
        })
        p47.Fade:Play()
    end

    p46:Glow(p47, v1, if p48 then v7 else nil)
    p47.Tag.ItemName.Text = "???"
    p47.Tag.Rarity.Text = ""
    p47.Tag.Price.Text = ""

    if p47.Prompt then
        p46.Modules.Interaction.Proximity.SetEnabled(p47.Prompt.Instance, false)
    end
end

function t4.Unhide(_, p50, p51) -- line: 614
    -- upvalues: TweenService (copy), v9 (copy)
    p50.Hidden = false

    if p50.Fade then
        p50.Fade:Cancel()
        p50.Fade = false
    end

    local Silhouette = p50.Silhouette

    if not p51 then
        Silhouette.Enabled = false

        return
    end

    local tween = TweenService:Create(Silhouette, v9, {
        FillTransparency = 1,
        OutlineTransparency = 1
    })

    tween.Completed:Once(function(p52) -- line: 626
        -- upvalues: p50 (copy), Silhouette (copy)
        if p52 == Enum.PlaybackState.Completed and not p50.Hidden then
            Silhouette.Enabled = false
        end
    end)
    p50.Fade = tween
    tween:Play()
end

function t4.Pull(p53) -- line: 635
    -- upvalues: v5 (copy)
    local v68, v69

    if not p53.Spinning and p53.Active then
        v68 = p53.PlayerData:Get()
        v69 = type(v68) == "table" and v68.Cash or 0

        if v69 < p53.Config.PondStallConfig.SpinPrice(v68) then
            p53.Utils.Messaging.Notification({
                Text = "Not enough money",
                Style = "Error",
                Sound = "Error"
            })
        else
            local t12 = {
                Names = false,
                AnsweredAt = 0,
                Built = {}
            }

            p53.Spinning = t12
            p53.Celebrated = {}
            p53:SetLeverEnabled(false)

            for _, v70 in pairs(p53.Pads) do
                v70.Name = false

                if v70.Prompt then
                    p53.Modules.Interaction.Proximity.SetEnabled(v70.Prompt.Instance, false)
                end
            end

            p53.Events.Client("DecorStall"):Fire(true, "Spin")
            p53:PullLever()
            task.delay(v5.Time, function() -- line: 661
                -- upvalues: p53 (copy), t12 (copy)
                if p53.Spinning == t12 then
                    p53:Cycle(t12)
                end
            end)
        end
    end
end

function t4.PullLever(p54) -- line: 668
    -- upvalues: TweenService (copy), v5 (copy), v6 (copy)
    local Lever = p54.Lever

    if not Lever then
        return
    end

    if p54.LeverTween then
        p54.LeverTween:Cancel()
    end

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Changed:Connect(function(p55) -- line: 677
        -- upvalues: p54 (copy), Lever (copy)
        if p54.Lever == Lever then
            p54:PoseLever(p55)
        end
    end)

    local tween = TweenService:Create(NumberValue, v5, {
        Value = 1.1344640137963142
    })

    tween.Completed:Once(function(p56) -- line: 683
        -- upvalues: p54 (copy), Lever (copy), NumberValue (copy), TweenService (copy), v6 (copy)
        if p56 == Enum.PlaybackState.Completed then
            task.delay(0.1, function() -- line: 688
                -- upvalues: p54 (copy), Lever (copy), NumberValue (copy), TweenService (copy), v6 (copy)
                if p54.Lever ~= Lever then
                    NumberValue:Destroy()

                    return
                end

                local tween = TweenService:Create(NumberValue, v6, {
                    Value = 0
                })

                tween.Completed:Once(function() -- line: 694
                    -- upvalues: NumberValue (copy)
                    NumberValue:Destroy()
                end)
                p54.LeverTween = tween
                tween:Play()
            end)
        else
            NumberValue:Destroy()
        end
    end)
    p54.LeverTween = tween
    tween:Play()
    task.delay(math.max(v5.Time - 0.05, 0), function() -- line: 703
        -- upvalues: p54 (copy), Lever (copy)
        if p54.Lever == Lever then
            p54:Sound("DecorLever", 0.3, Lever.Hinge.Position)
        end
    end)
end

function t4.PoseLever(p57, p58) -- line: 710
    local Lever = p57.Lever
    local v72 = Lever.Hinge * CFrame.Angles(0, 0, p58 * Lever.Side)

    for _, v73 in ipairs(Lever.Pieces) do
        v73.Part.CFrame = v72 * v73.Offset
    end
end

function t4.Cycle(p59, p60) -- line: 718
    -- upvalues: v7 (copy)
    local elapsed = os.clock()
    local t13 = {}

    for _, v74 in pairs(p59.Pads) do
        v74.Name = false
        p59:Hide(v74, true)
        t13[v74] = v7.Time
    end

    local v76 = false
    local v75

    while true do
        if p59.Spinning == p60 then
            local v77 = os.clock() - elapsed

            if p60.Names and not v75 then
                v75 = math.max(2.6, p60.AnsweredAt - elapsed + 0.3)
            end

            local v79

            if p60.Names then
                v79 = v76

                if not v75 or v76 then
                elseif v75 + 0.3 - 1.6 <= v77 then
                    v79 = true
                    p59:Sound("DecorSpinRise", 0.35)
                end
            elseif v77 > 5 then
                break
            else
                v79 = v76

                if not v75 or v76 then
                elseif v75 + 0.3 - 1.6 <= v77 then
                    v79 = true
                    p59:Sound("DecorSpinRise", 0.35)
                end
            end

            if not (v75 and v75 <= v77) then
                local v80 = false

                for _, v81 in pairs(p59.Pads) do
                    if t13[v81] <= v77 then
                        local v83 = math.clamp(v77 / (v75 or 2.6), 0, 1)
                        local v84 = v83 * 0.22000000000000003 * v83 + 0.06

                        t13[v81] = v77 + v84
                        p59:Place(v81, p59:PoolEntry(v81))
                        v80 = true
                        p59:GrowIn(v81, v84 * 0.85)
                    end
                end

                if v80 then
                    p59:TickSound()
                end

                task.wait()
                v76 = v79
                continue
            end

            p59:Land(p60)
        end

        return
    end

    p59:Abort(p60)
end

function t4.Answer(p61, p62) -- line: 762
    local Spinning = p61.Spinning

    if not Spinning or Spinning.Names or type(p62) ~= "table" then
        return
    end

    Spinning.Names = p62
    Spinning.AnsweredAt = os.clock()

    for v85, v86 in pairs(p61.Pads) do
        local v87 = p62[v85]

        if type(v87) == "string" then
            Spinning.Built[v85] = p61:Build(v86, v87)
        end
    end
end

function t4.Refused(p63) -- line: 777
    local Spinning = p63.Spinning

    if Spinning and not Spinning.Names then
        p63:Abort(Spinning)
    end
end

function t4.Abort(p64, p65) -- line: 784
    if p64.Spinning ~= p65 then
        return
    end

    p64.Spinning = false

    for _, v88 in pairs(p65.Built) do
        v88.Model:Destroy()
    end

    p64:Draw(true)
end

function t4.Land(p66, p67) -- line: 795
    for v89, v90 in pairs(p66.Pads) do
        local v91 = p67.Names[v89]

        if type(v91) ~= "string" then
            p66:Abort(p67)

            return
        end

        local v92 = p67.Built[v89]

        p67.Built[v89] = nil
        p66:Place(v90, v92 or p66:Build(v90, v91))
        v90.Name = v91
        p66:GrowIn(v90, 0.3)
    end

    p66:TickSound()
    task.delay(0.16999999999999998, function() -- line: 809
        -- upvalues: p66 (copy), p67 (copy)
        if p66.Spinning == p67 then
            p66:Sound("DecorSpinReveal", 0.4)
        end
    end)
    task.delay(0.3, function() -- line: 814
        -- upvalues: p66 (copy), p67 (copy)
        if p66.Spinning == p67 then
            p66:Reveal(p67)
        end
    end)
end

function t4.Reveal(p68, p69) -- line: 821
    -- upvalues: t1 (copy), t2 (copy)
    local v93

    for _, v94 in pairs(p68.Pads) do
        v94.GrowFor = false
        p68:SetScale(v94, 1)
        p68:Unhide(v94, true)

        local v95 = p68:Paint(v94, true)
        local v96 = t1[v95] ~= nil

        v94.Sparkles:Emit(v96 and 30 or 12)
        p68:Pop(v94)

        if v96 and (not v93 or t2[v95] > t2[v93]) then
            v93 = v95
        end
    end

    if v93 then
        p68:Sound(t1[v93].Name, t1[v93].Volume)
    end

    p68.Spinning = false

    local Names = p69.Names

    if Names then
        p68.Shown = table.concat(Names, "|")
    else
        p68.Shown = ""
    end

    for _, v97 in pairs(p69.Built) do
        v97.Model:Destroy()
    end

    p68:PaintBought(false)
    p68:SetLeverEnabled(true)
end

function t4.Pop(p70, p71) -- line: 847
    -- upvalues: TweenService (copy), v10 (copy), v11 (copy)
    local Entry = p71.Entry

    if not Entry then
        return
    end

    if p71.PopTween then
        p71.PopTween:Cancel()
    end

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Value = 1
    NumberValue.Changed:Connect(function(p72) -- line: 857
        -- upvalues: p70 (copy), p71 (copy), Entry (copy)
        if p71.Entry == Entry then
            p70:SetScale(p71, p72)
        end
    end)

    local tween = TweenService:Create(NumberValue, v10, {
        Value = 1.1
    })

    tween.Completed:Once(function(p73) -- line: 863
        -- upvalues: p71 (copy), Entry (copy), NumberValue (copy), TweenService (copy), v11 (copy)
        if p73 ~= Enum.PlaybackState.Completed or p71.Entry ~= Entry then
            NumberValue:Destroy()
        else
            local tween = TweenService:Create(NumberValue, v11, {
                Value = 1
            })

            tween.Completed:Once(function() -- line: 869
                -- upvalues: NumberValue (copy)
                NumberValue:Destroy()
            end)
            p71.PopTween = tween
            tween:Play()
        end
    end)
    p71.PopTween = tween
    tween:Play()
end

function t4.TickSound(p74) -- line: 879
    -- upvalues: v12 (copy)
    p74:Sound("DecorSpinTick", 0.12, nil, v12.Min + math.random() * (v12.Max - v12.Min))
end

function t4.Sound(p75, p76, p77, p78, p79) -- line: 883
    local v98 = p75.Pads[2] or next(p75.Pads) and select(2, next(p75.Pads))

    p78 = p78 or v98 and v98.Base.Position

    if p78 then
        p75.Modules.Sound.PlayAt({
            RollOffMaxDistance = 60,
            Name = p76,
            Position = p78,
            Volume = p77,
            PlaybackSpeed = p79
        })
    end
end

function t4.PaintBought(p80, p81) -- line: 898
    -- upvalues: v2 (copy), v3 (copy)
    local PondStallConfig = p80.Config.PondStallConfig
    local v100, v101 = PondStallConfig.Offer(p80.PlayerData:Get())

    for _, v102 in pairs(p80.Pads) do
        if v102.Name and not v102.Hidden then
            local v103 = v100 ~= nil and v100[v102.Index] == v102.Name and v101[v102.Name] == true
            local v104 = PondStallConfig.PriceOf(v102.Name) or 0
            local Price = v102.Tag.Price

            if v103 then
                Price.Text = "Bought!"
                Price.TextColor3 = v3
            else
                Price.Text = "$" .. p80.Vendors.MoneyLib.DealWithPoints(v104)
                Price.TextColor3 = v2
            end

            p80:Ghost(v102, v103)

            if v102.Prompt then
                v102.Prompt.Instance.ActionText = "Buy $" .. p80.Vendors.MoneyLib.DealWithPoints(v104)
                p80.Modules.Interaction.Proximity.SetEnabled(v102.Prompt.Instance, not v103)
            end

            if v103 and not p80.Celebrated[v102.Name] then
                p80.Celebrated[v102.Name] = true

                if p81 then
                    p80:Celebrate(v102)
                end
            end
        end
    end
end

function t4.Buy(p82, p83) -- line: 924
    if p83.Name and not p83.Hidden then
        p82.Events.Client("DecorStall"):Fire(true, "Buy", p83.Index, p83.Name)
    end
end

function t4.Ghost(_, p85, p86) -- line: 931
    -- upvalues: v4 (copy)
    local v105 = p85.Entry and p85.Entry.Model

    if not v105 then
        return
    end

    local v106 = if p86 then 0.6 else 0

    for _, descendant in ipairs(v105:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = v106
        end
    end

    local BoughtMark = v105:FindFirstChild("BoughtMark")

    if not p86 or BoughtMark then
        if not p86 and BoughtMark then
            BoughtMark:Destroy()
        end
    else
        local Highlight = Instance.new("Highlight")

        Highlight.Name = "BoughtMark"
        Highlight.FillColor = v4
        Highlight.FillTransparency = 0.75
        Highlight.OutlineColor = v4
        Highlight.OutlineTransparency = 0
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Parent = v105
    end
end

function t4.Celebrate(p87, p88) -- line: 957
    -- upvalues: TweenService (copy)
    p88.Sparkles:Emit(28)

    local Frog, FrogPivot = p87.Frog, p87.FrogPivot

    if not (Frog and FrogPivot) then
        return
    end

    if p87.Hop then
        p87.Hop:Cancel()
    end

    local NumberValue = Instance.new("NumberValue")
    local tween = TweenService:Create(NumberValue, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true), {
        Value = 1.1
    })

    NumberValue.Changed:Connect(function(p89) -- line: 968
        -- upvalues: p87 (copy), Frog (copy), FrogPivot (copy)
        if p87.Frog == Frog then
            Frog:PivotTo(FrogPivot + Vector3.new(0, p89, 0))
        end
    end)
    tween.Completed:Connect(function() -- line: 973
        -- upvalues: p87 (copy), Frog (copy), FrogPivot (copy), NumberValue (copy)
        if p87.Frog == Frog then
            Frog:PivotTo(FrogPivot)
        end

        NumberValue:Destroy()
    end)
    p87.Hop = tween
    tween:Play()
end

function t4.Animate(p90) -- line: 983
    local CurrentCamera = workspace.CurrentCamera

    if not (CurrentCamera and p90.Stall) then
        return
    end

    local v107 = p90.StallPosition - CurrentCamera.CFrame.Position
    local Magnitude = v107.Magnitude

    if not (Magnitude > 80) and not (Magnitude > 25 and v107.Unit:Dot(CurrentCamera.CFrame.LookVector) < 0.3) then
        local elapsed = os.clock()

        for _, v108 in pairs(p90.Pads) do
            p90:Pose(v108, elapsed)
        end
    end
end

return t4
