-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t2 = {
    "Rods",
    "Upgrades",
    "Sell"
}
local t3 = {
    Rods = "New Rod",
    Upgrades = "Upgrade Ready",
    Sell = "Sell Your Fish"
}
local v1 = UDim2.fromScale(12, 1.6)
local v2 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local t1 = {}

function t1.RodPrices(p1, p2) -- line: 38
    local v3 = p2.Rods or {}
    local Collection = p1.Content.Item.Rod:GetCollection()
    local EventGearConfig = p1.Config.EventGearConfig
    local v4 = EventGearConfig.SetHere(p2)
    local t4 = {}
    local n1 = 0

    for v5, v6 in pairs(Collection) do
        if v3[v5] and EventGearConfig.SetOf(v5) == v4 then
            n1 = math.max(n1, tonumber(v6.LayoutOrder) or 0)
        end
    end

    for v8, v9 in pairs(Collection) do
        local v10 = tonumber(v9.Price) or 0

        if v10 > 0 and not v3[v8] and n1 < (tonumber(v9.LayoutOrder) or 0) and EventGearConfig.SetOf(v8) == v4 and not p1.Content.Item.Rod:LockedBehind(v9, p2) then
            table.insert(t4, v10)
        end
    end

    table.sort(t4)

    return t4
end

function t1.UpgradePrices(p3, p4) -- line: 66
    local UpgradesConfig = p3.Config.UpgradesConfig
    local v11 = UpgradesConfig.KeyForData(p4)
    local v12 = UpgradesConfig.LevelsFor(p4, v11)
    local t5 = {}

    for _, v13 in ipairs(UpgradesConfig.Order) do
        local v14 = v12[v13] or 0

        if v14 < UpgradesConfig.MaxLevelFor(v13, v11) then
            table.insert(t5, UpgradesConfig.GetPrice(v13, v14, v11))
        end
    end

    table.sort(t5)

    return t5
end

local function anyAtOrBelow(p5, p6) -- line: 81
    return p5[1] ~= nil and p5[1] <= p6
end

function t1.SellWouldAfford(p7, p8, p9, p10) -- line: 87
    local v15 = p8.Cash or 0
    local v16

    for _, v17 in ipairs({ p9, p10 }) do
        for _, v18 in ipairs(v17) do
            if v15 < v18 then
                v16 = if v16 then math.min(v16, v18) else v18
                break
            end
        end
    end

    return v16 ~= nil and (p7.Modules.Items.SellReach.Covers(p7, p8, v16))
end

function t1.SignGui(p11, p12) -- line: 101
    local v19 = p11.Modules.World.WorldFolder.Get()
    local Map = v19 and v19:FindFirstChild("Map")
    local v20 = Map and Map:FindFirstChild(p12)
    local AffordSign = v20 and v20:FindFirstChild("AffordSign")
    local BillboardGui = AffordSign and AffordSign:FindFirstChild("BillboardGui")

    return if BillboardGui and BillboardGui:IsA("BillboardGui") then BillboardGui else nil
end

function t1.Hide(p13, p14) -- line: 110
    local v21 = p13._signs[p14]

    if not v21 then
        return
    end

    p13._signs[p14] = nil

    for _, v22 in ipairs(v21.Tweens) do
        v22:Cancel()
    end

    v21.Gui.Size = v21.Size
    v21.Gui.StudsOffset = v21.Offset
    v21.Gui.Enabled = false

    if v21.Caption then
        v21.Caption:Destroy()
    end
end

local function captionDrop(p15) -- line: 127
    -- upvalues: v1 (copy)
    return p15.Size.Y.Scale * 0.2 + v1.Y.Scale / 2 + 0.2
end

function t1.Lift(_, p17, p18) -- line: 131
    -- upvalues: v1 (copy)
    local n2 = (-1e999)

    for _, descendant in ipairs(p17.Parent.Parent:GetDescendants()) do
        if descendant:IsA("SurfaceGui") and descendant.Parent:IsA("BasePart") then
            local Parent = descendant.Parent
            local CFrame, Size = Parent.CFrame, Parent.Size
            local v25 = (math.abs(CFrame.RightVector.Y) * Size.X + math.abs(CFrame.UpVector.Y) * Size.Y + math.abs(CFrame.LookVector.Y) * Size.Z) / 2

            n2 = math.max(n2, CFrame.Position.Y + v25)
        end
    end

    local v27 = p17.Parent.WorldPosition.Y + p18.Y - (p17.Size.Y.Scale * 0.2 + v1.Y.Scale / 2 + 0.2) - v1.Y.Scale / 2

    return (math.max(0, n2 + 0.5 - v27))
end

function t1.MakeCaption(_, p20, p21, p22) -- line: 146
    -- upvalues: TweenService (copy), t3 (copy), v1 (copy), v2 (copy)
    local v30 = p22 - Vector3.new(0, p21.Size.Y.Scale * 0.2 + v1.Y.Scale / 2 + 0.2, 0)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "AffordCaption"
    BillboardGui.Size = v1
    BillboardGui.StudsOffset = v30
    BillboardGui.LightInfluence = p21.LightInfluence
    BillboardGui.AlwaysOnTop = p21.AlwaysOnTop

    local clone = p21:FindFirstChildOfClass("TextLabel"):Clone()

    clone.Text = t3[p20]
    clone.TextColor3 = Color3.new(1, 1, 1)
    clone.FontFace = v2
    clone.TextTransparency = 1
    clone.Parent = BillboardGui

    local UIStroke = clone:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.FixedSize
        UIStroke.Thickness = 5
        UIStroke.Transparency = 1
    end

    BillboardGui.Parent = p21.Parent

    local v31 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    TweenService:Create(clone, v31, {
        TextTransparency = 0
    }):Play()

    if UIStroke then
        TweenService:Create(UIStroke, v31, {
            Transparency = 0
        }):Play()
    end

    local tween = TweenService:Create(BillboardGui, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        StudsOffset = v30 + Vector3.new(0, 0.6, 0)
    })

    tween:Play()
    task.delay(8, function() -- line: 184
        -- upvalues: BillboardGui (copy), clone (copy), UIStroke (copy), v31 (copy), TweenService (copy)
        if BillboardGui.Parent then
            local tween = TweenService:Create(clone, v31, {
                TextTransparency = 1
            })

            tween.Completed:Once(function() -- line: 189
                -- upvalues: BillboardGui (copy)
                BillboardGui:Destroy()
            end)
            tween:Play()

            if UIStroke then
                TweenService:Create(UIStroke, v31, {
                    Transparency = 1
                }):Play()
            end
        end
    end)

    return BillboardGui, tween
end

function t1.Show(p23, p24, p25) -- line: 201
    -- upvalues: TweenService (copy)
    local Size, StudsOffset = p25.Size, p25.StudsOffset
    local v33 = StudsOffset + Vector3.new(0, p23:Lift(p25, StudsOffset), 0)

    p25.StudsOffset = v33
    p25.Enabled = true

    local tween = TweenService:Create(p25, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = UDim2.new(Size.X.Scale * 1.12, Size.X.Offset * 1.12, Size.Y.Scale * 1.12, Size.Y.Offset * 1.12)
    })
    local tween2 = TweenService:Create(p25, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        StudsOffset = v33 + Vector3.new(0, 0.6, 0)
    })

    tween:Play()
    tween2:Play()

    local t6 = {
        tween,
        tween2
    }
    local v34

    if (p23.PlayerData:Get().Level or 1) < 15 then
        local v35

        v34, v35 = p23:MakeCaption(p24, p25, v33)
        table.insert(t6, v35)
    end

    p23._signs[p24] = {
        Gui = p25,
        Size = Size,
        Offset = StudsOffset,
        Caption = v34,
        Tweens = t6
    }
end

function t1.Refresh(p26, p27, p28) -- line: 241
    local v36 = if p28 then p26:SignGui(p27) else nil
    local v37 = p26._signs[p27]

    if not v37 or v37.Gui ~= v36 then
        p26:Hide(p27)

        if v36 then
            p26:Show(p27, v36)
        end
    end
end

function t1.Update(p29) -- line: 254
    -- upvalues: t2 (copy)
    local v38 = p29.PlayerData:Get()
    local v39 = v38 ~= nil and (v38.Tutorial or 0) >= 100
    local t7 = {}

    if v39 then
        local v40 = v38.Cash or 0
        local v41 = p29:RodPrices(v38)
        local v42 = p29:UpgradePrices(v38)
        local v43 = p29.Config.CandyConfig.CurrencyHere(v38) == p29.Config.CandyConfig.Currency
        local v44 = if v43 then v38.CandyCorn or 0 else v40

        t7.Rods = v41[1] ~= nil and v41[1] <= v44

        if v43 then
            v40 = v38.CandyCorn or 0
        end

        t7.Upgrades = v42[1] ~= nil and v42[1] <= v40

        if v43 then
            v41 = {}
            v42 = {}
        end

        t7.Sell = p29:SellWouldAfford(v38, v41, v42)
    end

    for _, v45 in ipairs(t2) do
        p29:Refresh(v45, t7[v45] == true)
    end
end

function t1.Init(p30) -- line: 272
    -- upvalues: RunService (copy)
    p30._signs = {}

    local n3 = 0

    RunService.Heartbeat:Connect(function(p31) -- line: 276
        -- upvalues: p30 (copy), n3 (ref)
        n3 += p31

        if not (n3 < 0.5) then
            n3 = 0
            p30:Update()
        end
    end)
end

return t1
