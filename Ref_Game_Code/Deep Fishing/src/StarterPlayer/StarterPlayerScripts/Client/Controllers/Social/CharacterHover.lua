-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local t1 = {}

t1[Enum.UserInputType["Gamepad" .. 1]] = true
t1[Enum.UserInputType["Gamepad" .. 2]] = true
t1[Enum.UserInputType["Gamepad" .. 3]] = true
t1[Enum.UserInputType["Gamepad" .. 4]] = true
t1[Enum.UserInputType["Gamepad" .. 5]] = true
t1[Enum.UserInputType["Gamepad" .. 6]] = true
t1[Enum.UserInputType["Gamepad" .. 7]] = true
t1[Enum.UserInputType["Gamepad" .. 8]] = true

local t2 = {
    RaycastParams = RaycastParams.new()
}

t2.RaycastParams.FilterType = Enum.RaycastFilterType.Exclude
t2.OverInterface = false
t2.LastCharacter = {
    UserId = 0
}

function t2.ResolveCharacter(_, p2) -- line: 36
    -- upvalues: Players (copy)
    if not p2 then
        return nil, nil
    end

    local v1 = p2.Instance
    local PlayerFromCharacter

    while true do
        if not v1 or v1 == workspace then
            return nil, nil
        end

        local Model = v1:IsA("Model")

        if Model then
            PlayerFromCharacter = Players:GetPlayerFromCharacter(v1)
        end

        if not Model or not PlayerFromCharacter then
            v1 = v1.Parent
            continue
        end

        break
    end

    return v1, PlayerFromCharacter
end

function t2.Raycast(p3, p4) -- line: 55
    -- upvalues: Players (copy), UserInputService (copy)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local v2 = p4 or UserInputService:GetMouseLocation()
        local v3 = CurrentCamera:ViewportPointToRay(v2.X, v2.Y)
        local t3 = {
            Players.LocalPlayer.Character
        }

        for _ = 1, 8 do
            p3.RaycastParams.FilterDescendantsInstances = t3

            local v4 = workspace:Raycast(v3.Origin, v3.Direction * 1000, p3.RaycastParams)

            if not v4 then
                return nil
            end

            local Instance = v4.Instance

            if math.max(Instance.Transparency, Instance.LocalTransparencyModifier) < 0.95 then
                return v4
            end

            table.insert(t3, Instance)
        end
    end

    return nil
end

function t2.MouseHovers(_) -- line: 83
    -- upvalues: UserInputService (copy), t1 (copy)
    if not UserInputService.MouseEnabled then
        return false
    end

    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType == Enum.UserInputType.Touch then
        return false
    end

    return not t1[LastInputType]
end

function t2.BuildHint(_) -- line: 92
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "CharacterHoverHint"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 50
    ScreenGui.Enabled = false

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Panel"
    TextLabel.Size = UDim2.fromScale(0.12, 0.03)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy)
    TextLabel.Text = "Hold to view profile"
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextScaled = true
    TextLabel.Parent = ScreenGui

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 7
    UIAspectRatioConstraint.Parent = TextLabel

    local UISizeConstraint = Instance.new("UISizeConstraint")

    UISizeConstraint.MinSize = Vector2.new(150, 21)
    UISizeConstraint.Parent = TextLabel

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.1
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Parent = TextLabel

    return ScreenGui
end

function t2.PlaceHint(p7) -- line: 129
    -- upvalues: UserInputService (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Panel = p7.Hint:FindFirstChild("Panel")

    if CurrentCamera and Panel then
        local MouseLocation = UserInputService:GetMouseLocation()
        local v5 = MouseLocation.X > CurrentCamera.ViewportSize.X * 0.75

        Panel.AnchorPoint = Vector2.new(v5 and 1 or 0, 0)
        Panel.Position = UDim2.fromOffset(MouseLocation.X + (v5 and -18 or 18), MouseLocation.Y + 18)
    end
end

function t2.ShowHint(p8, p9) -- line: 141
    -- upvalues: Players (copy)
    if p9 then
        if not p8.Hint.Parent then
            p8.Hint.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        end

        p8:PlaceHint()
        p8.HintShownAt = os.clock()
    else
        p8.HintShownAt = nil
    end

    p8.Hint.Enabled = p9
end

function t2.Clear(p10) -- line: 152
    if p10.LastCharacter.Highlight then
        p10.LastCharacter.Highlight:Destroy()
    end

    p10:ShowHint(false)
    p10.LastCharacter = {
        UserId = 0
    }
end

function t2.Set(p11, p12, p13) -- line: 163
    local Highlight = Instance.new("Highlight")

    Highlight.Name = "CharacterHoverHighlight"
    Highlight.Adornee = p12
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 0
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Parent = p12
    p11.LastCharacter = {
        UserId = p13.UserId,
        Character = p12,
        Highlight = Highlight
    }
    p11:ShowHint(true)
end

function t2.InThrowArea(p14, p15) -- line: 181
    local HumanoidRootPart = p15 and p15:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        return p14.Modules.Fishing.ThrowArea.IsInside(p14.Modules.World.WorldFolder.Interactable("Throw"), HumanoidRootPart.Position)
    end

    return false
end

function t2.CanTarget(p16, p17, p18) -- line: 192
    if p17 and p18 and p16.Controllers.Islands:SharesWorld(p18) then
        return not p16:InThrowArea(p17)
    end

    return false
end

function t2.IsBlocked(p19) -- line: 202
    -- upvalues: Players (copy)
    if #p19.UI.Manager.Opened.Frames > 0 then
        return true
    end

    return p19:InThrowArea(Players.LocalPlayer.Character)
end

function t2.Request(p20, p21) -- line: 209
    if p20.Debounce then
        return
    end

    p20.Debounce = true
    task.delay(1, function() -- line: 214
        -- upvalues: p20 (copy)
        p20.Debounce = false
    end)

    local v6 = p20.Events.Client("RequestPlayerStats"):Invoke(5, p21)

    if type(v6) == "table" and next(v6) and not p20:IsBlocked() then
        p20.UI:Open("PlayerStats", {
            UserId = p21,
            Data = v6
        })
    end
end

function t2.Pick(p22, p23) -- line: 231
    if not p22:IsBlocked() then
        local v7, v8 = p22:ResolveCharacter(p22:Raycast(p23))

        if p22:CanTarget(v7, v8) then
            p22:Request(v8.UserId)
        end
    end
end

function t2.Connect(p24) -- line: 241
    -- upvalues: RunService (copy), UserInputService (copy)
    local n1 = 0.1

    RunService:BindToRenderStep("CharacterHover", Enum.RenderPriority.Last.Value, function(p25) -- line: 244
        -- upvalues: p24 (copy), n1 (ref)
        if p24.Hint.Enabled then
            if p24.LastCharacter.UserId == 0 or os.clock() - (p24.HintShownAt or 0) > 3 then
                p24:ShowHint(false)
            else
                p24:PlaceHint()
            end
        end

        n1 += p25

        if n1 < 0.1 then
            return
        end

        n1 = 0

        local v10, v11 = p24:ResolveCharacter(if not p24:MouseHovers() or p24.OverInterface or p24:IsBlocked() then nil else p24:Raycast())

        if p24:CanTarget(v10, v11) then
            if p24.LastCharacter.UserId ~= v11.UserId then
                p24:Clear()
                p24:Set(v10, v11)
            end
        elseif p24.LastCharacter.UserId ~= 0 then
            p24:Clear()
        end
    end)

    local t4 = nil

    local function pointOf(p26) -- line: 282
        -- upvalues: UserInputService (copy)
        if p26.UserInputType == Enum.UserInputType.MouseButton1 then
            return UserInputService:GetMouseLocation()
        end

        return Vector2.new(p26.Position.X, p26.Position.Y)
    end

    UserInputService.InputBegan:Connect(function(p27, p28) -- line: 289
        -- upvalues: p24 (copy), t4 (ref), UserInputService (copy)
        if p28 or t4 then
            return
        end

        local UserInputType = p27.UserInputType

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            local v12 = if p27.UserInputType == Enum.UserInputType.MouseButton1 then UserInputService:GetMouseLocation() else Vector2.new(p27.Position.X, p27.Position.Y)

            if not p24:IsBlocked() and p24:CanTarget(p24:ResolveCharacter(p24:Raycast(v12))) then
                local t5 = {
                    Input = p27,
                    Kind = UserInputType
                }

                t4 = t5
                task.delay(0.5, function() -- line: 304
                    -- upvalues: p27 (copy), t5 (copy), v12 (copy), p24 (copy), t4 (ref), UserInputService (copy)
                    if t4 ~= t5 then
                        return
                    end

                    t4 = nil

                    local v13 = if p27.UserInputType == Enum.UserInputType.MouseButton1 then UserInputService:GetMouseLocation() else Vector2.new(p27.Position.X, p27.Position.Y)

                    if (v13 - v12).Magnitude <= 12 then
                        p24:Pick(v13)
                    end
                end)
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(p29) -- line: 316
        -- upvalues: t4 (ref)
        if t4 and (p29 == t4.Input or t4.Kind == Enum.UserInputType.MouseButton1 and p29.UserInputType == t4.Kind) then
            t4 = nil
        end
    end)
    UserInputService.InputChanged:Connect(function(p30, p31) -- line: 324
        -- upvalues: p24 (copy)
        if p30.UserInputType == Enum.UserInputType.MouseMovement then
            p24.OverInterface = p31
        end
    end)
end

function t2.Init(p32) -- line: 331
    p32.Hint = p32:BuildHint()
    p32:Connect()
end

return t2
