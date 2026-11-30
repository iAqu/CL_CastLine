-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local MoneyLib = require(ReplicatedStorage.Shared.Vendors.MoneyLib)
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)
local t1 = {
    Active = false,
    Watching = false,
    Label = false,
    Prompt = false,
    Filter = false,
    FilterData = false,
    PendingOwner = false,
    PendingUntil = 0,
    Anchor = false,
    Seen = false,
    Liked = function(p1, p2) -- Liked | line: 30
        local v1 = p1.PlayerData:Get()
        local v2 = v1 and v1.PondLikesGiven

        if type(v2) == "table" and type(v2.data) == "string" then
            if p1.FilterData ~= v2.data then
                p1.Filter = p1.Modules.BloomFilter.Deserialize(v2)
                p1.FilterData = v2.data
            end

            return p1.Filter:Test(p2)
        end

        return false
    end,
    Count = function(p3, p4) -- Count | line: 43
        -- upvalues: Players (copy)
        if not p4 then
            return 0
        end

        if p4 == Players.LocalPlayer.UserId then
            local v3 = p3.PlayerData:Get()

            return tonumber(v3 and v3.PondLikes) or 0
        end

        local v5 = p3:PondData(p4)

        v5 = v5 and v5.Data and v5.Data.Likes

        return tonumber(v5) or 0
    end,
    Refresh = function(p5) -- Refresh | line: 55
        -- upvalues: Players (copy), MoneyLib (copy)
        if p5.Active then
            local v6 = p5:CurrentPond()
            local v7 = p5:Count(v6)

            if p5.Label then
                p5.Label.Text = string.format("👍 Likes: %s", MoneyLib.DealWithPoints(v7))
            end

            p5:Cheer(v6, v7)

            if not p5.Prompt then
                return
            end

            local v8 = v6 ~= nil and v6 ~= Players.LocalPlayer.UserId
            local v9 = p5.PendingOwner == v6 and os.clock() < p5.PendingUntil

            p5.Modules.Interaction.Proximity.SetEnabled(p5.Prompt.Instance, v8 and not v9 and not p5:Liked(v6))
        end
    end,
    Cheer = function(p6, p7, p8) -- Cheer | line: 74
        -- upvalues: TweenService (copy), Debris (copy), Splash (copy)
        local Seen = p6.Seen

        p6.Seen = {
            Owner = p7,
            Count = p8
        }

        local PE09 = p6.Config.PolishConfig.PE09

        if not PE09.Enabled or not Seen or not p7 or Seen.Owner ~= p7 or not (Seen.Count < p8) then
            return
        end

        local Label = p6.Label

        if Label and Label.Parent then
            local LikePop = Label:FindFirstChild("LikePop")

            if not LikePop or not LikePop:IsA("UIScale") then
                LikePop = Instance.new("UIScale")
                LikePop.Name = "LikePop"
                LikePop.Parent = Label
            end

            LikePop.Scale = PE09.PopFrom
            TweenService:Create(LikePop, TweenInfo.new(PE09.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        end

        local Anchor = p6.Anchor

        if not (Anchor and Anchor.Parent) then
            return
        end

        if Splash.Folder then
            Splash.Sparkles(Anchor.Position, PE09.HeartColor, PE09.BurstSize, PE09.HeartBurst)
        end

        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "LikeHeart"
        BillboardGui.Size = UDim2.fromScale(PE09.HeartWidth, PE09.HeartHeight)
        BillboardGui.StudsOffset = Vector3.new(0, PE09.HeartAbove, 0)
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = PE09.HeartRange
        BillboardGui.Adornee = Anchor

        local TextLabel = Instance.new("TextLabel")

        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(0.5, 0.5)
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Text = PE09.HeartText
        TextLabel.TextScaled = true
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
        TextLabel.TextColor3 = PE09.HeartColor

        local UIStroke = Instance.new("UIStroke")

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Thickness = PE09.HeartStroke
        UIStroke.Color = PE09.HeartStrokeColor
        UIStroke.Parent = TextLabel
        TextLabel.Parent = BillboardGui
        BillboardGui.Parent = Anchor

        local v10 = TweenInfo.new(PE09.HeartTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(BillboardGui, v10, {
            StudsOffset = Vector3.new(0, PE09.HeartAbove + PE09.HeartRise, 0)
        }):Play()
        TweenService:Create(TextLabel, v10, {
            TextTransparency = 1
        }):Play()
        TweenService:Create(UIStroke, v10, {
            Transparency = 1
        }):Play()
        Debris:AddItem(BillboardGui, PE09.HeartTime + 0.1)
    end,
    Like = function(p9) -- Like | line: 130
        -- upvalues: Players (copy)
        local v12 = p9:CurrentPond()

        if not v12 or v12 == Players.LocalPlayer.UserId or p9:Liked(v12) or p9.PendingOwner == v12 and os.clock() < p9.PendingUntil then
            return
        end

        local v13 = os.clock() + 2

        p9.PendingOwner = v12
        p9.PendingUntil = v13
        p9.Events.Client("PondLike"):Fire(true, v12)
        p9:Refresh()
        task.delay(2, function() -- line: 141
            -- upvalues: p9 (copy)
            p9:Refresh()
        end)
    end,
    EnsureWatch = function(p10) -- EnsureWatch | line: 146
        if p10.Watching then
            return
        end

        p10.Watching = true

        local function refresh() -- line: 151
            -- upvalues: p10 (copy)
            p10:Refresh()
        end

        p10.PlayerData:OnUpdate("PondLikes", refresh)
        p10.PlayerData:OnUpdate("PondLikesGiven", refresh)
        p10:OnPondsChanged(refresh)
    end
}

function t1.Start(p11, p12) -- line: 159
    p11:Stop()

    local Interactable = p12:FindFirstChild("Interactable")
    local Sign = Interactable and Interactable:FindFirstChild("Sign")

    if not Sign then
        return
    end

    local SignText = Sign:FindFirstChild("SignText")
    local SurfaceGui = SignText and SignText:FindFirstChildOfClass("SurfaceGui")
    local v14 = SurfaceGui and SurfaceGui:FindFirstChild("Likes")

    p11.Label = not not (v14 and v14:IsA("TextLabel")) and v14
    p11.Anchor = not not (SignText and SignText:IsA("BasePart")) and SignText
    p11.Active = true

    local Hitbox = Sign:FindFirstChild("Hitbox")

    if Hitbox then
        p11.Prompt = p11.Modules.Interaction.Proximity.Create(function() -- line: 174
            -- upvalues: p11 (copy)
            p11:Like()
        end, {
            ActionText = "Like",
            ObjectText = "",
            MaxActivationDistance = 12,
            Parent = Hitbox,
            HighlightParent = Sign
        }) or false
    end

    p11:EnsureWatch()
    p11:Refresh()
end

function t1.Stop(p13) -- line: 188
    p13.Active = false

    if p13.Prompt then
        p13.Prompt.Clear()
        p13.Prompt = false
    end

    p13.Label = false
    p13.Anchor = false
    p13.Seen = false
end

return t1
