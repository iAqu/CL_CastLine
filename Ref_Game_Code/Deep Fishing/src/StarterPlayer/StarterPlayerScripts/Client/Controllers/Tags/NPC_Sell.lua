-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t1 = {
    PassOwned = false,
    PassChecked = false,
    PassChecking = false,
    RestoreAskedAt = (-1e999),
    Tag = script.Name,
    Dialogs = {}
}
local t2 = {
    3, 8
}
local t3 = {
    2, 7
}
local t4 = {
    9, 15
}
local v1 = Vector2.new(0.5, 0.85)
local t5 = {
    Secret = true,
    Exotic = true,
    Divine = true,
    Exclusive = true
}

function t1.NoteTutorialSale(p1) -- line: 58
    local function v2() -- line: 59
        -- upvalues: p1 (copy)
        local Tutorial = rawget(p1.Controllers.UserGuide, "Tutorial")

        if Tutorial then
            Tutorial:NoteSale()
        end
    end

    pcall(v2)
end

function t1.HasDoubleCoins(p2) -- line: 67
    local v3 = p2.PlayerData:Get()

    if type(v3) == "table" and type(v3.Gamepasses) == "table" then
        return v3.Gamepasses["x2 Coins"] == true
    end

    return false
end

function t1.CheckDoubleCoins(p3) -- line: 72
    -- upvalues: MarketplaceService (copy), Players (copy)
    if not (p3.PassChecked or p3.PassChecking) then
        local v4 = p3.Services.Monetization:Get("x2 Coins")

        if v4 and v4.Id ~= 0 then
            p3.PassChecking = true
            task.spawn(function() -- line: 82
                -- upvalues: p3 (copy), v4 (copy), MarketplaceService (copy), Players (copy)
                local ok = false
                local result

                for _ = 1, 3 do
                    local UserOwnsGamePassAsync = MarketplaceService.UserOwnsGamePassAsync
                    local UserId = Players.LocalPlayer.UserId
                    local Id = v4.Id

                    ok, result = pcall(UserOwnsGamePassAsync, MarketplaceService, UserId, Id)

                    if ok then
                        break
                    end

                    task.wait(2)
                end

                p3.PassChecking = false

                if ok then
                    p3.PassChecked = true
                    p3.PassOwned = result == true
                else
                    warn(string.format("NPC_Sell: %s ownership check failed: %s", "x2 Coins", (tostring(result))))
                end
            end)
        end
    end
end

function t1.RequestRestore(p4) -- line: 101
    if not (os.clock() - p4.RestoreAskedAt < 60) then
        p4.RestoreAskedAt = os.clock()
        p4.Services.Monetization:Restore("x2 Coins")
    end
end

local function split(p5) -- line: 109
    return p5:split("")
end

local function quoteValue(p6, p7) -- line: 113
    -- upvalues: Players (copy)
    local function v5() -- line: 114
        -- upvalues: p6 (copy), p7 (copy), Players (copy)
        return p6.Services.Item:GetSellValue(Players.LocalPlayer, p7)
    end

    local ok, result = pcall(v5)

    if ok then
        return result
    end

    warn(string.format("NPC_Sell: GetSellValue failed for %s: %s", tostring(p7.Name), (tostring(result))))

    return nil
end

local function priceText(p8, p9, p10) -- line: 124
    -- upvalues: split (copy)
    local IceFishingConfig = p8.Config.IceFishingConfig

    if p9 == IceFishingConfig.Currency then
        return p8.Vendors.TableUtil.Combine(p8.Vendors.MoneyLib.Format(p10, IceFishingConfig.HTMLColor, ""), split(" " .. IceFishingConfig.CurrencyName))
    end

    local CandyConfig = p8.Config.CandyConfig

    if p9 == CandyConfig.Currency then
        return p8.Vendors.TableUtil.Combine(p8.Vendors.MoneyLib.Format(p10, CandyConfig.HTMLColor, ""), split(" Candy Corn"))
    end

    return p8.Vendors.MoneyLib.Format(p10, p8.Content.Colors:GetHTML("Green"), "$")
end

local function saleText(p11, p12, p13, p14) -- line: 136
    -- upvalues: split (copy), priceText (copy)
    local Combine = p11.Vendors.TableUtil.Combine
    local IceFishingConfig = p11.Config.IceFishingConfig

    p14 = p14 or 0

    local v7 = {}

    if p12 > 0 then
        v7 = priceText(p11, "Cash", p12)
    end

    if p13 > 0 then
        v7 = Combine(if #v7 > 0 then Combine(v7, split(" and ")) else v7, priceText(p11, p11.Config.CandyConfig.Currency, p13))
    end

    if p14 > 0 then
        v7 = Combine(if #v7 > 0 then Combine(v7, split(" and ")) else v7, priceText(p11, IceFishingConfig.Currency, p14))
    end

    if #v7 ~= 0 then
        return v7
    end

    return (priceText(p11, if IceFishingConfig.OnIsland(p11.PlayerData:Get()) then IceFishingConfig.Currency else "Cash", 0))
end

local function passTag(p15) -- line: 162
    -- upvalues: split (copy)
    if p15:HasDoubleCoins() then
        return split(" (x2)")
    end

    return {}
end

local t6 = { 1, 2, 5 }

local function niceValuesBelow(p16) -- line: 172
    -- upvalues: t6 (copy)
    local t7 = {}
    local n1 = 1

    while n1 < p16 do
        for _, v9 in ipairs(t6) do
            local v10 = v9 * n1

            if v10 < p16 then
                table.insert(t7, v10)
            end
        end

        n1 *= 10
    end

    return t7
end

function t1.BuildUnderRungs(_, p18) -- line: 187
    -- upvalues: niceValuesBelow (copy)
    table.sort(p18, function(p19, p20) -- line: 188
        return p19.Value < p20.Value
    end)

    local Value = p18[#p18].Value

    local function under(p21) -- line: 193
        -- upvalues: p18 (copy)
        local n2 = 0
        local n3 = 0

        for _, v11 in ipairs(p18) do
            if v11.Value < p21 then
                n2 += 1
                n3 += v11.Value
            end
        end

        return n2, n3
    end

    local t8 = {}

    local function push(p22, p23) -- line: 205
        -- upvalues: p18 (copy), t8 (copy)
        local n4 = 0
        local n5 = 0

        for _, v12 in ipairs(p18) do
            if v12.Value < p22 then
                n4 += 1
                n5 += v12.Value
            end
        end

        local v13 = t8[#t8]

        if n4 == 0 or v13 and v13.Count == n4 then
            return
        end

        table.insert(t8, {
            Threshold = p22,
            Count = n4,
            Total = n5,
            KeepBest = p23
        })
    end

    local v14 = niceValuesBelow(Value)

    for i = 1, 3 do
        local v16 = math.floor(#p18 * i / 4)
        local v17, v18

        for _, v19 in ipairs(v14) do
            local n6 = 0
            local n7 = 0

            for _, v20 in ipairs(p18) do
                if v20.Value < v19 then
                    n6 += 1
                    n7 += v20.Value
                end
            end

            local v22 = math.abs(n6 - v16)

            if n6 > 0 and (not v18 or v22 < v18) then
                v18 = v22
                v17 = v19
            end
        end

        if v17 then
            push(v17)
        end
    end

    push(Value, true)

    return t8
end

function t1.SellBurst(p24) -- line: 234
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local ParticleVFX = p24.Modules.VFX.ParticleVFX

    ParticleVFX.Play(HumanoidRootPart, ParticleVFX.Effect("Sell"), 0.5)

    local Money = ParticleVFX.Effect("Money")

    ParticleVFX.Play(HumanoidRootPart, Money and Money:FindFirstChild("Impact"), 0.12)
end

function t1.CoinCount(_, p26) -- line: 245
    -- upvalues: t2 (copy), t3 (copy)
    local v23 = t3[1]
    local v24 = t3[2]
    local v27 = math.clamp((math.log10((math.max(p26, 1))) - v23) / (v24 - v23), 0, 1)

    return (math.round(t2[1] + (t2[2] - t2[1]) * v27))
end

function t1.CoinGui(_) -- line: 251
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local SellCoins = PlayerGui:FindFirstChild("SellCoins")

    if SellCoins then
        return SellCoins
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "SellCoins"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 10
    ScreenGui.Parent = PlayerGui

    return ScreenGui
end

function t1.CashIcon(_) -- line: 270
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Left = HUD and HUD:FindFirstChild("Left")
    local Stats = Left and Left:FindFirstChild("Stats")
    local Content = Stats and Stats:FindFirstChild("Content")
    local Cash = Content and Content:FindFirstChild("Cash")
    local Icon = Cash and Cash:FindFirstChild("Icon")

    return if Icon and Icon:IsA("GuiObject") then Icon else nil
end

function t1.PunchCashIcon(_, p30) -- line: 284
    -- upvalues: TweenService (copy)
    local SellPunch = p30:FindFirstChild("SellPunch")

    if not SellPunch then
        SellPunch = Instance.new("UIScale")
        SellPunch.Name = "SellPunch"
        SellPunch.Parent = p30
    end

    local tween = TweenService:Create(SellPunch, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.15
    })

    tween.Completed:Once(function(p31) -- line: 293
        -- upvalues: SellPunch (ref), TweenService (copy)
        if p31 == Enum.PlaybackState.Completed then
            TweenService:Create(SellPunch, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        end
    end)
    tween:Play()
end

function t1.LaunchCoins(p32, p33, p34, p35) -- line: 302
    -- upvalues: RunService (copy), t4 (copy), v1 (copy)
    local v29 = p32:CoinGui()
    local CurrentCamera = workspace.CurrentCamera

    if not (v29 and CurrentCamera) then
        return
    end

    local ViewportSize = CurrentCamera.ViewportSize
    local v30 = Vector2.new(ViewportSize.X * v1.X, ViewportSize.Y * v1.Y)
    local v31 = p33 and (p33.PrimaryPart or p33:FindFirstChild("HumanoidRootPart"))

    if v31 then
        local v32, v33 = CurrentCamera:WorldToViewportPoint(v31.Position)

        if v33 then
            v30 = Vector2.new(v32.X, v32.Y)
        end
    end

    local v34 = ViewportSize.Y * 0.05
    local t10 = {}

    for i = 1, p35 do
        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.Name = "Coin"
        ImageLabel.Image = "rbxassetid://138186839732653"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Size = UDim2.fromOffset(v34, v34)
        ImageLabel.Position = UDim2.fromOffset(v30.X, v30.Y)
        ImageLabel.Visible = false
        ImageLabel.Parent = v29
        table.insert(t10, {
            Done = false,
            Label = ImageLabel,
            From = v30 + Vector2.new(math.random() - 0.5, math.random() - 0.5) * ViewportSize.Y * 0.03 * 2,
            Delay = (i - 1) * 0.04,
            Spin = t4[1] + math.random() * (t4[2] - t4[1]),
            Phase = math.random() * 3.141592653589793
        })
    end

    local elapsed = os.clock()
    local v35 = false
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 346
        -- upvalues: p32 (copy), p34 (copy), ViewportSize (copy), v34 (copy), t10 (copy), elapsed (copy), v35 (ref), connection (ref)
        if p34.Parent then
            local v36 = p34.AbsolutePosition + p34.AbsoluteSize / 2
            local v37 = os.clock() - elapsed
            local n8 = 0

            for _, v38 in ipairs(t10) do
                if not v38.Done then
                    n8 += 1

                    if not (v37 < v38.Delay) then
                        local v40 = math.clamp((v37 - v38.Delay) / 0.45, 0, 1)

                        if v40 >= 1 then
                            v38.Done = true
                            v38.Label:Destroy()

                            if not v35 then
                                v35 = true
                                p32.Modules.Sound.Play({
                                    Name = "Tick",
                                    Volume = 0.15
                                })
                                p32:PunchCashIcon(p34)
                            end
                        else
                            local v41 = v40 * v40 * (3 - v40 * 2)
                            local v42 = (v38.From + v36) / 2 - Vector2.new(0, ViewportSize.Y * 0.12)
                            local v43 = v38.From * (1 - v41) ^ 2 + v42 * 2 * (1 - v41) * v41 + v36 * v41 ^ 2
                            local v44 = v41 * -0.55 + 1
                            local v48 = math.max(math.abs((math.cos(v38.Spin * v40 + v38.Phase))), 0.2)

                            v38.Label.Visible = true
                            v38.Label.Position = UDim2.fromOffset(v43.X, v43.Y)
                            v38.Label.Size = UDim2.fromOffset(v34 * v44 * v48, v34 * v44)
                        end
                    end
                end
            end

            if n8 == 0 then
                connection:Disconnect()
            end
        else
            for _, v49 in ipairs(t10) do
                v49.Label:Destroy()
            end

            connection:Disconnect()
        end
    end)
end

function t1.FlyCoins(p36, p37, p38) -- line: 396
    -- upvalues: GuiService (copy)
    if p38 and not (p38 <= 0) then
        local v50 = p36:CashIcon()

        if v50 then
            if GuiService.ReducedMotionEnabled then
                p36.Modules.Sound.Play({
                    Name = "Tick",
                    Volume = 0.15,
                    Delay = 0.8
                })
            else
                local v51 = p36:CoinCount(p38)

                task.delay(0.35, function() -- line: 411
                    -- upvalues: p36 (copy), p37 (copy), v50 (copy), v51 (copy)
                    p36:LaunchCoins(p37, v50, v51)
                end)
            end
        end
    end
end

function t1.FlyOne(p39, p40, p41, p42) -- line: 416
    -- upvalues: RunService (copy)
    local v52 = p40.Data and p40.Data.Mutation

    local function v53() -- line: 418
        -- upvalues: p39 (copy), p40 (copy), v52 (copy)
        return p39.Content.Item.Fish:GetInstance({
            Name = p40.Name,
            Data = {
                Mutation = v52,
                Bandaged = p40.Data and p40.Data.Bandaged
            }
        })
    end

    local ok, result = pcall(v53)

    if ok and result then
        if result.PrimaryPart then
            local BasePart = result:QueryDescendants("BasePart")
            local t14 = {}

            for _, v54 in ipairs(BasePart) do
                v54.Anchored = true
                v54.CanCollide = false
                v54.CanQuery = false
                v54.CanTouch = false
                v54.CastShadow = false
                t14[v54] = v54.Transparency
            end

            local _, BoundingBox = result:GetBoundingBox()

            local function v55() -- line: 441
                -- upvalues: result (copy), BoundingBox (copy)
                result:ScaleTo(2.5 / math.max(BoundingBox.Magnitude, 0.1))
            end

            pcall(v55)
            result.Parent = workspace

            local v56 = p41.Position + Vector3.new(0, 2, 0)
            local v59 = Vector3.new(math.random(), math.random(), math.random()) * 10
            local elapsed = os.clock()
            local connection

            connection = RunService.RenderStepped:Connect(function() -- line: 450
                -- upvalues: p42 (copy), result (copy), t14 (copy), v56 (copy), v59 (copy), elapsed (copy), connection (ref)
                local v61 = math.clamp((os.clock() - elapsed) / 0.5, 0, 1)
                local v65 = v56:Lerp(p42.Position + Vector3.new(0, 2, 0), v61) + Vector3.new(0, math.sin(v61 * 3.141592653589793) * 7, 0)

                result:PivotTo(CFrame.new(v65) * CFrame.Angles(v59.X * v61, v59.Y * v61, v59.Z * v61))

                if v61 > 0.7 then
                    local v66 = (v61 - 0.7) / 0.30000000000000004

                    for v67, v68 in pairs(t14) do
                        v67.Transparency = v68 + (1 - v68) * v66
                    end
                end

                if not (v61 >= 1) then
                    return
                end

                connection:Disconnect()
                result:Destroy()
            end)
        else
            result:Destroy()
        end
    end
end

function t1.FlyFish(p43, p44, p45) -- line: 470
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v69 = p44.PrimaryPart or p44:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and v69 then
        for i = 1, math.min(#p45, 10) do
            local v71 = p45[i]

            task.delay((i - 1) * 0.07, function() -- line: 480
                -- upvalues: p43 (copy), v71 (copy), HumanoidRootPart (copy), v69 (copy)
                p43:FlyOne(v71, HumanoidRootPart, v69)
            end)
        end
    end
end

function t1.OnAdded(p46, p47) -- line: 486
    -- upvalues: t5 (copy), split (copy), quoteValue (copy), priceText (copy), saleText (copy), passTag (copy)
    local Combine = p46.Vendors.TableUtil.Combine

    task.spawn(p46.CheckDoubleCoins, p46)

    local v115 = p46.Modules.Interaction.Dialog.New(p47):AddHeader({
        Text = "Fresh catch? I'll buy it!"
    }):AddProximity({
        Name = "TalkProximity",
        ActionText = "Talk",
        MaxActivationDistance = 12,
        RequiresLineOfSight = false,
        Parent = p47
    }):AddSelection({
        Text = "How much is this?",
        Button = Enum.KeyCode.DPadRight,
        Callback = function(p48) -- Callback | line: 504
            -- upvalues: p46 (copy), Combine (copy), split (copy), quoteValue (copy), priceText (copy)
            local EquippedItemData = p46.Services.Backpack:GetEquippedItemData()

            if not EquippedItemData then
                p48:Talk("You are not holding anything!")

                return
            end

            if EquippedItemData.Type ~= "Fish" then
                p48:Talk("I only buy fish!")

                return
            end

            local v73 = p46.Content.Item.Fish:Get(EquippedItemData.Name, true)

            if v73 and (not v73.SellPrice or v73.Relic) then
                p48:Talk("This fish is not for sale!")
            else
                local IceFishingConfig = p46.Config.IceFishingConfig
                local Currency, v74

                if IceFishingConfig.IsIceFish(EquippedItemData.Name) then
                    Currency = IceFishingConfig.Currency
                    v74 = IceFishingConfig.ShardsFor(EquippedItemData.Name, EquippedItemData.Data and EquippedItemData.Data.Mutation, EquippedItemData.Data and EquippedItemData.Data.Bandaged)
                else
                    local v75 = quoteValue(p46, EquippedItemData)

                    if not v75 then
                        p48:Talk("Hmm, I can't price that right now. Try again!")

                        return
                    end

                    Currency, v74 = p46.Config.CandyConfig.Payout(p46, p46.PlayerData:Get(), EquippedItemData.Name, v75)
                end

                p48:Talk((Combine(Combine(Combine(Combine({}, split("That ")), p46.Services.Item:FullNameTable(EquippedItemData, {
                    RarityHTMLColor = p46.Content.Colors:RarityToHTML(p46.Services.Item:GetRarityName(EquippedItemData))
                })), split(" is worth ")), priceText(p46, Currency, v74))))
            end
        end
    }):AddSelection({
        Text = "Sell holding fish",
        Button = Enum.KeyCode.DPadDown,
        Callback = function(p49) -- Callback | line: 546
            -- upvalues: p46 (copy), p47 (copy), Combine (copy), t5 (copy), split (copy), priceText (copy), passTag (copy)
            local EquippedItemData, EquippedItemData2 = p46.Services.Backpack:GetEquippedItemData()

            if not EquippedItemData then
                p49:Talk("You are not holding anything!")

                return
            end

            if EquippedItemData.Type ~= "Fish" then
                p49:Talk("I only buy fish!")

                return
            end

            if p46.Modules.Items.Lock.IsLocked(EquippedItemData) then
                p49:Talk("You'll have to unlock that one first!")
            else
                local v80 = p46.Content.Item.Fish:Get(EquippedItemData.Name, true)

                if v80 and (not v80.SellPrice or v80.Relic) then
                    p49:Talk("This fish is not for sale!")
                else
                    local CandyConfig = p46.Config.CandyConfig

                    if CandyConfig.SellsHere(p46, p46.PlayerData:Get(), EquippedItemData.Name) then
                        local IceFishingConfig = p46.Config.IceFishingConfig

                        if IceFishingConfig.SellsHere(p46.PlayerData:Get(), EquippedItemData.Name) then
                            if IceFishingConfig.IsIceFish(EquippedItemData.Name) and IceFishingConfig.ShardsFor(EquippedItemData.Name, EquippedItemData.Data and EquippedItemData.Data.Mutation, EquippedItemData.Data and EquippedItemData.Data.Bandaged) <= 0 then
                                p49:Talk("That one isn't worth any Ice Shards yet. Keep it for your Index!")
                            else
                                local RarityName = p46.Services.Item:GetRarityName(EquippedItemData)

                                local function sellHeld(p50) -- line: 582
                                    -- upvalues: EquippedItemData (copy), EquippedItemData2 (copy), IceFishingConfig (copy), RarityName (copy), p46 (copy), p47 (copy), Combine (copy), split (copy), priceText (copy), passTag (copy)
                                    local v81 = p46.Events.Client("Sell"):Invoke(5, EquippedItemData2)

                                    if not (v81 and v81 > 0) then
                                        return
                                    end

                                    p46:NoteTutorialSale()
                                    p46.Modules.Sound.Play("Sell")
                                    p46:SellBurst()
                                    p46:FlyFish(p47, {
                                        EquippedItemData
                                    })

                                    local v84 = Combine(Combine(Combine({}, split("You sold ")), p46.Services.Item:FullNameTable(EquippedItemData, {
                                        RarityHTMLColor = p46.Content.Colors:RarityToHTML(RarityName)
                                    })), split(" for "))
                                    local v85 = if IceFishingConfig.IsIceFish(EquippedItemData.Name) then IceFishingConfig.Currency else p46.Config.CandyConfig.CurrencyOf(p46, EquippedItemData.Name)

                                    if v85 ~= IceFishingConfig.Currency and v85 ~= p46.Config.CandyConfig.Currency then
                                        p46:FlyCoins(p47, v81)
                                    end

                                    local v86 = Combine(v84, priceText(p46, v85, v81))

                                    if v85 ~= IceFishingConfig.Currency then
                                        v86 = Combine(v86, passTag(p46))
                                    end

                                    p50:Talk(v86)
                                end

                                if t5[RarityName] then
                                    return p49:Confirm({
                                        Text = Combine(Combine(Combine({}, split("Sell your " .. RarityName .. " ")), p46.Services.Item:FullNameTable(EquippedItemData, {
                                            RarityHTMLColor = p46.Content.Colors:RarityToHTML(RarityName)
                                        })), split("? This can't be undone.")),
                                        Options = {
                                            {
                                                Text = "Confirm Sell",
                                                Callback = sellHeld
                                            },
                                            {
                                                Text = "Nevermind",
                                                Callback = function(p51) -- Callback | line: 624
                                                    p51:Talk("Alright!")
                                                end
                                            }
                                        }
                                    })
                                end

                                sellHeld(p49)
                            end
                        else
                            p49:Talk(IceFishingConfig.WrongSellerText(EquippedItemData.Name))
                        end
                    else
                        p49:Talk(CandyConfig.WrongSellerText(p46, EquippedItemData.Name))
                    end
                end
            end
        end
    }):AddSelection({
        Text = "Sell All Fish",
        Button = Enum.KeyCode.DPadLeft,
        Callback = function(p52) -- Callback | line: 634
            -- upvalues: p46 (copy), p47 (copy), Combine (copy), split (copy), quoteValue (copy), saleText (copy), passTag (copy)
            local t21 = {}
            local t22 = {}
            local CandyConfig, IceFishingConfig = p46.Config.CandyConfig, p46.Config.IceFishingConfig
            local v90 = p46.PlayerData:Get()
            local v91 = CandyConfig.CurrencyHere(v90)
            local n9 = 0
            local n10 = 0
            local n11 = 0
            local v92 = true
            local Name

            for _, v93 in pairs(v90.Inventory) do
                if v93.Type == "Fish" and not p46.Modules.Items.Lock.IsLocked(v93) then
                    local v94 = p46.Content.Item.Fish:Get(v93.Name, true)

                    if v94 and not v94.Relic then
                        if not v94.SellPrice or CandyConfig.SellsHere(p46, v90, v93.Name) and IceFishingConfig.SellsHere(v90, v93.Name) then
                            if v94.SellPrice and IceFishingConfig.IsIceFish(v93.Name) then
                                local v99 = IceFishingConfig.ShardsFor(v93.Name, v93.Data and v93.Data.Mutation, v93.Data and v93.Data.Bandaged)

                                if v99 > 0 then
                                    table.insert(t21, v93)
                                    n11 += v99
                                end
                            elseif v94.SellPrice then
                                local v100 = if v92 then quoteValue(p46, v93) else nil

                                table.insert(t21, v93)

                                if v100 then
                                    local v101, v102 = CandyConfig.Payout(p46, v90, v93.Name, v100)

                                    if v101 == CandyConfig.Currency then
                                        n10 += v102
                                    else
                                        n9 += v102
                                    end

                                    if v101 == v91 then
                                        table.insert(t22, {
                                            Item = v93,
                                            Value = v102
                                        })
                                    end
                                else
                                    v92 = false
                                end
                            end
                        else
                            Name = Name or v93.Name
                        end
                    end
                end
            end

            if #t21 == 0 then
                p52:Talk(if not Name then "You have no fish to sell!" elseif IceFishingConfig.SellsHere(v90, Name) then CandyConfig.WrongSellerText(p46, Name) else IceFishingConfig.WrongSellerText(Name))
            else
                local function sellWith(p53, p54, p55) -- line: 687
                    -- upvalues: IceFishingConfig (copy), v90 (copy), p46 (copy), p47 (copy), Combine (copy), split (copy), saleText (copy), passTag (copy)
                    local v103 = p46.Events.Client("SellAll"):Invoke(5, "Fish", p54)

                    if not v103 or not (v103.Amount > 0) then
                        p53:Talk(p54 and "Nothing to sell under that!" or "You have no fish to sell!")

                        return
                    end

                    p46:NoteTutorialSale()
                    p46.Modules.Sound.Play("Sell")
                    p46:SellBurst()
                    p46:FlyFish(p47, p55)
                    p46:FlyCoins(p47, v103.Value)

                    local v104 = Combine({}, split("Sold "))

                    string.gsub("x" .. tostring(v103.Amount), ".", function(p56) -- line: 703
                        -- upvalues: v104 (ref)
                        local v105 = string.format("<font color='rgb(12,144,255)'>%s</font>", p56)

                        table.insert(v104, v105)

                        return v105
                    end)
                    v104 = Combine(v104, split(" fish for "))
                    v104 = Combine(v104, (saleText(p46, v103.Value, v103.Candy or 0, v103.Shards or 0)))

                    if not IceFishingConfig.OnIsland(v90) then
                        v104 = Combine(v104, passTag(p46))
                    end

                    if v103.Boost then
                        local v107 = v104

                        v104 = Combine(v107, split(string.format(" (x%s %s!)", tostring(v103.Boost), (tostring(v103.BoostName or "boss bonus")))))
                    end

                    p53:Talk(v104)
                end

                local function sellAll(p57) -- line: 720
                    -- upvalues: t21 (copy), sellWith (copy)
                    sellWith(p57, nil, t21)
                end

                local function sellUnder(p58) -- line: 724
                    -- upvalues: t22 (copy), CandyConfig (copy), v91 (copy), sellWith (copy), p46 (copy)
                    if #t22 == 0 then
                        return p58:Talk("Nothing to sell under that!")
                    end

                    local v110 = p46:BuildUnderRungs(t22)
                    local t26 = {}

                    for _, v111 in ipairs(v110) do
                        local t27 = {}

                        for _, v112 in ipairs(t22) do
                            if v112.Value < v111.Threshold then
                                table.insert(t27, v112.Item)
                            end
                        end

                        table.insert(t26, {
                            Text = string.format(v111.KeepBest and "Under %s%s%s, keep best (%d fish)" or "Under %s%s%s (%d fish)", v91 == CandyConfig.Currency and "" or "$", p46.Vendors.MoneyLib.HandleMillion(v111.Threshold), v91 == CandyConfig.Currency and " Candy Corn" or "", v111.Count),
                            Callback = function(p59) -- Callback | line: 745
                                -- upvalues: t27 (copy), v111 (copy), sellWith (copy)
                                sellWith(p59, v111.Threshold, t27)
                            end
                        })
                    end

                    table.insert(t26, {
                        Text = "Nevermind",
                        Callback = function(p60) -- Callback | line: 752
                            p60:Talk("Alright!")
                        end
                    })

                    return p58:Confirm({
                        Text = #v110 > 0 and "Sell every fish worth less than..." or "Nothing cheaper than your best fish!",
                        Options = t26
                    })
                end

                if not ((p46.PlayerData:Get().Tutorial or 100) < 100) then
                    if not v92 then
                        return p52:Confirm({
                            Text = "Are you sure to sell all your fish?",
                            Options = {
                                {
                                    Text = "Confirm Sell",
                                    Callback = sellAll
                                },
                                {
                                    Text = "Nevermind",
                                    Callback = function(p61) -- Callback | line: 772
                                        p61:Talk("Alright!")
                                    end
                                }
                            }
                        })
                    end

                    return p52:Confirm({
                        Text = Combine(("Are you sure to sell all for "):split(""), Combine(saleText(p46, n9, n10, n11), split("?"))),
                        Options = if IceFishingConfig.OnIsland(v90) then {
                            {
                                Text = "Confirm Sell",
                                Callback = sellAll
                            },
                            {
                                Text = "Nevermind",
                                Callback = function(p62) -- Callback | line: 790
                                    p62:Talk("Alright!")
                                end
                            }
                        } else {
                            {
                                Text = "Confirm Sell",
                                Callback = sellAll
                            },
                            {
                                Text = "Sell under..",
                                Callback = sellUnder
                            },
                            {
                                Text = "Nevermind",
                                Callback = function(p63) -- Callback | line: 797
                                    p63:Talk("Alright!")
                                end
                            }
                        }
                    })
                end

                sellWith(p52, nil, t21)
            end
        end
    }):AddSelection({
        Text = "x2 Coins Gamepass",
        Button = Enum.KeyCode.DPadUp,
        Visible = function() -- Visible | line: 807
            -- upvalues: p46 (copy)
            local v114 = p46.PlayerData:Get()

            if v114 and not ((v114.Tutorial or 0) < 100) then
                p46:CheckDoubleCoins()

                if not p46:HasDoubleCoins() then
                    if not p46.PassOwned then
                        return true
                    end

                    p46:RequestRestore()
                end
            end

            return false
        end,
        Callback = function(p64) -- Callback | line: 822
            -- upvalues: p46 (copy)
            p64:Talk("The x2 Coins gamepass doubles the coins you get from selling fish.")
            p46.Services.Monetization:Prompt({
                Name = "x2 Coins"
            })
        end
    }):AddSelection({
        Text = "Exit",
        Button = Enum.KeyCode.ButtonB,
        Callback = function(p65) -- Callback | line: 830
            p65:Talk("Bye!")
        end
    })

    p46.Dialogs[p47] = v115
end

function t1.OnRemoved(p66, p67) -- line: 837
    local v116 = p66.Dialogs[p67]

    if not v116 then
        return
    end

    p66.Dialogs[p67] = nil
    v116:Clean()

    if v116.Proximity then
        v116.Proximity.Clear()
    end
end

return t1
