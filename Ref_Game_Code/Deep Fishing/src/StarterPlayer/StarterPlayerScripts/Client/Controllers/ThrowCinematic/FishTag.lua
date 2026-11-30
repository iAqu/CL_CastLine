-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local StrokeSize = require(game:GetService("ReplicatedStorage").Shared.Utils.Text.StrokeSize)
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local t1 = {}
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local v2 = Color3.fromRGB(226, 232, 242)

local function tagSize(p1, p2) -- line: 68
    return UDim2.fromScale(p1 * 0.04, p2 * 0.04)
end

local v3 = Color3.fromRGB(20, 22, 30)
local v4 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v5 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v6 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

function t1.BuildMutationLine(p3, p4, p5, p6, p7) -- line: 122
    -- upvalues: StrokeSize (copy), v1 (copy), v3 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Mutation"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.fromScale(0.5, p6)
    TextLabel.Size = UDim2.fromScale(1, p7)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.Text = string.upper(p5)
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Parent = p4

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v3
    StrokeSize.Apply(UIStroke, 2)
    UIStroke.Parent = TextLabel

    if p3.Utils.Text.Visuals.PaintMutation(TextLabel, p5) then
        return
    end

    local v7 = p3.Config.MutationConfig.Get(p5)

    TextLabel.TextColor3 = v7 and v7.SurfaceColor or Color3.new(1, 1, 1)
end

function t1.BuildPriceLine(p8, p9, p10, p11, p12, p13) -- line: 160
    -- upvalues: StrokeSize (copy), v1 (copy), v3 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Price"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.fromScale(0.5, p11)
    TextLabel.Size = UDim2.fromScale(1, p12)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = p8.Content.Colors:GetPlain("Green")
    TextLabel.Parent = p9
    p8.Modules.UI.CurrencyIcon.Set(TextLabel, p10, p13)

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v3
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Parent = TextLabel
end

function t1.NewBillboard(p14, p15, p16, p17, p18) -- line: 181
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = p15
    BillboardGui.Size = UDim2.fromScale(p16 * 0.04, p17 * 0.04)
    BillboardGui.StudsOffset = Vector3.new(0, -(p18.Size.Y * 0.5 + 1), 0)
    BillboardGui.SizeOffset = Vector2.new(0, -0.5)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 140
    BillboardGui.Enabled = p14.Revealed == true
    BillboardGui.Adornee = p18
    BillboardGui.Parent = p18

    return BillboardGui
end

function t1.BuildLabel(p19, p20, p21, p22, p23, p24, p25) -- line: 199
    -- upvalues: StrokeSize (copy), v1 (copy), v3 (copy)
    local v9 = if p23 then 32 else 38
    local v10 = if p24 then p19.Config.PolishConfig.C08.LineHeight else 0
    local v11 = (if p23 then 38 else 0) + v9 + (if p22 then 28 else 0) + v10
    local v12 = p19:NewBillboard("RarityTag", 170, v11, p20)
    local v13 = 0

    if p23 then
        p19:BuildPriceLine(v12, p23, 0 / v11, 38 / v11, p25)
        v13 = 0 + 38
    end

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Rarity"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.fromScale(0.5, v13 / v11)
    TextLabel.Size = UDim2.fromScale(1, v9 / v11)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.Text = string.upper(p21)
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Parent = v12

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v3
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Parent = TextLabel

    if p19.Utils.Text.Visuals.HasRamp(p21) then
        p19.Utils.Text.Visuals.PaintRarity(TextLabel, p21)
    else
        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = p19.Content.Colors:RarityToGradient(p21)
        UIGradient.Rotation = 90
        UIGradient.Parent = TextLabel
    end

    local v14 = v13 + v9

    if p22 then
        p19:BuildMutationLine(v12, p22, v14 / v11, 28 / v11)
        v14 += 28
    end

    if p24 then
        p19:BuildGiantLine(v12, v14 / v11, v10 / v11)
    end

    return v12
end

function t1.BuildGiantLine(p26, p27, p28, p29) -- line: 262
    -- upvalues: StrokeSize (copy), v1 (copy), v3 (copy)
    local C08 = p26.Config.PolishConfig.C08
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Giant"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.fromScale(0.5, p28)
    TextLabel.Size = UDim2.fromScale(1, p29)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.Text = C08.Text
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = C08.Color
    TextLabel.Parent = p27

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v3
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    StrokeSize.Apply(UIStroke, 2)
    UIStroke.Parent = TextLabel
end

function t1.IsGiant(p30, p31) -- line: 284
    if p30.Config.PolishConfig.C08.Enabled and p31.size then
        local v15 = p30.Content.Item.Fish.Items[p31.name]

        return v15 ~= nil and p31.size >= p30.Modules.Fishing.FishSize.FromQuantile(p30.Config.PolishConfig.C01.GiantQuantile, v15.SizeRange)
    end

    return false
end

function t1.PriceFor(p32, p33, p34) -- line: 312
    -- upvalues: Players (copy)
    if not p32.Config.FishPriceTagConfig.ShouldShow(p32.PlayerData:Get()) then
        return nil
    end

    local function v16() -- line: 317
        -- upvalues: p32 (copy), p33 (copy), p34 (copy), Players (copy)
        return p32.Services.Item:GetSellValue(Players.LocalPlayer, {
            Type = "Fish",
            Name = p33.name,
            Data = {
                Size = p33.size or 1,
                Mutation = p34
            }
        })
    end

    local ok, result = pcall(v16)

    if not ok or type(result) ~= "number" or result <= 0 then
        return nil
    end

    local CandyConfig = p32.Config.CandyConfig
    local v17, v18 = CandyConfig.Payout(p32, p32.PlayerData:Get(), p33.name, result)

    return CandyConfig.Format(v17, v18), CandyConfig.IconOf(v17)
end

function t1.BuildFindLabel(p35, p36, p37) -- line: 340
    -- upvalues: StrokeSize (copy), v1 (copy), v2 (copy), v3 (copy)
    local v19 = p35:NewBillboard("FindTag", 260, 38, p36)
    local v20 = p35.Content.FishingObjects:Get(p37, true)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Find"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.fromScale(0.5, 0)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v1
    TextLabel.Text = string.upper(v20 and v20.UIName or p37)
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Parent = v19

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v3
    StrokeSize.Apply(UIStroke, 3)
    UIStroke.Parent = TextLabel

    local v21 = v20 and v20.Rarity

    if not v21 then
        TextLabel.TextColor3 = v2

        return v19
    end

    if p35.Utils.Text.Visuals.HasRamp(v21) then
        p35.Utils.Text.Visuals.PaintRarity(TextLabel, v21)
    else
        local UIGradient = Instance.new("UIGradient")

        UIGradient.Color = p35.Content.Colors:RarityToGradient(v21)
        UIGradient.Rotation = 90
        UIGradient.Parent = TextLabel
    end

    return v19
end

function t1.BuildOutline(p38, p39, p40, p41) -- line: 382
    local v22 = p41 and p38.Config.MutationConfig.Get(p41)
    local v23, v24, v25 = (v22 and v22.SurfaceColor or p38.Content.Colors:RarityToColor3(p40)):ToHSV()
    local v26 = Color3.fromHSV(v23, v24, (math.max(v25, 0.7)))
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "RarityOutline"
    Highlight.Adornee = p39
    Highlight.FillColor = v26
    Highlight.OutlineColor = v26
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Parent = p39

    return Highlight
end

function t1.FadeOutline(_, p43, p44, p45, p46) -- line: 416
    -- upvalues: TweenService (copy)
    if p43.outlineTween then
        p43.outlineTween:Cancel()
    end

    local tween = TweenService:Create(p43.outline, p46, {
        FillTransparency = p44,
        OutlineTransparency = p45
    })

    p43.outlineTween = tween
    tween:Play()
end

function t1.LightOutline(p47, p48, p49, p50, p51) -- line: 429
    -- upvalues: v5 (copy)
    if p48.outline then
        if not p48.outlineDying then
            return
        end
    else
        p48.outline = p47:BuildOutline(p48.model, p49 or p48.rarity, if p48.pendingMutation then nil else p48.mutation)
    end

    p48.outlineDying = false
    p47:FadeOutline(p48, p50 or 0.94, p51 or 0.3, v5)
end

function t1.DimOutline(p52, p53) -- line: 444
    -- upvalues: v6 (copy)
    if not p53.outline or p53.outlineDying then
        return
    end

    p53.outlineDying = true
    p52:FadeOutline(p53, 1, 1, v6)

    local outline = p53.outline

    task.delay(0.3, function() -- line: 452
        -- upvalues: p53 (copy), outline (copy)
        if not p53.outlineDying or p53.outline ~= outline then
            return
        end

        outline:Destroy()
        p53.outline = nil
        p53.outlineTween = nil
        p53.outlineDying = false
    end)
end

function t1.DropOutline(_, p55) -- line: 465
    if p55.outlineTween then
        p55.outlineTween:Cancel()
        p55.outlineTween = nil
    end

    if p55.outline then
        p55.outline:Destroy()
        p55.outline = nil
    end

    p55.outlineDying = false
end

function t1.Attach(p56, p57) -- line: 479
    local model = p57.model
    local v27 = model and model.Parent and model.PrimaryPart

    if v27 then
        p57.tagModel = model

        if p57.special then
            p57.tag = p56:BuildFindLabel(v27, p57.name)
            p57.outline = nil
            p57.outlineTween = nil
            p57.outlineDying = false
        elseif p57.rarity then
            local mutation = if p57.pendingMutation then nil else p57.mutation
            local v28, v29 = p56:PriceFor(p57, mutation)

            p57.tag = p56:BuildLabel(v27, p57.rarity, mutation, v28, p56:IsGiant(p57), v29)
            p57.outline = nil
            p57.outlineTween = nil
            p57.outlineDying = false
        end
    end
end

function t1.Build(p58, p59) -- line: 513
    local FishingHUD = p58.Cinematic.FishingHUD

    p58.School = p59

    if FishingHUD then
        p58.Limit = FishingHUD:GetMarkerLimit()
    else
        p58.Limit = 5
    end

    p58.Lit = {}
    p58.Wanted = {}
    p58.FindsLit = {}
    p58.FindsWanted = {}
    p58.FindPicks = {}
    p58.HiddenTags = nil
    p58.Revealed = false

    for _, v30 in ipairs(p59) do
        p58:Attach(v30)
    end
end

function t1.Sync(p60, p61) -- line: 547
    local School, Lit, Wanted = p60.School, p60.Lit, p60.Wanted

    if not (School and Lit and Wanted and p60.Revealed) then
        return
    end

    table.clear(Wanted)

    local v31 = p60.Limit or 5
    local n1 = 0

    for _, v32 in ipairs(p61) do
        if v31 <= n1 then
            break
        end

        if v32.Placed then
            n1 += 1

            local Id = v32.Id

            Wanted[Id] = true

            local v33 = School[Id]

            if v33 and v33.rarity and v33.model and v33.model.Parent and v33.model.PrimaryPart then
                p60:LightOutline(v33)
                Lit[Id] = v33
            end
        end
    end

    for v34, v35 in pairs(Lit) do
        if not Wanted[v34] then
            p60:DimOutline(v35)
            Lit[v34] = nil
        end
    end

    p60:SyncFinds()
end

function t1.SyncFinds(p62) -- line: 595
    local FindsLit, FindsWanted, FindPicks = p62.FindsLit, p62.FindsWanted, p62.FindPicks

    if not (FindsLit and FindsWanted and FindPicks) then
        return
    end

    local Cinematic = p62.Cinematic
    local HangPoint = Cinematic.HangPoint

    table.clear(FindPicks)

    local _ipairs, v36

    if HangPoint and not Cinematic.CatchWindowOver then
        _ipairs = ipairs
        v36 = p62.School or {}

        for _, v37 in _ipairs(v36) do
            local special = v37.special and v37.findRarity and not v37.caught and v37.model and v37.model.Parent and v37.model.PrimaryPart

            if special then
                local v38 = (v37.catchCFrame or special.CFrame):PointToWorldSpace(v37.catchOffset or Vector3.new(0, 0, 0))
                local v39 = v37.catchHalf or special.Size * 0.5

                if v38.Y + v39.Y + 1 >= HangPoint.Y then
                    v37.findY = v38.Y
                    table.insert(FindPicks, v37)
                end
            end
        end
    end

    if #FindPicks > 6 then
        local GetOrder = p62.Config.RarityConfig.GetOrder

        table.sort(FindPicks, function(p63, p64) -- line: 619
            -- upvalues: GetOrder (copy)
            local v40 = GetOrder(p63.findRarity) or 0
            local v41 = GetOrder(p64.findRarity) or 0

            if v40 == v41 then
                return p63.findY < p64.findY
            end

            return v41 < v40
        end)
    end

    table.clear(FindsWanted)

    for i = 1, math.min(#FindPicks, 6) do
        local v43 = FindPicks[i]

        FindsWanted[v43] = true
        FindsLit[v43] = true
        p62:LightOutline(v43, v43.findRarity, 0.85, 0.25)
    end

    for v44 in pairs(FindsLit) do
        if not FindsWanted[v44] then
            p62:DimOutline(v44)
            FindsLit[v44] = nil
        end
    end
end

function t1.Refresh(p65, p66) -- line: 646
    if p66.tagModel ~= p66.model then
        p65:Attach(p66)
    end
end

function t1.FadeTagIn(p67, p68) -- line: 655
    -- upvalues: TweenService (copy), v4 (copy)
    for _, child in ipairs(p68:GetChildren()) do
        if child:IsA("TextLabel") then
            child.TextTransparency = 1
            TweenService:Create(child, v4, {
                TextTransparency = 0
            }):Play()

            local UIStroke = child:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1
                TweenService:Create(UIStroke, v4, {
                    Transparency = 0
                }):Play()
            end
        end
    end

    if p67.HiddenTags then
        p67.HiddenTags[p68] = true
    else
        p68.Enabled = true
    end
end

function t1.Reveal(p69) -- line: 678
    if p69.Revealed then
        return
    end

    p69.Revealed = true

    for _, v45 in ipairs(p69.School or {}) do
        local tag = v45.tag

        if tag and tag.Parent then
            p69:FadeTagIn(tag)
        end
    end
end

function t1.SetHidden(p70, p71) -- line: 700
    if p71 then
        if not p70.HiddenTags then
            local t2 = {}

            for _, v46 in ipairs(p70.School or {}) do
                local tag = v46.tag

                if tag and tag.Parent then
                    t2[tag] = tag.Enabled
                    tag.Enabled = false
                end
            end

            p70.HiddenTags = t2
        end
    else
        local HiddenTags = p70.HiddenTags

        p70.HiddenTags = nil

        if HiddenTags then
            for v47, v48 in pairs(HiddenTags) do
                if v47.Parent then
                    v47.Enabled = v48
                end
            end
        end
    end
end

function t1.Clear(p72, p73) -- line: 733
    if p73.tag then
        p73.tag:Destroy()
        p73.tag = nil
    end

    p72:DropOutline(p73)
    p73.tagModel = p73.model
end

return t1
