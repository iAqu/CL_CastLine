-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local RarityBoostConfig = require(ReplicatedStorage.Shared.Config.RarityBoostConfig)
local MutationBoostConfig = require(ReplicatedStorage.Shared.Config.MutationBoostConfig)
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local Mutation = ReplicatedStorage.Shared.Modules.Items.Mutation
local v1 = Vector2.new(18, -12)
local v2 = Vector2.new(47, 50)
local t1 = {
    Signs = {},
    Tip = nil,
    Runs = {},
    Seen = {}
}

local function clock(p1) -- line: 55
    local v5 = math.max(math.floor(p1 + 0.5), 0)

    if v5 >= 3600 then
        return string.format("%d:%02d:%02d", v5 // 3600, v5 // 60 % 60, v5 % 60)
    end

    return string.format("%d:%02d", v5 // 60, v5 % 60)
end

local function length(p2) -- line: 63
    -- upvalues: clock (copy)
    local v7 = math.floor(p2 + 0.5)
    local v9 = math.floor(v7 / 60 + 0.5)

    if not (v9 >= 1 and math.abs(v7 - v9 * 60) <= 3) then
        return clock(v7)
    end

    return string.format("%d min", v9)
end

local function stayEventOf(p3) -- line: 74
    -- upvalues: BossEventConfig (copy)
    for v13, v14 in pairs(BossEventConfig.Events) do
        if v14.Stay and v14.Stay.Button == p3 then
            return v13
        end
    end

    return nil
end

function t1.Status(_, p5) -- line: 86
    -- upvalues: Time (copy), MutationConfig (copy), RarityBoostConfig (copy), MutationBoostConfig (copy), BossEventConfig (copy), Mutation (copy)
    local v15 = RarityBoostConfig.Scheduled[p5]

    if v15 then
        local v16 = RarityBoostConfig.MultiplierFor(p5)
        local v17 = RarityBoostConfig.Remaining(p5)

        return if not (v16 <= 1) and not (v17 <= 0) then {
            Name = v15.DisplayName,
            Info = string.format("%gx chance for <font color=\"%s\">%s</font> Fish", v16, v15.Color, p5),
            Remaining = v17
        } else nil
    end

    local v18 = MutationBoostConfig.Boostable[p5]

    if v18 then
        local v19 = MutationBoostConfig.MultiplierFor(p5)
        local v20 = MutationBoostConfig.Remaining(p5)

        return if not (v19 <= 1) and not (v20 <= 0) then {
            Name = v18.DisplayName,
            Info = string.format("%gx chance for <font color=\"%s\">%s</font> Fish", v19, v18.Color, p5),
            Remaining = v20
        } else nil
    end

    local v21 = BossEventConfig.Events[p5]

    if v21 then
        local v22 = BossEventConfig.Remaining(p5)

        return if not (v22 <= 0) and BossEventConfig.ShownHere(p5) ~= false then {
            Name = BossEventConfig.HudNameOf(v21),
            Info = BossEventConfig.TooltipOf(v21),
            Remaining = v22
        } else nil
    end

    local v23 = false
    local v24

    for v25, v26 in pairs(BossEventConfig.Events) do
        if v26.Stay and v26.Stay.Button == p5 then
            v24 = v25
            v23 = true
            break
        end
    end

    if not v23 then
        v24 = nil
    end

    if v24 then
        local v27 = Time.Now()
        local Stay = BossEventConfig.Events[v24].Stay
        local v28 = BossEventConfig.RunEndsAt(v24, v27)

        return if v28 and BossEventConfig.Staying(v24, v27) and BossEventConfig.StayCaught[v24] ~= v28 and BossEventConfig.ShownHere(v24) ~= false then {
            Name = Stay.DisplayName,
            Info = BossEventConfig.TooltipOf(Stay),
            Remaining = v28 - Stay.Leave - v27
        } else nil
    end

    for v29, v30 in pairs(MutationConfig.Mutations) do
        if (v30.Event or v29) == p5 and not v30.FollowsEvent then
            local Attribute = Mutation:GetAttribute(v29)

            if type(Attribute) ~= "number" or Attribute <= 0 then
                return nil
            end

            local v31 = string.format("Chance for <font color=\"#%s\">%s</font> Mutation (x%g Value)", v30.SurfaceColor:ToHex(), v29, v30.SellMultiplier)

            for v32, v33 in pairs(MutationConfig.Mutations) do
                if v33.FollowsEvent == v29 then
                    v31 ..= string.format(" or <font color=\"#%s\">%s</font> (x%g)", v33.SurfaceColor:ToHex(), v32, v33.SellMultiplier)
                end
            end

            return {
                Name = v30.EventName or p5,
                Info = v31,
                Remaining = Attribute
            }
        end
    end

    return nil
end

function t1.Track(p6, p7, p8, p9) -- line: 176
    local v34 = p6.Seen[p7]

    p6.Seen[p7] = true

    if not p8 then
        p6.Runs[p7] = nil

        return
    end

    local v35 = p9 + p8.Remaining
    local v36 = p6.Runs[p7]

    if v36 then
        if math.abs(v35 - v36.EndsAt) > 2 then
            if v36.Length then
                v36.Length += v35 - v36.EndsAt
            end

            v36.EndsAt = v35
        end
    else
        p6.Runs[p7] = {
            EndsAt = v35,
            Length = if v34 then p8.Remaining else nil
        }
    end
end

function t1.NextBossIn(_, p11) -- line: 199
    -- upvalues: BossEventConfig (copy)
    local v38

    for v39, v40 in pairs(BossEventConfig.Events) do
        if not v40.NotBoss and BossEventConfig.ShownHere(v39) ~= false then
            local v41 = BossEventConfig.NextScheduledStart(v39, p11)

            if v41 and (not v38 or v41 < v38) then
                v38 = v41
            end
        end
    end

    return if v38 then v38 - p11 else nil
end

function t1.AnyBossActive(p12) -- line: 216
    -- upvalues: BossEventConfig (copy)
    for v42, v43 in pairs(BossEventConfig.Events) do
        if not v43.NotBoss and p12:Status(v42) or v43.Stay and p12:Status(v43.Stay.Button) then
            return true
        end
    end

    return false
end

function t1.BuildTip(p13) -- line: 230
    -- upvalues: Players (copy)
    if p13.Tip then
        return p13.Tip
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local HUD = PlayerGui:FindFirstChild("HUD")
    local v44 = HUD and HUD:FindFirstChild("ActiveEvents", true)
    local _ipairs = ipairs
    local v45 = if v44 then v44:GetChildren() else {}
    local v46, v47

    for _, v48 in _ipairs(v45) do
        v47 = v48:IsA("GuiButton") and v48:FindFirstChild("Hover")

        if v47 and v47:FindFirstChild("EventName") and v47:FindFirstChild("Info") then
            v46 = v48
            break
        end

        v46 = nil
        v47 = nil
    end

    if v47 then
        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Name = "EventSignTooltip"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.DisplayOrder = 20
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local clone = v47:Clone()

        clone.Name = "Tooltip"
        clone.AnchorPoint = Vector2.new(0, 1)
        clone.Visible = false
        clone.Parent = ScreenGui

        local Info = clone.Info
        local clone2 = Info:Clone()

        clone2.Name = "Duration"
        clone2.Size = UDim2.new(Info.Size.X, UDim.new(Info.Size.Y.Scale / 2, 0))

        local v49 = Info.Position.Y.Scale - Info.AnchorPoint.Y * Info.Size.Y.Scale

        clone2.Position = UDim2.new(Info.Position.X, UDim.new(v49 - (1 - clone2.AnchorPoint.Y) * clone2.Size.Y.Scale, 0))
        clone2.Parent = clone
        ScreenGui.Parent = PlayerGui
        p13.Tip = {
            Button = nil,
            Anchor = nil,
            Token = 0,
            Gui = ScreenGui,
            Frame = clone,
            Name = clone.EventName,
            Info = Info,
            Duration = clone2,
            InfoLimit = Info:FindFirstChildOfClass("UITextSizeConstraint"),
            DurationLimit = clone2:FindFirstChildOfClass("UITextSizeConstraint"),
            Source = v46,
            TemplateScale = Vector2.new(v47.Size.X.Scale, v47.Size.Y.Scale)
        }

        return p13.Tip
    end

    warn(string.format("event_sign_no_tooltip_template: no HUD ActiveEvents button with a Hover under %s", PlayerGui:GetFullName()))

    return nil
end

function t1.TipSize(_, p15) -- line: 293
    -- upvalues: v2 (copy)
    local AbsoluteSize = p15.Source.AbsoluteSize

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        AbsoluteSize = v2
    end

    return AbsoluteSize * p15.TemplateScale
end

function t1.PlaceTip(p16, p17, p18) -- line: 301
    -- upvalues: v1 (copy)
    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v50 = p16:TipSize(p17)
    local Info, Duration = p17.Info, p17.Duration
    local v52 = v50.Y * math.max(-(Duration.Position.Y.Scale - Duration.AnchorPoint.Y * Duration.Size.Y.Scale), 0)
    local v54 = v50.X * math.max(Info.Position.X.Scale + (1 - Info.AnchorPoint.X) * Info.Size.X.Scale, 1)
    local v58 = math.clamp(p18.X + v1.X, 8, (math.max(ViewportSize.X - v54 - 8, 8)))
    local v64 = math.clamp(p18.Y + v1.Y, v52 + 8, (math.max(ViewportSize.Y - 8, v52 + 8)))

    p17.Frame.Size = UDim2.fromOffset(v50.X, v50.Y)
    p17.Frame.Position = UDim2.fromOffset(v58, v64)

    local v67 = math.max(math.floor(v50.Y * 0.6), 1)

    for _, v68 in ipairs({
            p17.InfoLimit,
            p17.DurationLimit
        }) do
        v68.MaxTextSize = v67
    end
end

function t1.FillTip(p19, p20) -- line: 320
    -- upvalues: clock (copy)
    local Button = p20.Button and p20.Button.Visible and p19:Status(p20.Button.Name)

    if not Button then
        return false
    end

    p20.Name.Text = string.format("%s (%s)", Button.Name, clock(Button.Remaining))
    p20.Info.Text = Button.Info

    local v69 = p19.Runs[p20.Button.Name]
    local v70 = v69 and v69.Length

    p20.Duration.Visible = v70 ~= nil

    if v70 then
        local Duration = p20.Duration
        local v72 = math.floor(v70 + 0.5)
        local v74 = math.floor(v72 / 60 + 0.5)
        local v75

        if v74 >= 1 then
            if math.abs(v72 - v74 * 60) <= 3 then
                v75 = string.format("%d min", v74)
            else
                local v79 = math.max(math.floor(v72 + 0.5), 0)

                v75 = if v79 >= 3600 then string.format("%d:%02d:%02d", v79 // 3600, v79 // 60 % 60, v79 % 60) else string.format("%d:%02d", v79 // 60, v79 % 60)
            end
        else
            local v82 = math.max(math.floor(v72 + 0.5), 0)

            v75 = if v82 >= 3600 then string.format("%d:%02d:%02d", v82 // 3600, v82 // 60 % 60, v82 % 60) else string.format("%d:%02d", v82 // 60, v82 % 60)
        end

        Duration.Text = "Lasts " .. v75
    end

    return true
end

function t1.HideTip(p21, p22) -- line: 337
    local Tip = p21.Tip

    if not Tip or p22 and Tip.Button ~= p22 then
        return
    end

    Tip.Token += 1
    Tip.Button = nil
    Tip.Anchor = nil
    Tip.Frame.Visible = false

    if p21.FollowConnection then
        p21.FollowConnection:Disconnect()
        p21.FollowConnection = nil
    end
end

function t1.ShowTip(p23, p24, p25) -- line: 354
    -- upvalues: RunService (copy), UserInputService (copy)
    local v83 = p23:BuildTip()

    if not v83 then
        return
    end

    v83.Button = p24
    v83.Anchor = p25

    if not p23:FillTip(v83) then
        p23:HideTip()

        return
    end

    p23:PlaceTip(v83, p25 or UserInputService:GetMouseLocation())
    v83.Frame.Visible = true
    v83.Token += 1

    local Token = v83.Token

    if p25 then
        task.delay(4, function() -- line: 373
            -- upvalues: p23 (copy), v83 (copy), Token (copy)
            if v83.Token == Token then
                p23:HideTip()
            end
        end)
    elseif not p23.FollowConnection then
        p23.FollowConnection = RunService.RenderStepped:Connect(function() -- line: 379
            -- upvalues: p23 (copy), v83 (copy), UserInputService (copy)
            if v83.Button and not v83.Anchor then
                p23:PlaceTip(v83, UserInputService:GetMouseLocation())
            end
        end)
    end
end

function t1.BindButton(p26, p27, p28) -- line: 387
    -- upvalues: UserInputService (copy), GuiService (copy)
    if not p28:IsA("GuiButton") then
        return
    end

    table.insert(p27.Connections, p28.MouseEnter:Connect(function() -- line: 392
        -- upvalues: p26 (copy), p28 (copy), UserInputService (copy)
        if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
            p26:ShowTip(p28, nil)
        end
    end))
    table.insert(p27.Connections, p28.MouseLeave:Connect(function() -- line: 398
        -- upvalues: p26 (copy), p28 (copy)
        if p26.Tip and not p26.Tip.Anchor then
            p26:HideTip(p28)
        end
    end))
    table.insert(p27.Connections, p28.Activated:Connect(function(p29) -- line: 405
        -- upvalues: p26 (copy), p28 (copy), GuiService (copy)
        if p29.UserInputType == Enum.UserInputType.Touch then
            if not p26.Tip or p26.Tip.Button ~= p28 then
                local GuiInset = GuiService:GetGuiInset()

                p26:ShowTip(p28, Vector2.new(p29.Position.X, p29.Position.Y) + GuiInset)
            else
                p26:HideTip()
            end
        end
    end))
end

function t1.Clear(p30) -- line: 418
    p30:HideTip()

    for _, v87 in ipairs(p30.Signs) do
        for _, v88 in ipairs(v87.Connections) do
            v88:Disconnect()
        end
    end

    p30.Signs = {}
    p30.Runs = {}
    p30.Seen = {}
end

function t1.Compose(p31, p32) -- line: 431
    local DisplayPart = p32:FindFirstChild("DisplayPart")
    local SurfaceGui = DisplayPart and DisplayPart:FindFirstChildWhichIsA("SurfaceGui")
    local v89, v90

    if SurfaceGui then
        v89 = SurfaceGui:FindFirstChild("Events")
        v90 = SurfaceGui:FindFirstChild("Bosses")
    else
        v90 = SurfaceGui
        v89 = SurfaceGui
    end

    if v89 and v90 then
        local EventTimer = SurfaceGui:FindFirstChild("EventTimer")
        local BossTimer = SurfaceGui:FindFirstChild("BossTimer")
        local t3 = {
            Part = DisplayPart,
            Surface = SurfaceGui,
            Events = v89,
            Bosses = v90
        }

        if not EventTimer or not EventTimer:IsA("TextLabel") then
            EventTimer = nil
        end

        t3.EventTimer = EventTimer
        t3.BossTimer = if not (BossTimer and BossTimer:IsA("TextLabel")) then nil else BossTimer
        t3.Connections = {}

        for _, v91 in ipairs({ v89, v90 }) do
            for _, child in ipairs(v91:GetChildren()) do
                p31:BindButton(t3, child)
            end
        end

        return t3
    end

    warn(string.format("event_sign_incomplete: %s has no DisplayPart.SurfaceGui with Events and Bosses", p32:GetFullName()))

    return nil
end

function t1.Bind(p33, p34) -- line: 463
    p33:Clear()

    local Interactable = p34:FindFirstChild("Interactable")

    if Interactable then
        for _, child in ipairs(Interactable:GetChildren()) do
            if child.Name == "MapEventSign" then
                local v92 = p33:Compose(child)

                if v92 then
                    table.insert(p33.Signs, v92)
                end
            end
        end

        p33:Render()
    end
end

function t1.RenderRow(p35, p36, p37) -- line: 487
    local v93 = false

    for _, child in ipairs(p36:GetChildren()) do
        if child:IsA("GuiButton") then
            local v94 = p35:Status(child.Name)

            p35:Track(child.Name, v94, p37)

            local v95 = v94 ~= nil

            child.Visible = v95
            v93 = v93 or v95
        end
    end

    p36.Visible = v93

    return v93
end

function t1.Render(p38) -- line: 503
    -- upvalues: Time (copy), Mutation (copy)
    local v96 = Time.Now()
    local NextRoll = Mutation:GetAttribute("NextRoll")
    local v97 = p38:NextBossIn(v96)
    local v98 = p38:AnyBossActive()
    local CurrentCamera = workspace.CurrentCamera

    for _, v99 in ipairs(p38.Signs) do
        local v100 = p38:RenderRow(v99.Events, v96)

        p38:RenderRow(v99.Bosses, v96)

        if v99.EventTimer then
            if v100 then
                v99.EventTimer.Text = "Event Active Now!"
            elseif type(NextRoll) == "number" then
                local EventTimer = v99.EventTimer
                local v103 = math.max(math.floor(NextRoll + 0.5), 0)

                EventTimer.Text = "Next Event in: " .. (if v103 >= 3600 then string.format("%d:%02d:%02d", v103 // 3600, v103 // 60 % 60, v103 % 60) else string.format("%d:%02d", v103 // 60, v103 % 60))
            end
        end

        if v99.BossTimer then
            if v98 then
                v99.BossTimer.Text = "Boss Active Now!"
            elseif v97 then
                local BossTimer = v99.BossTimer
                local v106 = math.max(math.floor(v97 + 0.5), 0)

                BossTimer.Text = "Next Boss in: " .. (if v106 >= 3600 then string.format("%d:%02d:%02d", v106 // 3600, v106 // 60 % 60, v106 % 60) else string.format("%d:%02d", v106 // 60, v106 % 60))
            else
                v99.BossTimer.Text = "No Boss Scheduled"
            end
        end

        local Tip = p38.Tip

        if Tip and Tip.Button and Tip.Button:IsDescendantOf(v99.Surface) and CurrentCamera and (CurrentCamera.CFrame.Position - v99.Part.Position).Magnitude > v99.Surface.MaxDistance and v99.Surface.MaxDistance > 0 then
            p38:HideTip()
        end
    end

    local Tip = p38.Tip

    if Tip and Tip.Button and not p38:FillTip(Tip) then
        p38:HideTip()
    end
end

function t1.Init(p39) -- line: 548
    p39.Controllers.Map:OnWorldReady(function(p40) -- line: 549
        -- upvalues: p39 (copy)
        p39:Bind(p40)
    end)
    task.spawn(function() -- line: 553
        -- upvalues: p39 (copy)
        while true do
            task.wait(1)
            p39:Render()
        end
    end)
end

return t1
