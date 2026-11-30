-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

game:GetService("Players")

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t1 = {}

local function subject(p1) -- line: 32
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p1)
end

local function money(p2) -- line: 36
    return string.format("<font color=\"%s\">%s</font>", "#78EB78", p2)
end

local t2 = {
    { "Map", "Rods", "InfoHighlight" }
}
local t3 = {
    { "Map", "Portal", "Portal", "InfoHighlight" }
}
local t4 = {
    { "Map", "Rods" }
}
local t5 = {
    { "Map", "Sell", "InfoHighlight" }
}
local t6 = {
    { "Map", "Sell" }
}

local function beamAnchor(p3) -- line: 64
    local v1 = p3 and p3:FindFirstChild("BeamAnchor", true)

    return if v1 and v1:IsA("Attachment") then v1 else nil
end

local function descend(p4, p5) -- line: 69
    for _, v3 in ipairs(p5) do
        if not p4 then
            return nil
        end

        p4 = p4:FindFirstChild(v3)
    end

    return p4
end

local function worldPositionOf(p6) -- line: 80
    if p6 and p6:IsA("Attachment") then
        return p6.WorldCFrame.Position
    end

    return if p6 and p6:IsA("PVInstance") then p6:GetPivot().Position else nil
end

function t1.CurrentWorld(p7) -- line: 90
    return p7.Modules.World.WorldFolder.Get()
end

function t1.RodOffers(p8, p9) -- line: 94
    -- upvalues: t2 (copy), t4 (copy)
    local v4 = p8.PlayerData:Get()

    if not v4 then
        return
    end

    local v5 = v4.Rods or {}
    local Collection = p8.Content.Item.Rod:GetCollection()
    local EventGearConfig = p8.Config.EventGearConfig
    local n1 = 0

    for v6, v7 in pairs(Collection) do
        if v5[v6] and not EventGearConfig.SetOf(v6) then
            n1 = math.max(n1, tonumber(v7.LayoutOrder) or 0)
        end
    end

    for v9, v10 in pairs(Collection) do
        local v11 = tonumber(v10.Price) or 0

        if v11 > 0 and not v5[v9] and n1 < (tonumber(v10.LayoutOrder) or 0) and not EventGearConfig.SetOf(v9) and not EventGearConfig.SetHere(v4) and not p8.Content.Item.Rod:LockedBehind(v10, v4) then
            table.insert(p9, {
                Verb = "You can afford the %s for %s",
                SellVerb = "Sell fish to afford the %s for %s",
                Key = "Rod:" .. v9,
                Price = v11,
                Label = v10.UIName or v9,
                Highlight = t2,
                BeamAnchors = t4,
                Beam = { "Rods" }
            })
        end
    end
end

function t1.WorldOffers(p10, p11) -- line: 137
    -- upvalues: t3 (copy)
    local v12 = p10.PlayerData:Get()

    if not v12 then
        return
    end

    local Worlds = p10.Config.WorldsConfig.Worlds
    local t8 = {}

    for v13, v14 in pairs(Worlds) do
        if not v14.NoFishing and (v14.UnlockPrice or 0) > 0 then
            table.insert(t8, v13)
        end
    end

    table.sort(t8, function(p12, p13) -- line: 150
        -- upvalues: Worlds (copy)
        return Worlds[p12].UnlockPrice < Worlds[p13].UnlockPrice
    end)

    for _, v15 in ipairs(t8) do
        local v16 = Worlds[v15]

        if not (v12.UnlockedWorlds or {})[v15] and v12.World ~= v16.UIName and (v12.Level or 1) >= v16.RequiredLevel then
            table.insert(p11, {
                Verb = "You can unlock %s for %s",
                SellVerb = "Sell fish to unlock %s for %s",
                Key = "World:" .. v15,
                Price = v16.UnlockPrice,
                Label = v16.DisplayName or v16.UIName,
                Highlight = t3,
                Beam = { "Teleport" }
            })
        end
    end
end

function t1.Offers(p14) -- line: 171
    local t10 = {}

    p14:RodOffers(t10)
    p14:WorldOffers(t10)

    return t10
end

function t1.Stop(p15) -- line: 178
    local _nudge = p15._nudge

    if _nudge then
        p15._nudge = nil

        for _, v17 in ipairs(_nudge.Cleanups) do
            pcall(v17)
        end
    end
end

function t1.FindHighlight(_, p17, p18) -- line: 190
    -- upvalues: descend (copy)
    for _, v18 in ipairs(p17.Highlight) do
        local v19 = descend(p18, v18)

        if v19 and v19:IsA("Highlight") then
            return v19
        end
    end

    return nil
end

function t1.QuietGlow(p19, p20, p21) -- line: 200
    local v20 = p19:CurrentWorld()
    local t11 = {}

    for _, v21 in ipairs(p20) do
        local v22 = p19:FindHighlight(v21, v20)

        if v22 and p19._announced[v21.Key] and v21.Price <= p21 then
            t11[v22] = true
        end
    end

    for v23 in pairs(p19._glowing) do
        if not t11[v23] then
            p19._glowing[v23] = nil

            if not p19._nudge then
                v23.Enabled = false
            end
        end
    end

    if not p19._nudge then
        for v24 in pairs(t11) do
            if not p19._glowing[v24] or not v24.Enabled then
                p19._glowing[v24] = true
                v24.Enabled = true
            end
        end
    end
end

function t1.Play(p22, p23) -- line: 228
    -- upvalues: TweenService (copy), money (copy), descend (copy)
    local Moments = rawget(p22.Controllers, "Moments")
    local v25 = Moments ~= nil and Moments:IsCalm()
    local t12 = {}

    p22._nudge = {
        Key = p23.Key,
        Target = p23.Target,
        Cleanups = t12
    }

    if v25 then
        Moments:GuideStarted("AffordNudge")
        table.insert(t12, function() -- line: 235
            -- upvalues: Moments (copy)
            Moments:GuideEnded("AffordNudge")
        end)
    end

    p22._announced[p23.Key] = true
    p22._lastNudge = os.clock()
    p22._lastPlayed[p23.Key] = os.clock()
    p22._chainKey = p23.Target or false

    local Notification = p22.Utils.Messaging.Notification
    local t13 = {
        Duration = 5
    }
    local format = string.format
    local Verb, Label = p23.Verb, p23.Label

    t13.Text = format(Verb, string.format("<font color=\"%s\">%s</font>", "#FFC800", Label), money(p22.Vendors.MoneyLib.HandleMoney(p23.Price)))
    Notification(t13)

    local v27 = p22:CurrentWorld()
    local v28 = p22:FindHighlight(p23, v27)

    if v28 then
        local FillTransparency = v28.FillTransparency

        v28.FillTransparency = 1
        v28.Enabled = true

        local tween = TweenService:Create(v28, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            FillTransparency = 0.5
        })

        tween:Play()
        table.insert(t12, function() -- line: 261
            -- upvalues: v28 (copy), FillTransparency (copy), tween (copy)
            tween:Cancel()
            v28.Enabled = false
            v28.FillTransparency = FillTransparency
        end)
    end

    local Position

    for _, v30 in ipairs(p23.BeamAnchors or {}) do
        local v31 = descend(v27, v30)
        local v32 = v31 and v31:FindFirstChild("BeamAnchor", true)

        if not (v32 and v32:IsA("Attachment")) then
            v32 = nil
        end

        if v32 then
            Position = v32.WorldCFrame.Position
            break
        end

        Position = nil
    end

    if not Position then
        local v33 = descend(p22.Modules.World.WorldFolder.Interactable(), p23.Beam)

        if not (v33 and v33:IsA("Attachment")) then
            local PVInstance = if v33 then v33:IsA("PVInstance") else nil

            Position = if not v33 or not PVInstance then nil else v33:GetPivot().Position
        else
            Position = v33.WorldCFrame.Position
        end
    end

    local v34 = not v25

    if not v34 then
        v34 = p23.Target ~= nil or not p22._firstBeamDone
    end

    if Position and v34 then
        if v25 and p23.Target == nil then
            p22._firstBeamDone = true
        end

        local UserGuide = p22.Controllers.UserGuide

        UserGuide:PathTo("AffordNudge", Position, false)
        table.insert(t12, function() -- line: 284
            -- upvalues: UserGuide (copy)
            UserGuide:ClearPath("AffordNudge")
        end)
    end

    task.delay(10, function() -- line: 289
        -- upvalues: p22 (copy), p23 (copy)
        if p22._nudge and p22._nudge.Key == p23.Key then
            p22:Stop()
        end
    end)
end

function t1.Update(p24) -- line: 296
    local v36 = p24.PlayerData:Get()

    if v36 then
        local _nudge = p24._nudge

        if _nudge then
            for _, v37 in ipairs(p24:Offers()) do
                if _nudge.Target then
                    if v37.Key == _nudge.Target and p24.Modules.Items.SellReach.Covers(p24, v36, v37.Price) then
                        return
                    end
                elseif v37.Key == _nudge.Key and (v36.Cash or 0) >= v37.Price then
                    return
                end
            end

            p24:Stop()
        elseif not ((v36.Tutorial or 0) < 100) then
            local ThrowCinematic = p24.Controllers.ThrowCinematic

            if not (ThrowCinematic and ThrowCinematic.Active) then
                local Moments = rawget(p24.Controllers, "Moments")
                local v38 = Moments ~= nil and Moments:IsCalm()
                local v39 = v36.Cash or 0
                local v40 = p24:Offers()

                if p24._seeded then
                    if v38 then
                        p24:QuietGlow(v40, v39)
                    else
                        for _, v41 in ipairs(v40) do
                            if v39 < v41.Price then
                                p24._announced[v41.Key] = nil
                            end
                        end
                    end

                    local elapsed = os.clock()
                    local v42 = p24._lastNudge and elapsed - p24._lastNudge < 60
                    local t14 = {}
                    local v43

                    for _, v44 in ipairs(v40) do
                        if v44.Price <= v39 and not p24._announced[v44.Key] then
                            local v45 = p24._lastPlayed[v44.Key]

                            if not (v45 and elapsed - v45 < 300) and (not v42 or v44.Key == p24._chainKey) then
                                table.insert(t14, v44.Key)

                                if v43 == nil or v44.Price > v43.Price then
                                    v43 = v44
                                end
                            end
                        end
                    end

                    if v43 then
                        local AffordNudge = if v38 then Moments:CanGuide("AffordNudge") else nil

                        if not v38 or AffordNudge then
                            for _, v46 in ipairs(t14) do
                                p24._announced[v46] = true
                            end

                            p24:Play(v43)
                        end
                    elseif not v42 then
                        local AffordNudge = if v38 then Moments:CanGuide("AffordNudge") else nil

                        if not v38 or AffordNudge then
                            local v47 = p24:SellOffer(v36, v40)

                            if v47 then
                                p24._lastSellNudge = os.clock()
                                p24:Play(v47)
                            end
                        end
                    end
                else
                    p24._seeded = true

                    for _, v48 in ipairs(v40) do
                        if v48.Price <= v39 then
                            p24._announced[v48.Key] = true
                        end
                    end

                    p24._lastSellNudge = os.clock()
                end
            end
        end
    end
end

function t1.SellOffer(p25, p26, p27) -- line: 410
    -- upvalues: t5 (copy), t6 (copy)
    if ((p26.Stats or {}).Sales or 0) >= 10 or p25._lastSellNudge and os.clock() - p25._lastSellNudge < 180 then
        return nil
    end

    local v49 = p26.Cash or 0
    local t15 = {}

    for _, v50 in ipairs(p27) do
        if v49 < v50.Price and not p25._sellNudged[v50.Key] then
            table.insert(t15, v50)
        end
    end

    if #t15 ~= 0 then
        table.sort(t15, function(p28, p29) -- line: 428
            return p28.Price < p29.Price
        end)

        local v51 = p25.Modules.Items.SellReach.Value(p25, p26, t15[#t15].Price - v49)
        local v52

        for _, v53 in ipairs(t15) do
            if v49 + v51 < v53.Price then
                break
            end

            v52 = v53
            p25._sellNudged[v53.Key] = true
        end

        if v52 then
            return {
                Key = "Sell:" .. v52.Key,
                Target = v52.Key,
                Price = v52.Price,
                Label = v52.Label,
                Verb = v52.SellVerb,
                Highlight = t5,
                BeamAnchors = t6,
                Beam = { "NPC_Sell" }
            }
        end
    end

    return nil
end

function t1.Init(p30) -- line: 458
    -- upvalues: RunService (copy)
    p30._announced = {}
    p30._seeded = false
    p30._nudge = nil
    p30._sellNudged = {}
    p30._lastSellNudge = false
    p30._lastNudge = false
    p30._lastPlayed = {}
    p30._chainKey = false
    p30._glowing = {}
    p30._firstBeamDone = false

    local n2 = 0

    RunService.Heartbeat:Connect(function(p31) -- line: 471
        -- upvalues: p30 (copy), n2 (ref)
        n2 += p31

        if not (n2 < 0.5) then
            n2 = 0
            p30:Update()
        end
    end)
end

return t1
