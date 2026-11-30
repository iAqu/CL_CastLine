-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")
local v1 = Color3.fromRGB(225, 225, 225)
local v2 = Color3.fromRGB(255, 138, 74)
local v3 = Color3.fromRGB(155, 232, 155)
local t1 = {
    Earnings = false,
    FoodPercentage = false,
    FoodMultiplier = false,
    Starving = false,
    PetMultiplier = false,
    FoodTimer = false,
    LineAspect = 0,
    Active = false,
    Thread = false,
    TextSize = 0,
    SizeConnection = false,
    Labels = {}
}
local t2 = {}
local n1 = 0

local function textRatio(p1) -- line: 33
    -- upvalues: TextService (copy), t2 (copy), n1 (ref)
    local v4 = t2[p1.Text]

    if v4 then
        return v4
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")

    GetTextBoundsParams.Text = p1.Text
    GetTextBoundsParams.Font = p1.FontFace
    GetTextBoundsParams.Size = 100
    GetTextBoundsParams.Width = 1E+05

    local function v5() -- line: 43
        -- upvalues: GetTextBoundsParams (copy), TextService (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end

    local ok, result = pcall(v5)
    local v6

    if not ok or result.Y <= 0 then
        return nil
    else
        v6 = result.X / result.Y

        if n1 >= 64 then
            table.clear(t2)
            n1 = 0
        end
    end

    t2[p1.Text] = v6
    n1 += 1

    return v6
end

local function setText(p2, p3, p4) -- line: 59
    -- upvalues: textRatio (copy)
    if p2.Text == p3 then
        return
    end

    p2.Text = p3

    local v8 = textRatio(p2)

    if v8 then
        p2.Size = UDim2.fromScale(v8 * p4 * 1.04, 1)
    end
end

function t1.Update(p5) -- line: 71
    -- upvalues: Time (copy), v1 (copy), v2 (copy), v3 (copy), textRatio (copy)
    local v9 = p5:ViewedPond()

    if type(v9) ~= "table" then
        return
    end

    local Sim = p5.Modules.Pond.Sim
    local v10 = Time.Now(true)
    local v12 = Sim:Simulate(v9, (math.max(0, v10 - (v9.LastTick or v10))))
    local Stock = v12.Stock
    local v13 = Sim:MaxStock(v9)

    if p5.Earnings and p5.Earnings.Parent then
        local v14 = v12.BaseRate * (1 + v12.Boost) * (1 + v12.PetBonus)
        local Amount = p5.Earnings.Amount
        local v15 = Sim.FormatRate(v14) .. "$/s"
        local LineAspect = p5.LineAspect

        if Amount.Text ~= v15 then
            Amount.Text = v15

            local v16 = textRatio(Amount)

            if v16 then
                Amount.Size = UDim2.fromScale(v16 * LineAspect * 1.04, 1)
            end
        end
    end

    if p5.FoodPercentage and p5.FoodPercentage.Parent then
        local v17 = if v13 > 0 then math.clamp(Stock / v13, 0, 1) else 0
        local Amount = p5.FoodPercentage.Amount

        Amount.TextColor3 = Color3.fromHSV(v17 / 3, 1, 1)

        local v20 = string.format("%d%%", (math.floor(v17 * 100 + 0.5)))
        local LineAspect = p5.LineAspect

        if Amount.Text ~= v20 then
            Amount.Text = v20

            local v21 = textRatio(Amount)

            if v21 then
                Amount.Size = UDim2.fromScale(v21 * LineAspect * 1.04, 1)
            end
        end
    end

    if p5.FoodMultiplier and p5.FoodMultiplier.Parent then
        local Amount = p5.FoodMultiplier.Amount
        local v23 = string.format("+%d%%", (math.floor(v12.Boost * 100 + 0.5)))
        local LineAspect = p5.LineAspect

        if Amount.Text ~= v23 then
            Amount.Text = v23

            local v24 = textRatio(Amount)

            if v24 then
                Amount.Size = UDim2.fromScale(v24 * LineAspect * 1.04, 1)
            end
        end

        local n2 = 0

        for _, v25 in ipairs(v12.Fish) do
            if not v25.Dead and v25.Hunger <= 0 then
                n2 += 1
            end
        end

        if p5.Starving then
            p5.Starving.Visible = n2 > 0

            if n2 > 0 then
                local Warning = p5.Starving.Warning
                local v26 = string.format("⚠ %d starving", n2)
                local LineAspect = p5.LineAspect

                if Warning.Text ~= v26 then
                    Warning.Text = v26

                    local v27 = textRatio(Warning)

                    if v27 then
                        Warning.Size = UDim2.fromScale(v27 * LineAspect * 1.04, 1)
                    end
                end
            end
        end
    end

    if p5.PetMultiplier and p5.PetMultiplier.Parent then
        local Amount = p5.PetMultiplier.Amount
        local v28 = "+" .. Sim.FormatPercent(v12.PetBonus)
        local LineAspect = p5.LineAspect

        if Amount.Text ~= v28 then
            Amount.Text = v28

            local v29 = textRatio(Amount)

            if v29 then
                Amount.Size = UDim2.fromScale(v29 * LineAspect * 1.04, 1)
            end
        end
    end

    if p5.FoodTimer and p5.FoodTimer.Parent then
        local n3 = 0

        for _, v30 in pairs(v9.Fish or {}) do
            if type(v30) == "table" and v30.Dead ~= true then
                n3 += Sim:UpkeepOf(v30)
            end
        end

        local Amount = p5.FoodTimer.Amount

        if Stock <= 0 then
            Amount.TextColor3 = v2

            local LineAspect = p5.LineAspect

            if Amount.Text ~= "Out of food!" then
                Amount.Text = "Out of food!"

                local v31 = textRatio(Amount)

                if v31 then
                    Amount.Size = UDim2.fromScale(v31 * LineAspect * 1.04, 1)
                end
            end
        elseif n3 <= 0 then
            Amount.TextColor3 = v3

            local LineAspect = p5.LineAspect

            if Amount.Text ~= "Stocked" then
                Amount.Text = "Stocked"

                local v32 = textRatio(Amount)

                if v32 then
                    Amount.Size = UDim2.fromScale(v32 * LineAspect * 1.04, 1)
                end
            end
        else
            Amount.TextColor3 = v1

            local Full = p5.Utils.Common.Elapsed(Stock / (n3 / 3600), "Full")
            local LineAspect = p5.LineAspect

            if Amount.Text == Full then
                return
            end

            Amount.Text = Full

            local v33 = textRatio(Amount)

            if not v33 then
                return
            end

            Amount.Size = UDim2.fromScale(v33 * LineAspect * 1.04, 1)
        end
    end
end

function t1.FitTextSize(p6) -- line: 135
    if p6.FoodTimer then
        local v36 = math.clamp(math.floor(p6.FoodTimer.AbsoluteSize.Y * 0.86 / 1) * 1, 6, 80)

        if v36 ~= p6.TextSize then
            p6.TextSize = v36

            for _, v37 in ipairs(p6.Labels) do
                v37.TextSize = v36
            end
        end
    end
end

function t1.Start(p7, p8) -- line: 150
    -- upvalues: RunService (copy)
    p7:Stop()

    local Interactable = p8:FindFirstChild("Interactable")
    local PondWater = Interactable and Interactable:FindFirstChild("PondWater")
    local Attachment = PondWater and PondWater:FindFirstChild("Attachment")
    local BillboardGui = Attachment and Attachment:FindFirstChildOfClass("BillboardGui")
    local Content = BillboardGui and BillboardGui:FindFirstChild("Content")

    if not Content then
        return
    end

    p7.Active = true
    p7.Earnings = Content:FindFirstChild("Earnings") or false
    p7.FoodPercentage = Content:FindFirstChild("FoodPercentage") or false
    p7.FoodMultiplier = Content:FindFirstChild("FoodMultiplier") or false
    p7.PetMultiplier = Content:FindFirstChild("PetMultiplier") or false
    p7.FoodTimer = Content:FindFirstChild("FoodTimer") or false
    p7.Starving = Content:FindFirstChild("Starving") or false

    if p7.FoodTimer then
        p7.LineAspect = BillboardGui.Size.Y.Scale * p7.FoodTimer.Size.Y.Scale / BillboardGui.Size.X.Scale
        p7.Labels = {}
        p7.TextSize = 0

        for _, descendant in ipairs(Content:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                descendant.TextScaled = false
                descendant.TextWrapped = false
                table.insert(p7.Labels, descendant)
            end
        end

        p7.SizeConnection = RunService.RenderStepped:Connect(function() -- line: 178
            -- upvalues: p7 (copy)
            p7:FitTextSize()
        end)
    end

    p7.Thread = task.spawn(function() -- line: 182
        -- upvalues: p7 (copy)
        while p7.Active do
            p7:Update()
            task.wait(0.2)
        end
    end)
end

function t1.Stop(p9) -- line: 190
    p9.Active = false

    if p9.Thread then
        local cancel = task.cancel
        local Thread = p9.Thread

        pcall(cancel, Thread)
        p9.Thread = false
    end

    if p9.SizeConnection then
        p9.SizeConnection:Disconnect()
        p9.SizeConnection = false
    end

    p9.Labels = {}
    p9.Earnings = false
    p9.FoodPercentage = false
    p9.FoodMultiplier = false
    p9.PetMultiplier = false
    p9.FoodTimer = false
    p9.Starving = false
end

return t1
