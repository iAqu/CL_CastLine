-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local t1 = {
    Name = "TeleportCover"
}
local v1 = Color3.fromRGB(14, 72, 112)
local v2 = Color3.fromRGB(4, 24, 54)
local v3 = Color3.fromRGB(235, 248, 255)
local v4 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local v5 = UDim2.fromScale(0.5, 0.08)
local self = setmetatable({}, {
    __mode = "k"
})
local self2 = setmetatable({}, {
    __mode = "k"
})

local function play(p1, p2, p3, p4) -- line: 57
    -- upvalues: TweenService (copy), self (copy)
    local tween = TweenService:Create(p2, p3, p4)
    local v8 = self[p1]

    if not v8 then
        v8 = {}
        self[p1] = v8
    end

    table.insert(v8, tween)
    tween:Play()

    return tween
end

local function stop(p5) -- line: 69
    -- upvalues: self (copy)
    local v9 = self[p5]

    self[p5] = nil

    if v9 then
        for _, v10 in ipairs(v9) do
            v10:Cancel()
        end
    end
end

local function playSound(p6) -- line: 80
    -- upvalues: SoundService (copy), TweenService (copy)
    local v11 = SoundService:FindFirstChild("U9BubbleRush", true)

    if v11 and v11:IsA("Sound") then
        local clone = v11:Clone()

        clone.Volume = v11.Volume * p6
        clone.Parent = SoundService
        clone:Play()
        TweenService:Create(clone, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.9), {
            Volume = 0
        }):Play()
        task.delay(1.6, function() -- line: 90
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end
end

local function shade(p7, p8) -- line: 95
    local v12 = p8:NextNumber(-0.04, 0.04)

    if v12 >= 0 then
        return p7:Lerp(Color3.new(1, 1, 1), v12)
    end

    return p7:Lerp(Color3.new(0, 0, 0), -v12)
end

local function delayOf(p9, p10, p11) -- line: 103
    local Position = p9.Position
    local v13 = 1 - math.clamp(Position.Y.Scale, 0, 1)
    local v15 = math.sin(Position.X.Scale * 3.141592653589793 * 2) * 0.5 + 0.5

    return v13 * p10 + v15 * 0.06 + p11:NextNumber(0, 0.12)
end

local function smooth(p12) -- line: 110
    local v16 = math.clamp(p12, 0, 1)

    return v16 * v16 * (3 - v16 * 2)
end

local function quantize(p13) -- line: 115
    return math.floor(p13 / 0.05 + 0.5) * 0.05
end

local function span(p14, p15) -- line: 119
    local v19 = math.floor(p15 / 0.05 + 0.5) * 0.05

    return string.format("<stroke color=\"%s\" thickness=\"%.3f\" sizing=\"scaled\" joins=\"miter\" transparency=\"%.2f\"><font transparency=\"%.2f\">%s</font></stroke>", "#000000", 0.07, 1 - v19 * 0.7, 1 - v19, p14)
end

local function dotAlpha(p16, p17) -- line: 131
    if p17 < 0 then
        return 0
    end

    local v20 = p17 % 1.8499999999999999

    if v20 < 1.4 then
        local v22 = math.clamp((v20 - (p16 - 1) * 0.35) / 0.25, 0, 1)

        return v22 * v22 * (3 - v22 * 2)
    end

    local v24 = math.clamp((v20 - 1.4) / 0.25, 0, 1)

    return 1 - v24 * v24 * (3 - v24 * 2)
end

local function render(p18, p19, p20, p21) -- line: 143
    -- upvalues: span (copy)
    local t6 = { span(p19, p20) }

    for i = 1, 3 do
        local v25

        if p21 < 0 then
            v25 = 0
        else
            local v26 = p21 % 1.8499999999999999

            if v26 < 1.4 then
                local v28 = math.clamp((v26 - (i - 1) * 0.35) / 0.25, 0, 1)

                v25 = v28 * v28 * (3 - v28 * 2)
            else
                local v30 = math.clamp((v26 - 1.4) / 0.25, 0, 1)

                v25 = 1 - v30 * v30 * (3 - v30 * 2)
            end
        end

        table.insert(t6, span(".", p20 * v25))
    end

    local v32 = table.concat(t6)

    if p18.Text ~= v32 then
        p18.Text = v32
    end
end

local function animateTitle(p22, p23, p24) -- line: 154
    -- upvalues: self2 (copy), render (copy)
    local Title = p22:FindFirstChild("Title")

    if Title and Title:IsA("TextLabel") and not self2[p22] then
        local v33 = string.gsub(Title.ContentText, "%.+$", "")

        Title.RichText = true
        Title.TextTransparency = 0

        local t7 = {
            Target = 1,
            Alpha = p23
        }

        self2[p22] = t7
        task.spawn(function() -- line: 164
            -- upvalues: p22 (copy), p24 (copy), Title (copy), v33 (copy), t7 (copy), self2 (copy), render (copy)
            local elapsed = os.clock()

            while true do
                if Title.Parent then
                    local elapsed2 = os.clock()

                    if p24 <= elapsed2 then
                        local v34 = t7.Target > t7.Alpha
                        local v35 = (elapsed2 - elapsed) / (if v34 then 0.45 else 0.2)

                        t7.Alpha = if v34 then math.min(t7.Target, t7.Alpha + v35) else math.max(t7.Target, t7.Alpha - v35)
                    end

                    local v39 = math.clamp(t7.Alpha, 0, 1)

                    render(Title, v33, v39 * v39 * (3 - v39 * 2), elapsed2 - p24 - 0.45)

                    if not (t7.Target <= 0 and t7.Alpha <= 0) then
                        task.wait()
                        elapsed = elapsed2
                        continue
                    end
                end

                break
            end

            if self2[p22] == t7 then
                self2[p22] = nil
            end
        end)
    end
end

function t1.Build(p25, p26) -- line: 186
    -- upvalues: t1 (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), shade (copy), render (copy)
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = t1.Name
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 1E+06

    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Bubbles"
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.5, 0.5)
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.BackgroundTransparency = 1
    TextButton.AutoButtonColor = false
    TextButton.Selectable = false
    TextButton.Text = ""
    TextButton.ZIndex = 1
    TextButton.Parent = ScreenGui

    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v41 = 0.14285714285714285 * ViewportSize.Y / math.max(ViewportSize.X, 1)
    local v43 = math.ceil(1 / v41) + 1
    local v44 = Random.new()

    for i = 0, 7 do
        local v45 = i * 0.14285714285714285
        local v46 = if i % 2 == 1 then 0.5 else 0
        local v47 = v1:Lerp(v2, v45)

        for j = 0, v43 do
            local Frame = Instance.new("Frame")

            Frame.Name = "Bubble"
            Frame.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame.Position = UDim2.fromScale((j + v46) * v41, v45)
            Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
            Frame.Size = UDim2.fromScale(0.22857142857142856, 0.22857142857142856)
            Frame.BackgroundColor3 = shade(v47, v44)
            Frame.BorderSizePixel = 0
            Frame.ZIndex = 7 - i + 1

            local UICorner = Instance.new("UICorner")

            UICorner.CornerRadius = UDim.new(0.5, 0)
            UICorner.Parent = Frame

            local UIScale = Instance.new("UIScale")

            UIScale.Scale = 0
            UIScale.Parent = Frame
            Frame.Parent = TextButton
        end
    end

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Title"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = v5
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v4
    TextLabel.RichText = true
    TextLabel.TextColor3 = v3
    TextLabel.TextScaled = true
    TextLabel.ZIndex = 2
    render(TextLabel, p26, 0, 0)

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0.85
    UIScale.Parent = TextLabel
    TextLabel.Parent = ScreenGui
    ScreenGui.Parent = p25

    return ScreenGui
end

function t1.Cover(p27) -- line: 262
    -- upvalues: TweenService (copy), self (copy), playSound (copy), animateTitle (copy)
    local v48 = self[p27]

    self[p27] = nil

    if v48 then
        for _, v49 in ipairs(v48) do
            v49:Cancel()
        end
    end

    local Bubbles = p27:FindFirstChild("Bubbles")

    if not Bubbles then
        return
    end

    local v50 = Random.new()
    local n1 = -1
    local tween

    for _, child in ipairs(Bubbles:GetChildren()) do
        local UIScale = child:FindFirstChildOfClass("UIScale")

        if UIScale then
            local Position = child.Position
            local v51 = 1 - math.clamp(Position.Y.Scale, 0, 1)
            local v53 = math.sin(Position.X.Scale * 3.141592653589793 * 2) * 0.5 + 0.5
            local v54 = v51 * 0.5 + v53 * 0.06 + v50:NextNumber(0, 0.12)
            local tween2 = TweenService:Create(UIScale, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v54), {
                Scale = 1
            })
            local v56 = self[p27]

            if not v56 then
                v56 = {}
                self[p27] = v56
            end

            table.insert(v56, tween2)
            tween2:Play()

            if n1 < v54 then
                n1 = v54
                tween = tween2
            end
        end
    end

    local Title = p27:FindFirstChild("Title")
    local v57, v58

    if Title then
        animateTitle(p27, 0, os.clock() + 0.45)

        local UIScale = Title:FindFirstChildOfClass("UIScale")

        if UIScale then
            v57 = TweenService:Create(UIScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0.45), {
                Scale = 1
            })
            v58 = self[p27]

            if not v58 then
                v58 = {}
                self[p27] = v58
            end

            table.insert(v58, v57)
            v57:Play()
        end
    end

    playSound(0.6)

    if tween then
        tween.Completed:Wait()
    end
end

function t1.Reveal(p28) -- line: 298
    -- upvalues: TweenService (copy), self (copy), self2 (copy), playSound (copy), animateTitle (copy)
    local v60 = self[p28]

    self[p28] = nil

    if v60 then
        for _, v61 in ipairs(v60) do
            v61:Cancel()
        end
    end

    animateTitle(p28, 1, os.clock() - 0.45)

    local v62 = self2[p28]

    if v62 then
        v62.Target = 0
    end

    playSound(0.4)

    local Bubbles = p28:FindFirstChild("Bubbles")
    local v63 = Random.new()
    local _ipairs = ipairs
    local v64 = if Bubbles then Bubbles:GetChildren() else {}
    local n2 = -1
    local tween

    for _, v65 in _ipairs(v64) do
        local UIScale = v65:FindFirstChildOfClass("UIScale")

        if UIScale and not (UIScale.Scale <= 0) then
            local Position = v65.Position
            local v66 = 1 - math.clamp(Position.Y.Scale, 0, 1)
            local v68 = math.sin(Position.X.Scale * 3.141592653589793 * 2) * 0.5 + 0.5
            local v69 = v66 * 0.45 + v68 * 0.06 + v63:NextNumber(0, 0.12) + 0.1
            local tween2 = TweenService:Create(UIScale, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false, v69), {
                Scale = 0
            })
            local v71 = self[p28]

            if not v71 then
                v71 = {}
                self[p28] = v71
            end

            table.insert(v71, tween2)
            tween2:Play()

            if n2 < v69 then
                n2 = v69
                tween = tween2
            end
        end
    end

    if tween then
        tween.Completed:Wait()
    end

    self[p28] = nil
    p28:Destroy()
end

function t1.Arrive(p29) -- line: 330
    -- upvalues: Players (copy), RunService (copy), t1 (copy), animateTitle (copy)
    local v72 = false

    local function reveal() -- line: 332
        -- upvalues: p29 (copy), v72 (ref), t1 (copy)
        if not v72 then
            v72 = true
            t1.Reveal(p29)
        end
    end

    task.delay(30, reveal)
    animateTitle(p29, 1, os.clock() - 0.45)

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local LocalPlayer = Players.LocalPlayer
    local v73 = os.clock() + 10

    while true do
        if os.clock() < v73 then
            local Character = LocalPlayer.Character

            if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
                task.wait()
                continue
            end
        end

        break
    end

    local v74 = os.clock() + 15

    while os.clock() < v74 and workspace:GetAttribute("ClientLoaded") ~= true do
        task.wait()
    end

    local n3 = 0
    local connection = RunService.RenderStepped:Connect(function(p30) -- line: 362
        -- upvalues: n3 (ref)
        if p30 <= 0.03571428571428571 then
            n3 += 1
        else
            n3 = 0
        end
    end)
    local v75 = os.clock() + 4

    while os.clock() < v75 and n3 < 15 do
        task.wait()
    end

    connection:Disconnect()

    if not v72 then
        v72 = true
        t1.Reveal(p29)
    end
end

return t1
