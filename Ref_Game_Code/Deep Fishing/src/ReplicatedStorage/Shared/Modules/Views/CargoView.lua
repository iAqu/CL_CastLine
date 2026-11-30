-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    "Loading",
    "Sailing",
    "Returned",
    "Done"
}
local v1 = Color3.fromRGB(20, 20, 20)
local v2 = Color3.fromRGB(20, 20, 20)
local v3 = Color3.fromRGB(20, 20, 20)
local v4 = Color3.fromRGB(20, 20, 20)
local v5 = Color3.fromRGB(255, 226, 140)
local v6 = Color3.fromRGB(227, 227, 227)

function t1.Clock(p1) -- line: 15
    local v8 = math.max(0, (math.floor(p1)))
    local v9 = v8 // 3600
    local v10 = v8 % 3600 // 60

    if v9 > 0 then
        return string.format("%dh %02dm", v9, v10)
    end

    if v10 > 0 then
        return string.format("%dm %02ds", v10, v8 % 60)
    end

    return string.format("%ds", v8)
end

function t1.ClaimClock(p2) -- line: 28
    local v12 = math.max(0, (math.floor(p2)))
    local v13 = v12 // 3600
    local v14 = v12 % 3600 // 60

    if v13 > 0 then
        return string.format("%dh %dmin", v13, v14)
    end

    if v14 > 0 then
        return string.format("%dmin %02ds", v14, v12 % 60)
    end

    return string.format("%ds", v12)
end

function t1.Duration(p3) -- line: 41
    local v16 = math.max(0, (math.floor(p3)))
    local v17 = v16 // 3600
    local v18 = v16 % 3600 // 60

    if v17 > 0 and v18 > 0 then
        return string.format("%dh %dm", v17, v18)
    end

    if v17 > 0 then
        return string.format("%dh", v17)
    end

    if v18 > 0 then
        return string.format("%dm", v18)
    end

    return string.format("%ds", v16)
end

local function itemInfo(p4, p5, p6) -- line: 57
    local v19 = rawget(p4.Content.Item, p5)
    local v20 = type(v19) == "table" and rawget(v19, "Items")

    return if type(v20) == "table" then v20[p6] else nil
end

function t1.BaseName(p7, p8) -- line: 63
    local Type, Name = p8.Type, p8.Name
    local v21 = rawget(p7.Content.Item, Type)
    local v22 = type(v21) == "table" and rawget(v21, "Items")
    local v23 = if type(v22) == "table" then v22[Name] else nil

    return v23 and v23.UIName or p8.Name
end

function t1.Tag(p9, p10) -- line: 68
    if p10.Mutation then
        local v24 = p9.Config.MutationConfig.Get(p10.Mutation)

        return "[" .. (v24 and v24.Prefix or p10.Mutation) .. "]"
    end

    return if p10.Type ~= "Fish" then "[" .. p10.Type .. "]" else nil
end

function t1.SlotName(p11, p12) -- line: 76
    -- upvalues: t1 (copy)
    local v25 = t1.BaseName(p11, p12)
    local v26 = t1.Tag(p11, p12)

    if v26 then
        return v26 .. " " .. v25
    end

    return v25
end

function t1.Rarity(p13, p14) -- line: 82
    if p14.Rarity then
        return p14.Rarity
    end

    local Type, Name = p14.Type, p14.Name
    local v27 = rawget(p13.Content.Item, Type)
    local v28 = type(v27) == "table" and rawget(v27, "Items")
    local v29 = if type(v28) == "table" then v28[Name] else nil

    return v29 and v29.Rarity
end

function t1.CanGive(p15, p16, p17, p18) -- line: 90
    if p15.Config.CargoConfig.OrderState(p16, p17) == "Open" then
        return p18.Given < p18.Need
    end

    return false
end

function t1.CanSend(p19, p20, p21) -- line: 94
    local CargoConfig = p19.Config.CargoConfig

    if CargoConfig.ShipState(p20, p21) == "Loading" and CargoConfig.OrderState(p20, p21) == "Open" then
        return (CargoConfig.Full(p20.Order))
    end

    return false
end

local function paintNames(p22, p23, p24, p25) -- line: 99
    -- upvalues: t1 (copy), v6 (copy)
    local v30 = p23:FindFirstChild("ItemName", true)
    local v31 = p23:FindFirstChild("Mutation", true)

    if v31 then
        v30.Text = t1.BaseName(p22, p24)
    else
        v30.Text = t1.SlotName(p22, p24)
    end

    local v32 = t1.Rarity(p22, p24)

    if v32 then
        p22.Utils.Text.Visuals.PaintRarity(v30, v32)
    end

    if not v31 then
        return
    end

    local v33 = t1.Tag(p22, p24)

    v31.Visible = v33 ~= nil

    if p25 then
        local v34 = if v33 then 1 - v31.Size.Y.Scale else 1

        v30.Size = UDim2.new(v30.Size.X.Scale, v30.Size.X.Offset, v34, 0)
    end

    if v33 then
        v31.Text = v33

        if p24.Mutation then
            local v35 = p22.Config.MutationConfig.Get(p24.Mutation)

            if v35 and v35.PrimaryColor then
                v31.TextColor3 = v35.PrimaryColor
            end

            p22.Utils.Text.Visuals.PaintMutation(v31, p24.Mutation)
        else
            p22.Utils.Text.Visuals.Clear(v31)
            v31.TextColor3 = v6
        end
    end
end

local function paintRim(p26, p27, p28) -- line: 133
    -- upvalues: t1 (copy), v5 (copy)
    local v36 = t1.Rarity(p26, p28)

    for _, v37 in ipairs({ "UIStroke", "Shadow" }) do
        local v38 = p27:FindFirstChild(v37)

        if v38 then
            if v36 then
                p26.Utils.Text.Visuals.PaintRarity(v38, v36)
            else
                p26.Utils.Text.Visuals.Clear(v38)

                if v38:IsA("UIStroke") then
                    v38.Color = v5
                else
                    v38.BackgroundColor3 = v5
                end
            end
        end
    end
end

local function setActive(p29, p30) -- line: 153
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    for _, child in ipairs(p29:GetChildren()) do
        if child:IsA("UIGradient") then
            child.Enabled = child.Name == "Gray" ~= p30
        elseif child:IsA("UIStroke") then
            if p30 then
                child.Color = v1
            else
                child.Color = v2
            end
        end
    end

    local Label = p29:FindFirstChild("Label")
    local UIStroke = Label and Label:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        if p30 then
            UIStroke.Color = v3
        else
            UIStroke.Color = v4
        end
    end

    p29.AutoButtonColor = p30
end

function t1.Icon(p31, p32, p33) -- line: 169
    local result

    if p32.Type == "Currency" then
        result = p31.Config.AchievementConfig.COIN_ICON
    elseif p32.Type == "Potion" and p31.Config.PotionConfig.Get(p32.Name) then
        local v39 = p31.Config.PotionConfig.Get(p32.Name)

        result = v39.Item and p31.Content.Images:Icon({
            Type = "Potion",
            Name = v39.Item
        }, p33)
    elseif p32.Type == "XP" then
        result = "rbxassetid://136710218896055"
    else
        local function v40() -- line: 179
            -- upvalues: p31 (copy), p32 (copy), p33 (copy)
            return p31.Content.Images:Icon({
                Type = p32.Type,
                Name = p32.Name
            }, p33)
        end

        local ok

        ok, result = pcall(v40)

        if not ok then
            result = nil
        end
    end

    if type(result) == "string" and result:match("^%d+$") then
        result = "rbxassetid://" .. result
    end

    local v41 = if type(result) ~= "string" or result == "" or result == "rbxassetid://" or result == "rbxassetid://0" then "rbxasset://textures/ui/GuiImagePlaceholder.png" else result

    return v41
end

function t1.RewardText(p34, p35) -- line: 193
    -- upvalues: t1 (copy)
    if p35.Type == "Currency" then
        return p34.Vendors.MoneyLib.HandleMoney(p35.Amount)
    end

    if p35.Type == "XP" then
        return "+" .. p34.Vendors.MoneyLib.DealWithPoints(p35.Amount) .. " XP"
    end

    if p35.Type == "Potion" and p35.Duration then
        return t1.Duration(p35.Duration)
    end

    return "x" .. tostring(p35.Amount)
end

local function orderOf(p36) -- line: 206
    return if type(p36) == "table" and type(p36.Order) == "table" then p36.Order else nil
end

local function timerLabel(p37) -- line: 210
    local Header = p37:FindFirstChild("Header") or p37.Parent and p37.Parent:FindFirstChild("Header")

    return Header and Header:FindFirstChild("Timer")
end

function t1.Tick(p38, p39, p40) -- line: 215
    -- upvalues: t1 (copy), t2 (copy), setActive (copy)
    local CargoConfig = p38.Config.CargoConfig
    local Cargo, Now = p40.Cargo, p40.Now
    local v45 = type(Cargo) == "table"
    local v46 = if v45 then type(Cargo.Order) == "table" else nil
    local Order = if not v45 or not v46 then nil else Cargo.Order
    local Header = p39:FindFirstChild("Header") or p39.Parent and p39.Parent:FindFirstChild("Header")
    local Timer = Header and Header:FindFirstChild("Timer")

    if Timer then
        Timer.Text = "Refreshes in: " .. t1.Clock(CargoConfig.CycleEndsAt(Now) - Now)
    end

    local v47 = CargoConfig.ShipState(Cargo, Now)
    local Ship = p39.Ship

    for _, v48 in ipairs(t2) do
        local v49 = Ship:FindFirstChild(v48)

        if v49 then
            v49.Visible = v48 == v47
        end
    end

    if v47 == "Loading" then
        local Loading = Ship.Loading
        local v50, v51

        if Order then
            v50, v51 = CargoConfig.Loaded(Order)
        else
            v50 = 0
            v51 = 0
        end

        Loading.Bar.Fill.Size = UDim2.fromScale(if v51 > 0 then v50 / v51 else 0, 1)
        Loading.Bar.Label.Text = string.format("Cargo %d/%d", v50, v51)
        Loading.Send.Label.Text = "SEND BOAT"
        setActive(Loading.Send, t1.CanSend(p38, Cargo, Now))
    elseif v47 == "Sailing" then
        local Sailing = Ship.Sailing
        local Voyage = Cargo.Voyage
        local v52 = CargoConfig.VoyageSeconds(Voyage.Tier)
        local v53 = Voyage.ReturnAt - Now

        Sailing.Bar.Fill.Size = UDim2.fromScale(math.clamp(1 - v53 / v52, 0, 1), 1)
        Sailing.Bar.Label.Text = "Claim rewards in " .. t1.ClaimClock(v53)
    elseif v47 == "Done" then
        Ship.Done.Next.Text = "Next order in " .. t1.Clock(CargoConfig.CycleEndsAt(Now) - Now)
    end
end

local function rewardHolder(p41, p42) -- line: 255
    local v55 = "Reward" .. p42
    local v56 = p41:FindFirstChild(v55)

    if v56 then
        return v56
    end

    local Template = p41:FindFirstChild("Template")

    if not Template then
        return nil
    end

    local clone = Template:Clone()

    clone.Name = v55
    clone.LayoutOrder = p42
    clone.Parent = p41

    return clone
end

function t1.Paint(p43, p44, p45) -- line: 272
    -- upvalues: t1 (copy), paintNames (copy), paintRim (copy), setActive (copy)
    local _ = p43.Config.CargoConfig
    local Cargo, Now = p45.Cargo, p45.Now
    local v57 = type(Cargo) == "table"
    local v58 = if v57 then type(Cargo.Order) == "table" else nil
    local Order = if not v57 or not v58 then nil else Cargo.Order
    local v59 = if Order then Order.Slots else {}

    for i = 1, 9 do
        local v60 = p44.Cargo:FindFirstChild("Slot" .. i)

        if v60 then
            local v61 = v59[i]

            v60.Visible = v61 ~= nil

            if v61 then
                paintNames(p43, v60, v61)
                paintRim(p43, v60, v61)
                v60.Count.Text = string.format("%d/%d", v61.Given, v61.Need)
                v60.Icon.Image = t1.Icon(p43, v61, v60.Icon)
                v60:FindFirstChild("Loaded").Visible = v61.Given >= v61.Need
                v60:FindFirstChild("Selected").Visible = i == p45.Selected
            end
        end
    end

    local Detail = p44.Detail
    local v62 = v59[p45.Selected]

    Detail.Visible = v62 ~= nil

    if v62 then
        local v63 = Detail.Icon:FindFirstChild("Icon") or Detail.Icon

        v63.Image = t1.Icon(p43, v62, v63)
        paintRim(p43, Detail.Icon, v62)
        paintNames(p43, Detail, v62, true)
        Detail.Progress.Text = string.format("%d / %d loaded", v62.Given, v62.Need)

        local v64 = p45.Locked or 0
        local Have = Detail.Have

        if v64 > 0 then
            Have.Text = string.format("In bag: %d (%d locked)", p45.Have or 0, v64)
        else
            Have.Text = "In bag: " .. tostring(p45.Have or 0)
        end

        Detail.Give.Visible = true
        setActive(Detail.Give, t1.CanGive(p43, Cargo, Now, v62))
    end

    local v66 = if Order then Order.Rewards else {}
    local Items = p44.Rewards.Items
    local Template = Items:FindFirstChild("Template")

    if Template then
        Template.Visible = false
    end

    for i = 1, 6 do
        local v67 = v66[i]
        local v68

        if v67 then
            local v69 = "Reward" .. i

            v68 = Items:FindFirstChild(v69)

            if not v68 then
                local Template = Items:FindFirstChild("Template")

                if Template then
                    v68 = Template:Clone()
                    v68.Name = v69
                    v68.LayoutOrder = i
                    v68.Parent = Items
                else
                    v68 = nil
                end
            end
        else
            v68 = Items:FindFirstChild("Reward" .. i)
        end

        if v68 then
            v68.Visible = v67 ~= nil

            if v67 then
                local v70 = v68:FindFirstChild("Content") or v68
                local v71 = v70:FindFirstChild("Icon") or v70

                v71.Image = t1.Icon(p43, v67, v71)
                paintRim(p43, v70, v67)
                v70.Amount.Text = t1.RewardText(p43, v67)
            end
        end
    end

    t1.Tick(p43, p44, p45)
end

return t1
