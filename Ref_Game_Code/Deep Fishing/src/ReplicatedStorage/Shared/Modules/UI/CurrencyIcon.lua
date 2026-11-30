-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __mode = "k"
})

local function place(p1, p2) -- line: 10
    local AbsoluteSize, TextBounds = p1.AbsoluteSize, p1.TextBounds

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return
    end

    local v2 = if p1.TextXAlignment == Enum.TextXAlignment.Left then 0 elseif p1.TextXAlignment == Enum.TextXAlignment.Right then AbsoluteSize.X - TextBounds.X else (AbsoluteSize.X - TextBounds.X) / 2
    local v3 = if p1.TextYAlignment == Enum.TextYAlignment.Top then TextBounds.Y / 2 elseif p1.TextYAlignment == Enum.TextYAlignment.Bottom then AbsoluteSize.Y - TextBounds.Y / 2 else AbsoluteSize.Y / 2
    local v4 = TextBounds.Y * 0.95 / AbsoluteSize.Y

    p2.Position = UDim2.fromScale(v2 / AbsoluteSize.X, v3 / AbsoluteSize.Y)
    p2.Size = UDim2.fromScale(v4, v4)
end

function t1.Set(p3, p4, p5) -- line: 27
    -- upvalues: self (copy), place (copy)
    local CurrencyIcon = p3:FindFirstChild("CurrencyIcon")

    if p5 then
        p3.Text = "      " .. p4

        if not CurrencyIcon then
            CurrencyIcon = Instance.new("ImageLabel")
            CurrencyIcon.Name = "CurrencyIcon"
            CurrencyIcon.BackgroundTransparency = 1
            CurrencyIcon.ScaleType = Enum.ScaleType.Fit
            CurrencyIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
            CurrencyIcon.AnchorPoint = Vector2.new(0, 0.5)
            CurrencyIcon.ZIndex = p3.ZIndex + 1
            CurrencyIcon.Parent = p3
        end

        if not self[p3] then
            self[p3] = true

            local TextBounds = p3:GetPropertyChangedSignal("TextBounds")
            local CurrencyIcon2 = CurrencyIcon

            TextBounds:Connect(function() -- line: 52
                -- upvalues: p3 (copy), CurrencyIcon2 (copy), place (copy)
                place(p3, CurrencyIcon2)
            end)
            p3:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 55
                -- upvalues: p3 (copy), CurrencyIcon2 (copy), place (copy)
                place(p3, CurrencyIcon2)
            end)
        end

        CurrencyIcon.Image = p5
        CurrencyIcon.Visible = true
        place(p3, CurrencyIcon)
    else
        p3.Text = p4

        if CurrencyIcon then
            CurrencyIcon.Visible = false
        end
    end
end

return t1
