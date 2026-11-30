-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local v2 = UDim2.fromScale(3, 3)
local v3 = UDim2.fromScale(0, 0)
local v4 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v5 = TweenInfo.new(0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true)
local t1 = {
    Loads = 0,
    LoadingRequest = 0,
    JumpRequest = 0,
    Letters = {},
    Jumps = {}
}

local function hidden(p1) -- line: 26
    if p1 == "" then
        return ""
    end

    return string.format("<font transparency=\"1\">%s</font>", p1)
end

function t1.BuildLetters(p2, p3) -- line: 33
    -- upvalues: TweenService (copy), v5 (copy)
    local TextLabel = p3.TextLabel

    TextLabel.Visible = false
    p2.Letters = {}
    p2.Jumps = {}

    for i = 1, 16 do
        local v6 = string.sub("Loading world...", i, i)

        if v6 ~= " " then
            local clone = TextLabel:Clone()

            clone.Name = "Letter"
            clone.RichText = true
            clone.Size = UDim2.new(TextLabel.Size.X, UDim.new(0.0926, 0))

            local v7 = string.sub("Loading world...", 1, i - 1)
            local v8 = if v7 == "" then "" else string.format("<font transparency=\"1\">%s</font>", v7)
            local v9 = string.sub("Loading world...", i + 1)

            clone.Text = v8 .. v6 .. (if v9 == "" then "" else string.format("<font transparency=\"1\">%s</font>", v9))
            clone.TextTransparency = 1
            clone.UIStroke:Destroy()
            clone.Visible = true
            clone.Parent = p3
            table.insert(p2.Letters, clone)
            table.insert(p2.Jumps, TweenService:Create(clone, v5, {
                Position = TextLabel.Position - UDim2.fromScale(0, 0.018)
            }))
        end
    end
end

function t1.Build(p4) -- line: 57
    -- upvalues: Players (copy), v2 (copy)
    if p4.ScreenGui and p4.ScreenGui.Parent then
        return p4.ScreenGui
    end

    local clone = script.IrisScreenGui:Clone()

    clone.Frame.Size = v2
    p4:BuildLetters(clone)
    clone.Logo.ImageTransparency = 1
    clone.Enabled = false
    clone.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    p4.ScreenGui = clone

    return clone
end

function t1.Fade(p5, p6) -- line: 71
    -- upvalues: TweenService (copy), v1 (copy)
    p5:Build()

    local tween = TweenService:Create(p5.ScreenGui.Frame, v1, {
        Size = p6
    })

    tween:Play()
    tween.Completed:Wait()
end

function t1.In(p7) -- line: 78
    -- upvalues: v3 (copy)
    p7:Build()
    p7.ScreenGui.Enabled = true
    p7:Fade(v3)
end

function t1.Out(p8) -- line: 84
    -- upvalues: v2 (copy)
    p8:Build()
    p8:Fade(v2)
    p8.ScreenGui.Enabled = false
end

function t1.ShowLoading(p9, p10) -- line: 90
    -- upvalues: TweenService (copy), v4 (copy)
    if not (p10 or p9.ScreenGui) then
        return
    end

    local v10 = p9:Build()
    local v11 = if p10 then 0 else 1

    for _, v12 in ipairs(p9.Letters) do
        TweenService:Create(v12, v4, {
            TextTransparency = v11
        }):Play()
    end

    TweenService:Create(v10.Logo, v4, {
        ImageTransparency = v11
    }):Play()
    p9.JumpRequest += 1

    if p10 then
        task.spawn(p9.Jump, p9, p9.JumpRequest)
    end
end

function t1.Jump(p11, p12) -- line: 106
    while true do
        if p11.JumpRequest == p12 then
            for _, v13 in ipairs(p11.Jumps) do
                if p11.JumpRequest ~= p12 then
                    return
                end

                v13:Play()
                task.wait(0.09)
            end

            task.wait(0.5)
            continue
        end

        return
    end
end

function t1.Loading(p13, p14) -- line: 119
    p13.Loads += p14 and 1 or -1

    if not p14 or p13.Loads ~= 1 then
        local v14 = if not p14 then p13.Loads > 0 else nil

        if not (p14 or v14) then
            p13.LoadingRequest += 1

            if p13.ShownAt then
                task.wait((math.max(2 - (os.clock() - p13.ShownAt), 0)))

                if not (p13.Loads > 0) then
                    p13.ShownAt = nil
                    p13:ShowLoading(false)
                end
            end
        end
    elseif not p13.ShownAt then
        p13.LoadingRequest += 1

        local LoadingRequest = p13.LoadingRequest

        task.delay(0.5, function() -- line: 127
            -- upvalues: p13 (copy), LoadingRequest (copy)
            if p13.LoadingRequest == LoadingRequest then
                p13.ShownAt = os.clock()
                p13:ShowLoading(true)
            end
        end)
    end
end

return t1
