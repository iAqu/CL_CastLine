-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local IceFishingConfig = require(ReplicatedStorage.Shared.Config.IceFishingConfig)
local Animation = require(ReplicatedStorage.Shared.UI.Modules.Animation)
local Scene = require(script.Parent.Scene)
local t1 = {}

t1.__index = t1

local v1 = Color3.fromRGB(255, 70, 70)
local v2 = UDim2.fromScale(0.4, 1.6)
local v3 = UDim2.fromScale(0.28, 0.48)
local v4 = UDim2.fromScale(1, 1)
local v5 = UDim2.fromScale(0, 1)
local v6 = UDim2.fromScale(0.5, 0.64)
local v7 = UDim2.fromScale(0.26, 0.64)
local v8 = UDim2.fromScale(0.62, 0.52)
local v9 = UDim2.fromScale(0.43, 0.52)
local v10 = Color3.new(1, 1, 1)
local v11 = Color3.new(0, 0, 0)
local v12 = Color3.fromRGB(150, 150, 155)
local v13 = Color3.fromRGB(70, 90, 100)
local v14 = Color3.fromRGB(170, 180, 186)
local v15 = Color3.fromRGB(110, 255, 130)
local v16 = UDim2.fromScale(0.25, 0)
local v17 = Color3.fromRGB(255, 80, 83)
local v18 = Color3.fromRGB(235, 248, 255)
local v19 = Random.new()

local function ease(p1, p2, p3) -- line: 146
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(p1, p2, p3)
end

local function setTextFade(p4, p5) -- line: 150
    p4.TextTransparency = p5

    local UIStroke = p4:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = p5
    end
end

local function fadeText(p6, p7, p8) -- line: 158
    -- upvalues: TweenService (copy)
    local v20 = TweenInfo.new(p8, Enum.EasingStyle.Sine)

    TweenService:Create(p6, v20, {
        TextTransparency = p7
    }):Play()

    local UIStroke = p6:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        TweenService:Create(UIStroke, v20, {
            Transparency = p7
        }):Play()
    end
end

local function uiScale(p9) -- line: 167
    local n1 = 1

    while p9 and p9:IsA("GuiObject") do
        local UIScale = p9:FindFirstChildOfClass("UIScale")

        if UIScale then
            n1 *= UIScale.Scale
        end

        p9 = p9.Parent
    end

    return n1
end

local function fitRow(p10) -- line: 179
    -- upvalues: uiScale (copy)
    local v22 = uiScale(p10)
    local v23 = p10.AbsoluteSize.X / v22
    local v24 = p10.AbsoluteSize.Y / v22

    if not (v23 <= 0) and not (v24 <= 0) then
        local UIListLayout = p10:FindFirstChildOfClass("UIListLayout")
        local v27 = math.max(1, (math.floor(v24 * 0.92)))
        local t2 = {}
        local n2 = 0
        local n3 = 0
        local n4 = 0

        for _, child in ipairs(p10:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible then
                n4 += 1

                if child:IsA("TextLabel") then
                    child.TextSize = v27
                    table.insert(t2, child)
                    n2 += child.TextBounds.X
                elseif child:IsA("ImageLabel") then
                    n3 += v24
                else
                    n3 += child.Size.X.Scale * v23
                end
            end
        end

        local v28 = if UIListLayout then UIListLayout.Padding.Scale * v23 else 0
        local v31 = v23 - n3 - math.max(n4 - 1, 0) * v28

        if v31 < n2 and n2 > 0 then
            local v34 = math.max(1, (math.floor(v27 * v31 / n2)))

            for _, v35 in ipairs(t2) do
                v35.TextSize = v34
            end
        end
    end
end

local function wireRow(p11) -- line: 216
    -- upvalues: IceFishingConfig (copy), fitRow (copy)
    local function fit() -- line: 217
        -- upvalues: p11 (copy), fitRow (copy)
        fitRow(p11)
    end

    p11:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)

    for _, child in ipairs(p11:GetChildren()) do
        if child:IsA("TextLabel") then
            child:GetPropertyChangedSignal("Text"):Connect(fit)
        elseif child:IsA("ImageLabel") and IceFishingConfig.Icon ~= "" then
            child.Image = IceFishingConfig.Icon
        end
    end

    fitRow(p11)
end

function t1.new(p12, p13, p14, p15, p16) -- line: 231
    -- upvalues: TweenService (copy), UserInputService (copy), IceFishingConfig (copy), t1 (copy), v2 (copy), v3 (copy), v14 (copy), v16 (copy), wireRow (copy)
    local self = setmetatable({}, t1)

    self.Gui = p12
    self.Root = p12.Root
    self.Fish = p13
    self.Money = p14
    self.RarityColor = p15
    self.Play = p16
    self.Slots = {}
    self.SlotColors = {}
    self.Ring = self.Root.Progress:FindFirstChild("Ring", true)
    self.Ring.UIStroke.Transparency = 1
    self.RingToken = 0

    for i = 1, IceFishingConfig.MaxLevel do
        self.Slots[i] = self.Root.Progress["L" .. i]
    end

    self.Homes = {
        Idle = self.Root.Idle.Position,
        Run = self.Root.Run.Position,
        Swing = self.Root.Swing.Position,
        Offer = self.Root.Offer.Position,
        Luck = self.Root.Luck.Position
    }
    self.Aways = {
        Luck = v16
    }
    self.AutoHome = self.Root.Auto.Position
    self.StagesHome = self.Root.Stages.Position
    self.WalletHome = self.Root.Wallet.Position
    self.ToastHome = self.Root.Toast.Position
    self.Shown = {}
    self.BuildToken = 0
    self.ToastToken = 0
    self.BannerToken = 0
    self.FxToken = 0
    self.DrainToken = 0
    self.Counts = {}
    self.IntroUntil = 0
    self.BestShown = 0
    self.WalletValue = 0
    self.Root.Idle.Visible = false
    self.Root.Run.Visible = false
    self.Root.Swing.Visible = false
    self.Root.Offer.Visible = false
    self.Root.Luck.Visible = false

    if UserInputService.TouchEnabled then
        for _, v37 in ipairs({ "Stages", "Idle", "Run", "Swing", "Offer", "Auto", "Luck" }) do
            local UIScale = Instance.new("UIScale")

            UIScale.Name = "TouchScale"
            UIScale.Scale = 1.2
            UIScale.Parent = self.Root[v37]
        end

        for _, v38 in ipairs({
                self.Root.Auto.Stop.Less,
                self.Root.Auto.Stop.More
            }) do
            v38.Size = v2
            v38.Label.Size = v3
        end
    end

    self.PriceColor = self.Root.Luck.Upgrade.Price.Amount.TextColor3

    for _, v39 in ipairs({
            self.Root.Run.Claim.Value,
            self.Root.Run.Bait.Value,
            self.Root.Swing.Stake.Row,
            self.Root.Auto.Toggle.Price,
            self.Root.Luck.Upgrade.Price
        }) do
        wireRow(v39)
    end

    if not self.Root.Swing:FindFirstChild("Odds") then
        local clone = self.Root.Swing.Hint:Clone()

        clone.Name = "Odds"
        clone.RichText = true
        clone.Text = ""
        clone.Position = UDim2.fromScale(0.5, 0.05)
        clone.Size = UDim2.fromScale(0.8, 0.15)
        clone.Parent = self.Root.Swing
    end

    local Chance = self.Root:FindFirstChild("Chance")

    if not Chance then
        Chance = self.Root.Toast:Clone()
        Chance.Name = "Chance"
        Chance.RichText = true
        Chance.Text = ""
        Chance.Position = UDim2.fromScale(0.5, 0.8)
        Chance.Size = UDim2.fromScale(0.6, 0.06)
        Instance.new("UIScale").Parent = Chance
        Chance.Parent = self.Root
    end

    Chance.Visible = false
    self.Chance = Chance
    self.ChanceToken = 0
    self.GuideTargets = {
        Fish = self.Root.Idle.Fish,
        Bait = self.Root.Run.Bait,
        Claim = self.Root.Run.Claim
    }

    local Aim = self.Root.Luck:FindFirstChild("Aim")

    if not Aim then
        Aim = Instance.new("Frame")
        Aim.Name = "Aim"
        Aim.BackgroundTransparency = 1
        Aim.AnchorPoint = Vector2.new(0.5, 0.5)
        Aim.Position = UDim2.fromScale(0.5, 1.75)
        Aim.Size = UDim2.fromScale(1, 1)
        self.Root.Luck.Info:Clone().Parent = Aim
        self.Root.Luck.Upgrade:Clone().Parent = Aim
        Aim.Parent = self.Root.Luck
    end

    Aim.Visible = false
    Aim.Upgrade.Price.Amount.TextColor3 = self.PriceColor
    wireRow(Aim.Upgrade.Price)
    self.Aim = Aim

    if not self.Root.Luck:FindFirstChild("Note") then
        local clone = self.Root.Luck.Info:Clone()

        clone.Name = "Note"
        clone.RichText = false
        clone.Text = "Only Ice Luck works here"
        clone.TextColor3 = v14
        clone.Position = UDim2.fromScale(0.5, -0.12)
        clone.Size = UDim2.fromScale(1, 0.26)
        clone.Parent = self.Root.Luck
    end

    self:BuildCinema()
    TweenService:Create(self.Root.Idle.Fish.Label.UIScale, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = 1.07
    }):Play()
    TweenService:Create(self.Root.Run.Bait.Label.UIScale, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = 1.02
    }):Play()

    return self
end

function t1:BuildCinema() -- line: 346
    -- upvalues: v10 (copy), v11 (copy)
    self.Bars = {}

    for v40, v41 in ipairs({ -0.05, 1.05 }) do
        local Frame = Instance.new("Frame")

        Frame.Name = "CinemaBar"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BorderSizePixel = 0
        Frame.BackgroundColor3 = v11
        Frame.Size = UDim2.fromScale(1.02, 0.1)
        Frame.Position = UDim2.fromScale(0.5, v41)
        Frame.ZIndex = 0
        Frame.Parent = self.Gui
        self.Bars[v40] = {
            Frame = Frame,
            Away = Frame.Position,
            Home = UDim2.fromScale(0.5, v40 == 1 and 0.05 or 0.95)
        }
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "CinemaStripe"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = v10
    Frame.BackgroundTransparency = 0.58
    Frame.Size = UDim2.fromScale(0, 0.2)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Visible = false
    Frame.ZIndex = 0
    Frame.Parent = self.Gui

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 90
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.2),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.75, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGradient.Parent = Frame
    self.Stripe = Frame
end

function t1:Letterbox(p19) -- line: 384
    -- upvalues: TweenService (copy)
    for _, v42 in ipairs(self.Bars) do
        TweenService:Create(v42.Frame, TweenInfo.new(if p19 then 0.32 else 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = if p19 then v42.Home else v42.Away
        }):Play()
    end
end

function t1:SweepStripe(p21) -- line: 390
    -- upvalues: TweenService (copy)
    self.StripeToken = (self.StripeToken or 0) + 1

    local StripeToken, Stripe = self.StripeToken, self.Stripe

    Stripe.BackgroundColor3 = p21
    Stripe.BackgroundTransparency = 0.58
    Stripe.Size = UDim2.fromScale(0, 0.2)
    Stripe.Visible = true
    TweenService:Create(Stripe, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1.02, 0.2)
    }):Play()
    task.delay(0.9, function() -- line: 399
        -- upvalues: self (copy), StripeToken (copy), Stripe (copy), TweenService (copy)
        if StripeToken == self.StripeToken then
            TweenService:Create(Stripe, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.45, function() -- line: 404
                -- upvalues: self (copy), StripeToken (copy), Stripe (copy)
                if StripeToken == self.StripeToken then
                    Stripe.Visible = false
                end
            end)
        end
    end)
end

function t1:LadderRun(p23) -- line: 412
    -- upvalues: TweenService (copy), v10 (copy)
    for i = 1, p23 do
        task.delay((i - 1) * 0.06, function() -- line: 414
            -- upvalues: self (copy), p23 (copy), i (copy), TweenService (copy), v10 (copy)
            local v44 = self.Slots[i]

            if self.Gui.Enabled then
                self:FlashSlot(v44, v10)
                v44.UIScale.Scale = 1.22
                TweenService:Create(v44.UIScale, TweenInfo.new(0.26, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Scale = i == p23 and 1.08 or 1
                }):Play()
                self.Play({
                    Name = "Tick",
                    VolumeScale = 0.5,
                    PlaybackSpeed = 2 ^ ((i - 1) * 2 / 12)
                })
            end
        end)
    end
end

function t1:Bind(p25) -- line: 427
    -- upvalues: Animation (copy)
    local Root = self.Root

    Animation:InitFrame(Root)
    Root.Idle.Fish.Activated:Connect(p25.Fish)
    Root.Idle.Leave.Activated:Connect(p25.Leave)
    Root.Run.Claim.Activated:Connect(p25.Claim)
    Root.Run.Bait.Activated:Connect(p25.Bait)
    Root.Offer.Buy.Activated:Connect(p25.Buy)
    Root.Offer.Close.Activated:Connect(p25.Close)
    Root.Stages.Prev.Activated:Connect(p25.Prev)
    Root.Stages.Next.Activated:Connect(p25.Next)
    Root.Auto.Toggle.Activated:Connect(p25.AutoToggle)
    Root.Auto.Stop.Less.Activated:Connect(p25.AutoLess)
    Root.Auto.Stop.More.Activated:Connect(p25.AutoMore)
    Root.Luck.Upgrade.Activated:Connect(p25.BuyLuck)
    self.Aim.Upgrade.Activated:Connect(p25.BuyAim)
    self.Gui.Catcher.MouseButton1Down:Connect(p25.Tap)
end

function t1:Slide(p27, p28, p29) -- line: 446
    -- upvalues: TweenService (copy)
    if (self.Shown[p27] or false) == p28 then
        return
    end

    self.Shown[p27] = p28

    local v46 = self.Root[p27]
    local v47 = self.Homes[p27]
    local v48 = v47 + (self.Aways[p27] or UDim2.fromScale(0, 0.42))

    if p28 then
        v46.Position = v48
        v46.Visible = true
        TweenService:Create(v46, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, p29 or 0), {
            Position = v47
        }):Play()
    else
        local tween = TweenService:Create(v46, TweenInfo.new(0.24499999999999997, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = v48
        })

        tween.Completed:Once(function() -- line: 461
            -- upvalues: self (copy), p27 (copy), v46 (copy)
            if not self.Shown[p27] then
                v46.Visible = false
            end
        end)
        tween:Play()
    end
end

function t1:SetMode(p31) -- line: 469
    self:Slide("Idle", p31 == "Idle" and not self.AutoRun)
    self:Slide("Run", p31 == "Decide")
    self:Slide("Swing", p31 == "Swing", 0.15)
    self:Slide("Offer", p31 == "Offer")
    self:Slide("Luck", (p31 == "Idle" or self.AutoRun == true) and not self.SidesHeld)

    local Catcher = self.Gui.Catcher

    if p31 == "Swing" then
        Catcher.Visible = not self.SwingAuto
    else
        Catcher.Visible = false
    end

    if p31 ~= "Watch" then
        self:HideChance()
    end
end

function t1:ShowChance(p33) -- line: 481
    -- upvalues: v10 (copy), fadeText (copy)
    self.ChanceToken += 1
    self.Counts[self.Chance] = (self.Counts[self.Chance] or 0) + 1

    local Chance = self.Chance

    Chance.Text = string.format("%d%% catch chance", p33)
    Chance.TextColor3 = v10
    Chance.UIScale.Scale = 1
    Chance.Visible = true
    Chance.TextTransparency = 1

    local UIStroke = Chance:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = 1
    end

    fadeText(Chance, 0, 0.2)
end

function t1:BoostChance(p35, p36, p37) -- line: 493
    -- upvalues: TweenService (copy), v15 (copy)
    local Chance = self.Chance

    if Chance.Visible then
        Chance.UIScale.Scale = 1.2
        TweenService:Create(Chance.UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        TweenService:Create(Chance, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {
            TextColor3 = v15
        }):Play()
        self:CountUp(Chance, p35, p36, 0.45, function(p38) -- line: 501
            -- upvalues: p37 (copy)
            return string.format("%d%% catch chance  <font color=\"#FFFFFF\">%s</font>", p38, p37)
        end)
    end
end

function t1:HideChance() -- line: 506
    -- upvalues: fadeText (copy)
    local Chance = self.Chance

    if not (Chance and Chance.Visible) then
        return
    end

    self.ChanceToken += 1

    local ChanceToken = self.ChanceToken

    fadeText(Chance, 1, 0.25)
    task.delay(0.25, function() -- line: 514
        -- upvalues: self (copy), Chance (copy), ChanceToken (copy)
        if ChanceToken == self.ChanceToken then
            self.Counts[Chance] = (self.Counts[Chance] or 0) + 1
            Chance.Visible = false
        end
    end)
end

function t1:SetAutoRun(p41) -- line: 522
    self.AutoRun = p41
end

function t1:SetSwingAuto(p43) -- line: 526
    self.SwingAuto = p43
end

function t1.FadeState(_, p45, p46) -- line: 530
    -- upvalues: TweenService (copy)
    TweenService:Create(p45, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        BackgroundTransparency = p46 and 0 or 1
    }):Play()
end

function t1:RenderAuto(p48, p49, p50) -- line: 534
    -- upvalues: IceFishingConfig (copy)
    local Auto = self.Root.Auto
    local Toggle = Auto.Toggle

    Toggle.Lock.Visible = not p48
    Toggle.Price.Visible = not p48
    Toggle.Price.Amount.Text = self:ShardText(IceFishingConfig.Upgrades.Auto.Price)
    Toggle.Status.Visible = false
    Toggle.Label.Visible = p48
    Toggle.Label.Text = p49 and "Auto On" or "Auto Off"
    Auto.Title.Visible = not p48
    self:FadeState(Toggle.Fill, p49)
    Auto.Stop.Visible = p48
    Auto.Stop.Label.Text = string.format("Level %d", p50)
    Auto.Stop.Less.Visible = IceFishingConfig.Upgrades.Auto.StopMin < p50
    Auto.Stop.More.Visible = p50 < IceFishingConfig.MaxLevel
end

function t1:RenderLuck(p52) -- line: 551
    -- upvalues: IceFishingConfig (copy)
    local Luck = self.Root.Luck
    local Upgrade = Luck.Upgrade
    local v50 = IceFishingConfig.Upgrades.Luck.Prices[p52 + 1]
    local v52 = math.round(IceFishingConfig.LuckBonus(p52) * 100)
    local Info = Luck.Info

    if v50 then
        Info.Text = string.format("Ice Luck +%d%% > <font color=\"#6EFF82\">+%d%%</font>", v52, (math.round(IceFishingConfig.LuckBonus(p52 + 1) * 100)))
    else
        Info.Text = string.format("Ice Luck +%d%%", v52)
    end

    Upgrade.Label.Text = "Max"
    Upgrade.Label.Visible = v50 == nil
    Upgrade.Price.Visible = v50 ~= nil

    if v50 then
        Upgrade.Price.Amount.Text = self:ShardText(v50)
    end

    self:FadeState(Upgrade.Dim, v50 == nil)
    self.LuckPrice = v50
    self:RenderAfford()
end

function t1:RenderAim(p54, p55) -- line: 568
    -- upvalues: IceFishingConfig (copy)
    local Aim = self.Aim
    local Upgrade = Aim.Upgrade
    local v54 = IceFishingConfig.Upgrades.Aim.Prices[p55 + 1]
    local v56 = math.round(IceFishingConfig.AimShare(p55) * 100)

    Aim.Visible = p54

    local Info = Aim.Info

    if v54 then
        Info.Text = string.format("Auto Aim %d%% > <font color=\"#6EFF82\">%d%%</font>", v56, (math.round(IceFishingConfig.AimShare(p55 + 1) * 100)))
    else
        Info.Text = string.format("Auto Aim %d%%", v56)
    end

    Upgrade.Label.Text = "Max"
    Upgrade.Label.Visible = v54 == nil
    Upgrade.Price.Visible = v54 ~= nil

    if v54 then
        Upgrade.Price.Amount.Text = self:ShardText(v54)
    end

    self:FadeState(Upgrade.Dim, v54 == nil)
    self.AimPrice = v54
    self.AimShare = v56
    self:RenderAfford()
end

function t1:TintPrice(p57, p58) -- line: 587
    -- upvalues: TweenService (copy), v1 (copy)
    local UIGradient = p57:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        UIGradient.Enabled = p58
    end

    TweenService:Create(p57, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        TextColor3 = if p58 then self.PriceColor else v1
    }):Play()
end

function t1:RenderAfford() -- line: 595
    -- upvalues: IceFishingConfig (copy)
    local v59 = self.RealCash or 0

    self:TintPrice(self.Root.Auto.Toggle.Price.Amount, IceFishingConfig.Upgrades.Auto.Price <= v59)

    if self.LuckPrice then
        self:TintPrice(self.Root.Luck.Upgrade.Price.Amount, self.LuckPrice <= v59)
    end

    if self.AimPrice then
        self:TintPrice(self.Aim.Upgrade.Price.Amount, self.AimPrice <= v59)
    end
end

function t1:PopUpgrade(p61) -- line: 606
    -- upvalues: TweenService (copy)
    local UIScale = if p61 == "Luck" then self.Root.Luck.Upgrade.UIScale elseif p61 == "Aim" then self.Aim.Upgrade.UIScale else self.Root.Auto.Toggle.UIScale

    UIScale.Scale = 1.05
    TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()

    if p61 ~= "Auto" then
        return
    end

    local UIScale2 = self.Root.Auto.Stop.UIScale

    UIScale2.Scale = 0
    TweenService:Create(UIScale2, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
end

function t1:Open() -- line: 619
    self.Gui.Enabled = true
    self:Intro()
end

function t1:Intro() -- line: 624
    -- upvalues: TweenService (copy), v16 (copy)
    self.IntroUntil = os.clock() + #self.Slots * 0.035 + 0.34

    for v60, v61 in ipairs(self.Slots) do
        v61.UIScale.Scale = 0
        task.delay(v60 * 0.035, function() -- line: 628
            -- upvalues: v61 (copy), TweenService (copy)
            TweenService:Create(v61.UIScale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        end)
    end

    local Stages = self.Root.Stages

    Stages.Position = self.StagesHome - UDim2.fromScale(0, 0.1)
    TweenService:Create(Stages, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = self.StagesHome
    }):Play()

    local Wallet = self.Root.Wallet

    Wallet.Position = self.WalletHome - UDim2.fromScale(0.14, 0)
    TweenService:Create(Wallet, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = self.WalletHome
    }):Play()

    local Auto = self.Root.Auto

    Auto.Position = self.AutoHome - UDim2.fromScale(v16.X.Scale, 0)
    Auto.Visible = not self.SidesHeld
    TweenService:Create(Auto, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = self.AutoHome
    }):Play()
end

function t1:HoldSides(p65) -- line: 644
    -- upvalues: TweenService (copy), v16 (copy)
    if (self.SidesHeld or false) == p65 then
        return
    end

    self.SidesHeld = p65

    local Auto = self.Root.Auto
    local v62 = self.AutoHome - UDim2.fromScale(v16.X.Scale, 0)

    if p65 then
        self:Slide("Luck", false)

        if Auto.Visible then
            local tween = TweenService:Create(Auto, TweenInfo.new(0.24499999999999997, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = v62
            })

            tween.Completed:Once(function() -- line: 655
                -- upvalues: self (copy), Auto (copy)
                if self.SidesHeld then
                    Auto.Visible = false
                end
            end)
            tween:Play()
        end
    elseif self.Gui.Enabled then
        Auto.Position = v62
        Auto.Visible = true
        TweenService:Create(Auto, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = self.AutoHome
        }):Play()
    end
end

function t1:Close() -- line: 671
    self.Gui.Enabled = false
    self.ToastToken += 1
    self.BannerToken += 1
    self.FxToken += 1
    self.DrainToken += 1
    self.Root.Toast.Visible = false
    self.Root.Banner.Visible = false
    self.ChanceToken += 1
    self.Counts[self.Chance] = (self.Counts[self.Chance] or 0) + 1
    self.Chance.Visible = false
    self.StripeToken = (self.StripeToken or 0) + 1
    self.Stripe.Visible = false

    for _, v63 in ipairs(self.Bars) do
        v63.Frame.Position = v63.Away
    end

    self.WalletHold = false
    self.CoinsFlying = false
    self.Gui.Fx:ClearAllChildren()
    self.AutoRun = false
    self.SwingAuto = false

    for _, v64 in ipairs({ "Idle", "Run", "Swing", "Offer", "Luck" }) do
        self.Shown[v64] = false
        self.Root[v64].Visible = false
    end

    self.Gui.Catcher.Visible = false
end

function t1:Toast(p68, p69, p70) -- line: 699
    -- upvalues: TweenService (copy), v10 (copy), fadeText (copy)
    self.ToastToken += 1

    local ToastToken = self.ToastToken
    local Toast = self.Root.Toast

    Toast.Text = p68
    Toast.TextColor3 = p69 or v10
    Toast.Visible = true
    Toast.TextTransparency = 1

    local UIStroke = Toast:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = 1
    end

    Toast.Position = self.ToastHome + UDim2.fromScale(0, 0.012)
    fadeText(Toast, 0, 0.15)
    TweenService:Create(Toast, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = self.ToastHome
    }):Play()
    task.delay(p70 or 1.6, function() -- line: 710
        -- upvalues: self (copy), ToastToken (copy), Toast (copy), fadeText (copy)
        if ToastToken == self.ToastToken then
            fadeText(Toast, 1, 0.3)
            task.delay(0.3, function() -- line: 715
                -- upvalues: self (copy), ToastToken (copy), Toast (copy)
                if ToastToken == self.ToastToken then
                    Toast.Visible = false
                end
            end)
        end
    end)
end

function t1:Banner(p72, p73) -- line: 723
    -- upvalues: TweenService (copy), v10 (copy), fadeText (copy)
    self.BannerToken += 1

    local BannerToken = self.BannerToken
    local Banner = self.Root.Banner
    local t9 = {
        Banner.Tag,
        Banner.Title,
        Banner.Sub
    }

    Banner.Tag.Text = p73.Tag or ""
    Banner.Title.Text = p72
    Banner.Title.TextColor3 = p73.Color or v10
    Banner.Sub.Text = p73.Sub or ""
    Banner.Sub.TextColor3 = p73.SubColor or v10

    for _, v65 in ipairs(t9) do
        v65.TextTransparency = 0

        local UIStroke = v65:FindFirstChildOfClass("UIStroke")

        if UIStroke then
            UIStroke.Transparency = 0
        end
    end

    Banner.Visible = true
    Banner.UIScale.Scale = 0.55 * (p73.Scale or 1)
    TweenService:Create(Banner.UIScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = p73.Scale or 1
    }):Play()
    task.delay(p73.Hold or 1.1, function() -- line: 739
        -- upvalues: self (copy), BannerToken (copy), Banner (copy), t9 (copy), fadeText (copy)
        if BannerToken ~= self.BannerToken then
            return
        end

        for _, v66 in ipairs(t9) do
            fadeText(v66, 1, 0.28)
        end

        task.delay(0.28, function() -- line: 746
            -- upvalues: self (copy), BannerToken (copy), Banner (copy)
            if BannerToken == self.BannerToken then
                Banner.Visible = false
            end
        end)
    end)
end

function t1:RenderStage(p75, p76, p77) -- line: 754
    -- upvalues: IceFishingConfig (copy)
    local Stages = self.Root.Stages

    Stages.Card.Title.Text = string.format("%s  <font color=\"#5CFFF1\">%d/%d</font>", p75.Title, p76, IceFishingConfig.ReleasedStages)

    local v67 = IceFishingConfig.NextStage(p76)

    Stages.Prev.Visible = p76 > 1
    Stages.Next.Visible = v67 ~= nil

    local v68 = v67 ~= nil and not p77[v67.Key]

    Stages.Next.Label.Visible = not v68
    Stages.Next.Lock.Visible = v68
end

function t1:FillView(p79, p80, p81) -- line: 765
    -- upvalues: Scene (copy)
    p79:ClearAllChildren()

    local function v69() -- line: 767
        -- upvalues: self (copy), p80 (copy), p81 (copy)
        return self.Fish:GetInstance({
            Name = p80,
            Data = {
                Mutation = p81 or nil
            }
        })
    end

    local ok, result = pcall(v69)

    if ok and result then
        local Camera = Instance.new("Camera")

        Camera.Parent = p79
        p79.CurrentCamera = Camera
        result.Parent = p79
        Scene.Frame(Camera, result)
    end
end

function t1:BuildSlots(p83) -- line: 780
    if self.BuiltStage == p83.Key then
        return
    end

    self.BuiltStage = p83.Key
    self.BuildToken += 1

    local BuildToken = self.BuildToken

    for v70, v71 in ipairs(p83.Fish) do
        self.SlotColors[v70] = self.RarityColor(v71)
    end

    task.spawn(function() -- line: 790
        -- upvalues: self (copy), p83 (copy), BuildToken (copy)
        for v72, v73 in ipairs(p83.Fish) do
            if BuildToken ~= self.BuildToken then
                return
            end

            self:FillView(self.Slots[v72].View, v73)
            task.wait()
        end
    end)
end

function t1:PaintSlot(p85, p86) -- line: 801
    -- upvalues: v10 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy)
    local v74 = self.Slots[p85]
    local Shadow = v74.Shadow
    local v75 = self.SlotColors[p85] or v13

    if p86 == "Run" then
        v74.View.ImageColor3 = v10
        v74.View.ImageTransparency = 0
        Shadow.BackgroundColor3 = v75
        Shadow.BackgroundTransparency = 0.3
        Shadow.UIStroke.Color = v75
        Shadow.UIStroke.Transparency = 0
        v74.Number.TextColor3 = v10
    elseif p86 == "Reached" then
        v74.View.ImageColor3 = v12
        v74.View.ImageTransparency = 0.1
        Shadow.BackgroundColor3 = v75
        Shadow.BackgroundTransparency = 0.65
        Shadow.UIStroke.Color = v75
        Shadow.UIStroke.Transparency = 0.45
        v74.Number.TextColor3 = v10
    else
        v74.View.ImageColor3 = v11
        v74.View.ImageTransparency = 0.25
        Shadow.BackgroundColor3 = v13
        Shadow.BackgroundTransparency = 0.5
        Shadow.UIStroke.Color = v13
        Shadow.UIStroke.Transparency = 0.3
        v74.Number.TextColor3 = v14
    end
end

function t1:SetRing(p88) -- line: 832
    -- upvalues: TweenService (copy)
    if self.RingLevel == p88 then
        return
    end

    self.RingLevel = p88
    self.RingToken += 1

    local RingToken = self.RingToken
    local UIStroke = self.Ring.UIStroke

    if self.Pulse then
        self.Pulse:Cancel()
        self.Pulse = nil
    end

    local v76 = TweenInfo.new(0.25, Enum.EasingStyle.Sine)

    if not p88 then
        TweenService:Create(UIStroke, v76, {
            Transparency = 1
        }):Play()

        return
    end

    self.Ring.Parent = self.Slots[p88]
    UIStroke.Thickness = 0.07
    UIStroke.Transparency = 1

    local tween = TweenService:Create(UIStroke, v76, {
        Transparency = 0
    })

    tween.Completed:Connect(function(p89) -- line: 853
        -- upvalues: self (copy), RingToken (copy), UIStroke (copy), TweenService (copy)
        if RingToken == self.RingToken and p89 == Enum.PlaybackState.Completed then
            self.Pulse = TweenService:Create(UIStroke, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                Transparency = 0.4,
                Thickness = 0.1
            })
            self.Pulse:Play()
        end
    end)
    tween:Play()
end

function t1:RenderProgress(p91, p92, p93, p94) -- line: 863
    -- upvalues: TweenService (copy), IceFishingConfig (copy)
    self.DrainToken += 1
    self.BestShown = p92
    self:SetRing(p93)

    local v77 = os.clock() >= self.IntroUntil

    for v78, v79 in ipairs(self.Slots) do
        self:PaintSlot(v78, if p93 and v78 <= p93 then "Run" elseif v78 <= p92 then "Reached" else "Locked")

        local Best = v79.Best

        if v78 == p92 then
            Best.Visible = p92 ~= p93
        else
            Best.Visible = false
        end

        if v77 then
            local v80 = v78 == p93 and 1.08 or 1

            TweenService:Create(v79.UIScale, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Scale = v80
            }):Play()
        end
    end

    local Best = self.Root.Stages.Card.Best

    if p92 > 0 then
        Best.Text = string.format("Best: Level %d", p92)
    else
        Best.Text = "Catch your first fish"
    end

    local NextStage = self.Slots[IceFishingConfig.UnlockLevel].NextStage
    local v81 = IceFishingConfig.NextStage(p91)

    NextStage.Visible = v81 ~= nil

    if not v81 then
        return
    end

    local Label = NextStage.Label

    if p94[v81.Key] then
        Label.Text = string.format("%s open", v81.Title)
    else
        Label.Text = string.format("Unlocks %s", v81.Title)
    end
end

function t1.FlashSlot(_, p96, p97) -- line: 891
    -- upvalues: TweenService (copy)
    p96.Flash.BackgroundColor3 = p97
    p96.Flash.BackgroundTransparency = 0
    TweenService:Create(p96.Flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play()
end

function t1:SlotPop(p99, p100) -- line: 897
    -- upvalues: TweenService (copy), v10 (copy)
    local v82 = self.Slots[p99]
    local v83 = self.SlotColors[p99] or v10

    self:FlashSlot(v82, v10)
    v82.UIScale.Scale = 1.4
    TweenService:Create(v82.UIScale, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1.08
    }):Play()

    local Fx = self.Gui.Fx

    self:Shards(v82.AbsolutePosition + v82.AbsoluteSize / 2 - Fx.AbsolutePosition, p100, v83)
end

function t1:Shards(p102, p103, p104) -- line: 907
    -- upvalues: RunService (copy), v18 (copy), v19 (copy)
    local Fx = self.Gui.Fx
    local Y = Fx.AbsoluteSize.Y
    local FxToken = self.FxToken
    local t10 = {}

    for _ = 1, p103 do
        local Frame = Instance.new("Frame")

        Frame.Name = "Shard"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BorderSizePixel = 0

        if v19:NextNumber() < 0.4 then
            Frame.BackgroundColor3 = p104
        else
            Frame.BackgroundColor3 = v18
        end

        Frame.Size = UDim2.fromOffset(v19:NextNumber(0.005, 0.017) * Y, v19:NextNumber(0.005, 0.017) * Y)
        Frame.Rotation = v19:NextNumber(0, 360)
        Frame.Position = UDim2.fromOffset(p102.X, p102.Y)
        Frame.Parent = Fx

        local v84 = v19:NextNumber(0, 6.283185307179586)
        local v85 = v19:NextNumber(0.2, 0.6) * Y

        table.insert(t10, {
            Frame = Frame,
            X = p102.X,
            Y = p102.Y,
            VX = math.cos(v84) * v85,
            VY = math.sin(v84) * v85 - 0.28 * Y,
            Spin = v19:NextNumber(-520, 520),
            Life = 0.75 * v19:NextNumber(0.7, 1.2)
        })
    end

    local elapsed = os.clock()
    local connection

    connection = RunService.Heartbeat:Connect(function(p105) -- line: 936
        -- upvalues: self (copy), Y (copy), FxToken (copy), t10 (copy), elapsed (copy), connection (ref)
        if FxToken ~= self.FxToken then
            connection:Disconnect()

            return
        end

        local v86 = os.clock() - elapsed
        local v87 = false

        for _, v88 in ipairs(t10) do
            if v88.Frame.Parent then
                if v88.Life <= v86 then
                    v88.Frame:Destroy()
                else
                    v88.VY += 1.5 * Y * p105
                    v88.X += v88.VX * p105
                    v88.Y += v88.VY * p105
                    v88.Frame.Position = UDim2.fromOffset(v88.X, v88.Y)
                    v88.Frame.Rotation += v88.Spin * p105
                    v87 = true
                    v88.Frame.BackgroundTransparency = (v86 / v88.Life) ^ 3
                end
            end
        end

        if not v87 then
            connection:Disconnect()
        end
    end)
end

function t1:Drain(p107) -- line: 964
    -- upvalues: TweenService (copy), v17 (copy)
    self.DrainToken += 1

    local DrainToken = self.DrainToken

    self:SetRing(nil)

    for i = p107, 1, -1 do
        local v89 = p107 - i

        task.delay(v89 * 0.07, function() -- line: 970
            -- upvalues: self (copy), DrainToken (copy), i (copy), v89 (copy), TweenService (copy), v17 (copy)
            if DrainToken ~= self.DrainToken then
                return
            end

            local v90 = self.Slots[i]

            self:PaintSlot(i, i <= self.BestShown and "Reached" or "Locked")
            self:FlashSlot(v90, v17)
            TweenService:Create(v90.UIScale, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
            self.Play({
                Name = "Tick",
                VolumeScale = 0.7,
                PlaybackSpeed = 1.25 * 2 ^ (-v89 * 2 / 12)
            })
        end)
    end
end

function t1:CountUp(p109, p110, p111, p112, p113) -- line: 983
    -- upvalues: RunService (copy), TweenService (copy)
    local v91 = (self.Counts[p109] or 0) + 1

    self.Counts[p109] = v91
    task.spawn(function() -- line: 986
        -- upvalues: self (copy), p109 (copy), p110 (copy), p111 (copy), p112 (copy), p113 (copy), v91 (copy), RunService (copy), TweenService (copy)
        local elapsed = os.clock()

        while true do
            if v91 == self.Counts[p109] then
                local v93 = math.clamp((os.clock() - elapsed) / p112, 0, 1)

                p109.Text = p113((math.floor(p110 + (p111 - p110) * TweenService:GetValue(v93, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 0.5)))

                if v93 >= 1 then
                    break
                end

                RunService.Heartbeat:Wait()
                continue
            end

            return
        end
    end)
end

function t1:ShardText(p115) -- line: 999
    return self.Money(p115 or 0)
end

function t1:SetRun(p117, p118, p119, p120) -- line: 1003
    -- upvalues: IceFishingConfig (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy)
    local Run = self.Root.Run

    Run.FishName.Text = p117.Name
    Run.FishName.TextColor3 = p118:Lerp(v10, 0.2)
    Run.Level.Label.Text = string.format("Lv %d", p117.Level)
    Run.Level.BackgroundColor3 = p118
    Run.Shadow.BackgroundColor3 = p118
    Run.Shadow.UIStroke.Color = p118

    local t12 = {}

    if p117.Mutation then
        table.insert(t12, (tostring(p117.Mutation)))
    end

    table.insert(t12, self.Fish:FormatWeight(p117.Kg))
    Run.Info.Text = table.concat(t12, "  ")
    self:CountUp(Run.Claim.Value.Amount, p120 or p117.Shards, p117.Shards, 0.55, function(p121) -- line: 1017
        -- upvalues: self (copy)
        return self:ShardText(p121)
    end)

    local v98 = p117.Level >= IceFishingConfig.MaxLevel

    Run.Bait.Visible = not v98

    local Claim = Run.Claim

    if v98 then
        Claim.Position = v6
    else
        Claim.Position = v7
    end

    local Claim2 = Run.Claim

    if v98 then
        Claim2.Size = v8
    else
        Claim2.Size = v9
        Run.Bait.Value.Amount.Text = self:ShardText(p117.NextShards or p117.Shards)
        self:FillView(Run.Bait.Next, p119)
        Run.Bait.Next.ImageColor3 = v11
    end
end

local function bonusText(p122, p123) -- line: 1032
    local t13 = {}

    if (p122 or 0) > 0 then
        table.insert(t13, string.format("Ice Luck +%d%%", p122))
    end

    if (p123 or 0) > 0 then
        table.insert(t13, string.format("bad luck bonus +%d%%", p123))
    end

    if #t13 > 0 then
        return (string.format(" <font color=\"#AAB4BA\">(%s)</font>", table.concat(t13, ", ")))
    end

    return ""
end

function t1:SetSwing(p125, p126, p127, p128, p129) -- line: 1043
    -- upvalues: UserInputService (copy), bonusText (copy)
    local Swing = self.Root.Swing

    self:SetCall(false)

    local Odds = Swing:FindFirstChild("Odds")

    if Odds then
        if p126 ~= nil then
            Odds.Visible = p127 ~= nil
        else
            Odds.Visible = false
        end

        if Odds.Visible then
            local v99 = (self.AimShare or 0) > 0

            Odds.Text = (if self.SwingAuto and v99 then string.format("Catch chance: %d%% (Auto Aim: %d%% of drops hit the ring)", p126, self.AimShare) elseif self.SwingAuto then string.format("Catch chance: %d%% (Auto drops outside the ring)", p126) else string.format("Catch chance: <font color=\"#6EFF82\">%d%% in the ring</font>, %d%% outside", p127, p126)) .. bonusText(p128, p129)
        end
    end

    Swing.Call.Text = self.SwingAuto and "Auto is fishing" or "Drop it in the ring!"
    Swing.Hint.Visible = not self.SwingAuto

    if not UserInputService.TouchEnabled or UserInputService.KeyboardEnabled then
        if not UserInputService.GamepadEnabled or UserInputService.KeyboardEnabled then
            Swing.Hint.Text = "Click or press Space"
        else
            Swing.Hint.Text = "Press A"
        end
    else
        Swing.Hint.Text = "Tap anywhere"
    end

    local Row = Swing.Stake.Row

    Row.Visible = p125 ~= nil

    if p125 then
        Row.RiskAmount.Text = self:ShardText(p125.Shards)
        Row.NextAmount.Text = self:ShardText(p125.NextShards or p125.Shards)
    end
end

function t1:SetCall(p131) -- line: 1075
    -- upvalues: TweenService (copy), v10 (copy), v15 (copy)
    local v100 = p131 and not self.SwingAuto
    local Call = self.Root.Swing.Call

    if v100 then
        Call.TextColor3 = v15
    else
        Call.TextColor3 = v10
    end

    TweenService:Create(Call.UIScale, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = v100 and 1.12 or 1
    }):Play()
end

function t1:SetFishLabel(p133) -- line: 1082
    self.Root.Idle.Fish.Label.Text = p133
end

function t1:SetOffer(p135, p136, p137) -- line: 1086
    -- upvalues: v10 (copy)
    local Offer = self.Root.Offer

    Offer.FishName.Text = string.format("%s  Lv %d", p135.Name, p135.Level)
    Offer.FishName.TextColor3 = p137:Lerp(v10, 0.2)
    self:FillView(Offer.View, p135.Name, p135.Mutation)
    self:SetOfferPrice(p136)
end

function t1:SetOfferPrice(p139) -- line: 1094
    self.Root.Offer.Buy.Label.Text = string.format("Get it back: %s%d", "", p139)
end

function t1:RunOfferTimer(p141) -- line: 1098
    -- upvalues: TweenService (copy), v4 (copy), v5 (copy)
    local Fill = self.Root.Offer.Timer.Fill

    if self.OfferTween then
        self.OfferTween:Cancel()
    end

    Fill.Size = v4
    self.OfferTween = TweenService:Create(Fill, TweenInfo.new(p141, Enum.EasingStyle.Linear), {
        Size = v5
    })
    self.OfferTween:Play()
end

function t1:SetWallet(p143) -- line: 1108
    -- upvalues: IceFishingConfig (copy)
    self.RealCash = p143
    self:RenderAfford()

    if self.WalletHold then
        return
    end

    self.WalletValue = p143
    self.Root.Wallet.Amount.Text = self:ShardText(p143)

    local Icon = self.Root.Wallet.Icon

    Icon.Visible = IceFishingConfig.Icon ~= ""

    if Icon.Visible then
        Icon.Image = IceFishingConfig.Icon
    end
end

function t1:HoldWallet(p145) -- line: 1123
    if p145 or not self.CoinsFlying then
        self.WalletHold = p145

        if not p145 and self.RealCash then
            self:SetWallet(self.RealCash)
        end
    end
end

function t1:CoinArrived(p147, p148, p149, p150) -- line: 1133
    -- upvalues: TweenService (copy)
    self.Play({
        Name = "BrightPop",
        VolumeScale = 0.35,
        PlaybackSpeed = 2 ^ (p147 / p148 * 1.25)
    })

    local Wallet = self.Root.Wallet

    Wallet.UIScale.Scale = 1.16
    TweenService:Create(Wallet.UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()
    self.WalletValue = p149 + (p150 - p149) * p147 / p148
    Wallet.Amount.Text = self.Money((math.floor(self.WalletValue + 0.5)))

    if p148 <= p147 then
        self.CoinsFlying = false
        self:HoldWallet(false)
    end
end

function t1:CoinBurst(p152, p153, p154) -- line: 1146
    -- upvalues: RunService (copy), TweenService (copy), v19 (copy)
    local Fx = self.Gui.Fx
    local Icon = self.Root.Wallet.Icon
    local AbsolutePosition = Fx.AbsolutePosition
    local Y = Fx.AbsoluteSize.Y
    local v103 = p152 - AbsolutePosition
    local v104 = Icon.AbsolutePosition + Icon.AbsoluteSize / 2 - AbsolutePosition
    local v105 = 0.05 * Y
    local WalletValue = self.WalletValue
    local v106 = WalletValue + p154
    local FxToken = self.FxToken
    local elapsed = os.clock()
    local t15 = {}

    self.CoinsFlying = true

    for i = 1, p153 do
        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.Name = "Coin"
        ImageLabel.Image = "rbxassetid://138186839732653"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.Visible = false
        ImageLabel.ZIndex = 2
        ImageLabel.Parent = Fx
        table.insert(t15, {
            Image = ImageLabel,
            Start = elapsed + (i - 1) * 0.032 * v19:NextNumber(0.7, 1.3),
            Time = v19:NextNumber(0.5, 0.8),
            Control = v103 + Vector2.new(v19:NextNumber(-0.3, 0.3), -v19:NextNumber(0.08, 0.34)) * Y,
            Spin = v19:NextNumber(-540, 540),
            Size = v105 * v19:NextNumber(0.8, 1.15)
        })
    end

    local n5 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 1181
        -- upvalues: self (copy), p153 (copy), v103 (copy), v104 (copy), WalletValue (copy), v106 (copy), FxToken (copy), t15 (copy), n5 (ref), connection (ref), TweenService (copy)
        if FxToken ~= self.FxToken then
            connection:Disconnect()

            return
        end

        local elapsed = os.clock()
        local v107 = false

        for _, v108 in ipairs(t15) do
            if not v108.Done then
                local v109 = (elapsed - v108.Start) / v108.Time

                if v109 >= 1 then
                    v108.Done = true
                    v108.Image:Destroy()
                    n5 += 1
                    self:CoinArrived(n5, p153, WalletValue, v106)
                else
                    if v109 >= 0 then
                        local Value = TweenService:GetValue(v109, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        local v111 = v103:Lerp(v108.Control, Value):Lerp(v108.Control:Lerp(v104, Value), Value)
                        local v113 = math.min(v109 / 0.14, 1) * (1 - Value * 0.55)

                        v108.Image.Position = UDim2.fromOffset(v111.X, v111.Y)
                        v108.Image.Size = UDim2.fromOffset(v108.Size * v113, v108.Size * v113)
                        v108.Image.Rotation = v108.Spin * v109
                        v108.Image.Visible = true
                    end

                    v107 = true
                end
            end
        end

        if not v107 then
            connection:Disconnect()
        end
    end)
end

return t1
