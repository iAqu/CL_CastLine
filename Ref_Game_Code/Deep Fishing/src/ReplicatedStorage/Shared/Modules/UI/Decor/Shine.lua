-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(255, 255, 255)
local v2 = UDim2.fromScale(-1.05, 0)
local v3 = UDim2.fromScale(1.05, 0)
local v4 = TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function fade(p1) -- line: 13
    return 1 - p1 * 0.6
end

local function build(p2) -- line: 17
    -- upvalues: v1 (copy), v2 (copy)
    local __ShineWrapper = p2:FindFirstChild("__ShineWrapper")

    if __ShineWrapper then
        __ShineWrapper:Destroy()
    end

    local Frame = Instance.new("Frame")

    Frame.Name = "__ShineWrapper"
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.ClipsDescendants = true

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "__Sweep"
    Frame2.Size = UDim2.fromScale(1, 1)
    Frame2.Position = v2
    Frame2.BackgroundTransparency = 1
    Frame2.BorderSizePixel = 0
    Frame2.Parent = Frame

    local Frame3 = Instance.new("Frame")

    Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame3.Size = UDim2.fromScale(0.34, 1)
    Frame3.Position = UDim2.fromScale(0.5, 0.5)
    Frame3.BackgroundColor3 = v1
    Frame3.BackgroundTransparency = 0
    Frame3.BorderSizePixel = 0
    Frame3.Parent = Frame2

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 20
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.928),
        NumberSequenceKeypoint.new(0.35, 0.73),
        NumberSequenceKeypoint.new(0.5, 0.4),
        NumberSequenceKeypoint.new(0.65, 0.73),
        NumberSequenceKeypoint.new(0.8, 0.928),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGradient.Parent = Frame3
    Frame.Parent = p2

    return Frame, Frame2
end

return function(p3) -- line: 64
    -- upvalues: TweenService (copy), v2 (copy), v3 (copy), v4 (copy), build (copy)
    local v5, v6 = build(p3)
    local v7
    local v8 = task.spawn(function() -- line: 68
        -- upvalues: v6 (copy), v7 (ref), TweenService (copy), v2 (copy), v3 (copy), v4 (copy)
        task.wait(math.random() * 4.5)

        while true do
            v6.Position = v2
            v7 = TweenService:Create(v6, v4, {
                Position = v3
            })
            v7:Play()
            task.wait(4.5)
        end
    end)

    return function() -- line: 78
        -- upvalues: v5 (copy), v7 (ref), v8 (copy)
        task.cancel(v8)

        if v7 then
            v7:Cancel()
        end

        v5:Destroy()
    end
end
