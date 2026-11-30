-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local t1 = {}

t1.__index = t1

local v1 = Color3.new(1, 1, 1)

local function layer(p1, p2, p3, p4) -- line: 32
    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = p1
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = p4
    ImageLabel.Image = p3
    ImageLabel.ImageTransparency = 1
    ImageLabel.Parent = p2

    return ImageLabel
end

function t1.new(p5, p6, p7) -- line: 45
    -- upvalues: t1 (copy), layer (copy)
    local self = setmetatable({}, t1)

    self.Part = Instance.new("Part")
    self.Part.Name = "DeepEye"
    self.Part.Anchored = true
    self.Part.CanCollide = false
    self.Part.CanQuery = false
    self.Part.CanTouch = false
    self.Part.CastShadow = false
    self.Part.Transparency = 1
    self.Part.Size = Vector3.new(29, 0.05, 58)
    self.Part.CFrame = CFrame.new(p6.X, p7 - 22, p6.Z + 16.5) * CFrame.Angles(-0.7068583470577035, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
    self.Part.Parent = p5
    self.Gui = Instance.new("SurfaceGui")
    self.Gui.Name = "Eye"
    self.Gui.Face = Enum.NormalId.Top
    self.Gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    self.Gui.PixelsPerStud = 13
    self.Gui.LightInfluence = 0
    self.Gui.Brightness = 2.4
    self.Gui.Enabled = false
    self.Gui.Parent = self.Part
    self.Body = layer("Iris", self.Gui, "rbxassetid://135882427806305", UDim2.fromScale(1, 0.03))
    self.Slit = layer("Pupil", self.Body, "rbxassetid://111177658502382", UDim2.fromScale(0.055, 0.68))
    self.Slit.Position = UDim2.fromScale(0.5, 0.47)
    self.Tweens = {}
    self.Token = 0

    return self
end

function t1:Tween(p9, p10, p11, p12) -- line: 75
    -- upvalues: TweenService (copy)
    if self.Tweens[p9] then
        self.Tweens[p9]:Cancel()
    end

    self.Tweens[p9] = TweenService:Create(p9, TweenInfo.new(p10, p12 or Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p11)
    self.Tweens[p9]:Play()
end

function t1:Open(p14, p15, p16) -- line: 83
    -- upvalues: v1 (copy)
    self.Token += 1
    self.Gui.Enabled = true
    self.Body.ImageColor3 = p14:Lerp(v1, 0.2)
    self.Body.Size = UDim2.fromScale(1, 0.03)
    self.Body.ImageTransparency = 1
    self.Slit.ImageTransparency = 1
    self.Slit.Size = UDim2.fromScale(0.055, 0.68)
    self.Look = math.clamp(p15, -1, 1)
    self.TrackAt = nil
    self.Slit.Position = UDim2.fromScale(0.5 + self.Look * 0.16, 0.47)
    self:Tween(self.Body, 1.1, {
        ImageTransparency = 0.1,
        Size = UDim2.fromScale(1, p16)
    })
    self:Tween(self.Slit, 1.1, {
        ImageTransparency = 0
    })
    self.Shown = true
end

function t1:Track(p18) -- line: 99
    if self.Shown then
        local elapsed = os.clock()
        local v4 = math.min(elapsed - (self.TrackAt or elapsed), 0.1)

        self.TrackAt = elapsed
        self.Look = self.Look + (math.clamp(p18, -1, 1) - self.Look) * (1 - math.exp(v4 * -2.2))
        self.Slit.Position = UDim2.fromScale(0.5 + self.Look * 0.16, 0.47)
    end
end

function t1:Dilate() -- line: 110
    -- upvalues: TweenService (copy)
    if self.Shown then
        local tween = TweenService:Create(self.Slit, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true, 0), {
            Size = UDim2.fromScale(0.15, 0.68)
        })

        if self.Tweens[self.Slit] then
            self.Tweens[self.Slit]:Cancel()
        end

        self.Tweens[self.Slit] = tween
        self.Slit.ImageTransparency = 0
        tween:Play()
        task.delay(0.28, function() -- line: 121
            -- upvalues: self (copy), tween (copy)
            if self.Tweens[self.Slit] == tween and self.Shown then
                self:Tween(self.Slit, 0.45, {
                    Size = UDim2.fromScale(0.0825, 0.68)
                })
            end
        end)
    end
end

function t1:Shut(p21) -- line: 128
    if self.Shown then
        self.Shown = false
        self.Token += 1

        local Token = self.Token
        local v7 = if p21 then 0.12 else 0.8

        self:Tween(self.Body, v7, {
            ImageTransparency = 1,
            Size = UDim2.fromScale(1, 0.03)
        }, Enum.EasingStyle.Quad)
        self:Tween(self.Slit, v7, {
            ImageTransparency = 1
        }, Enum.EasingStyle.Quad)
        task.delay(v7, function() -- line: 138
            -- upvalues: self (copy), Token (copy)
            if Token == self.Token then
                self.Gui.Enabled = false
            end
        end)
    end
end

function t1:Hide() -- line: 145
    self.Shown = false
    self.Token += 1

    for _, v8 in pairs(self.Tweens) do
        v8:Cancel()
    end

    self.Tweens = {}
    self.Gui.Enabled = false
end

return t1
