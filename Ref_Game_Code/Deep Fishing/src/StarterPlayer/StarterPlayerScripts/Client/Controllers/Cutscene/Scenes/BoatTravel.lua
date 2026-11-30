-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local lerp = math.lerp
local t1 = {
    1.1, 1.25, 1.4
}
local t2 = {
    ["World 1"] = Color3.fromRGB(120, 220, 255),
    ["World 2"] = Color3.fromRGB(255, 200, 110),
    ["World 3"] = Color3.fromRGB(170, 225, 255)
}
local v1 = Color3.fromRGB(150, 230, 255)

local function tween(p1, p2, p3) -- line: 103
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p1, TweenInfo.new(p2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), p3)

    tween:Play()

    return tween
end

local function newSkipButton(p4) -- line: 111
    -- upvalues: UserInputService (copy)
    local v2 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Skip"
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.915, 0.05)
    TextButton.Size = UDim2.fromScale(0.3, 0.05)
    TextButton.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
    TextButton.BackgroundTransparency = 0.45
    TextButton.AutoButtonColor = false
    TextButton.Font = Enum.Font.FredokaOne
    TextButton.TextScaled = true
    TextButton.Text = v2 and "Tap to Skip" or "Click to Skip"
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextTransparency = 0.1
    TextButton.Modal = true
    TextButton.Visible = false
    TextButton.ZIndex = 20

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 3.6
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = TextButton

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = TextButton

    local UIPadding = Instance.new("UIPadding")

    UIPadding.PaddingTop = UDim.new(0.2, 0)
    UIPadding.PaddingBottom = UDim.new(0.2, 0)
    UIPadding.PaddingLeft = UDim.new(0.1, 0)
    UIPadding.PaddingRight = UDim.new(0.1, 0)
    UIPadding.Parent = TextButton

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 0.04
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Transparency = 0.7
    UIStroke.Parent = TextButton
    TextButton.Parent = p4

    return TextButton
end

local function pickFish(p5) -- line: 154
    -- upvalues: PrefabFolder (copy)
    local Fish = PrefabFolder.Get("Fish")

    Fish = Fish and (Fish:FindFirstChild(p5) or Fish:FindFirstChild("World 1"))

    local Default = Fish and Fish:FindFirstChild("Default")

    if not Default then
        return nil
    end

    local t3 = {}

    for _, child in ipairs(Default:GetChildren()) do
        if child:IsA("Model") then
            local _, BoundingBox = child:GetBoundingBox()

            if BoundingBox.Magnitude >= 4 and BoundingBox.Magnitude <= 16 then
                table.insert(t3, child)
            end
        end
    end

    return if #t3 ~= 0 then t3[math.random(1, #t3)] else nil
end

return function(p6, p7) -- line: 176
    -- upvalues: TweenService (copy), UserInputService (copy), Smoothstep (copy), lerp (copy), t1 (copy), t2 (copy), v1 (copy), newSkipButton (copy), pickFish (copy)
    local Iris, Teleport = p7.Iris, p7.Teleport
    local v3 = p7.Short == true
    local World = p7.World
    local v4 = t2[World] or v1

    Iris.ScreenGui.Enabled = true
    p6:Letterbox(true, 0.01)

    local v5 = Teleport:Build()

    p6:Track(function() -- line: 188
        -- upvalues: Teleport (copy)
        Teleport:Teardown()
    end)
    Teleport:StopBoatFloat()

    local Boat = v5 and v5:FindFirstChild("Boat")
    local Seat = Boat and Boat:FindFirstChild("Seat")
    local Rider = Teleport.Rider
    local Head = Rider and Rider:FindFirstChild("Head")

    if Boat and Seat and Head then
        local Pivot = Boat:GetPivot()
        local Position = Boat:GetBoundingBox().Position
        local LookVector = Pivot.LookVector
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit
        local v6 = CFrame.lookAt(Position, Position + Unit)
        local n1 = 0
        local n2 = 12
        local n3 = 12
        local n4 = 0

        local function at(p8, p9, p10) -- line: 212
            -- upvalues: Unit (copy), v6 (copy), n1 (ref)
            return (v6 + Unit * n1):PointToWorldSpace((Vector3.new(p8, p9, p10)))
        end

        p6:OnStep(function(_, p12) -- line: 217
            -- upvalues: Boat (copy), Pivot (copy), Unit (copy), n1 (ref), n2 (ref), n3 (ref), n4 (ref)
            n4 += p12
            n2 += (n3 - n2) * math.min(1, p12 * 3)
            n1 += n2 * p12

            local v12 = math.sin(n4 * 1.4) * 0.35
            local v15 = math.rad(math.sin(n4 * 0.9) * 2.5)
            local v18 = math.rad(math.cos(n4 * 1.15) * 1.5)

            Boat:PivotTo((Pivot + Unit * n1) * CFrame.new(0, v12, 0) * CFrame.Angles(v18, 0, v15))
        end)

        local v19 = p6.Joint(Head:FindFirstChild("Neck") or Rider:FindFirstChild("Neck", true))
        local UpperTorso = Rider:FindFirstChild("UpperTorso")
        local v20 = p6.Joint(UpperTorso and UpperTorso:FindFirstChild("Waist"))
        local RightUpperArm = Rider:FindFirstChild("RightUpperArm")
        local v21 = p6.Joint(RightUpperArm and RightUpperArm:FindFirstChild("RightShoulder"))
        local LeftUpperArm = Rider:FindFirstChild("LeftUpperArm")
        local v22 = p6.Joint(LeftUpperArm and LeftUpperArm:FindFirstChild("LeftShoulder"))

        local function seatAttachment(p13, p14) -- line: 235
            -- upvalues: Seat (copy)
            local Attachment = Instance.new("Attachment")

            Attachment.Name = p14
            Attachment.Position = Seat.CFrame:PointToObjectSpace(p13)
            Attachment.Parent = Seat

            return Attachment
        end

        local v23 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(0, -1.2, -10)))
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "BowSpray"
        Attachment.Position = Seat.CFrame:PointToObjectSpace(v23)
        Attachment.Parent = Seat

        local v24 = p6:Emitter(Attachment, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 1,
            LightInfluence = 0,
            Acceleration = Vector3.new(0, -14, 0),
            Rate = 16,
            Color = ColorSequence.new(Color3.fromRGB(235, 250, 255)),
            Size = NumberSequence.new(1, 3),
            Transparency = NumberSequence.new(0.6, 1),
            Lifetime = NumberRange.new(0.6, 1),
            Speed = NumberRange.new(6, 10),
            SpreadAngle = Vector2.new(35, 35)
        })
        local v25 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(0, -1.6, 10)))
        local Attachment2 = Instance.new("Attachment")

        Attachment2.Name = "Wake"
        Attachment2.Position = Seat.CFrame:PointToObjectSpace(v25)
        Attachment2.Parent = Seat

        local v26 = p6:Emitter(Attachment2, {
            Texture = "rbxasset://textures/particles/smoke_main.dds",
            LightEmission = 1,
            LightInfluence = 0,
            Rate = 12,
            Color = ColorSequence.new(Color3.fromRGB(235, 250, 255)),
            Size = NumberSequence.new(2, 5),
            Transparency = NumberSequence.new(0.65, 1),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(1, 3),
            SpreadAngle = Vector2.new(60, 60)
        })
        local v27 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(0, -1, 9)))
        local Attachment3 = Instance.new("Attachment")

        Attachment3.Name = "Streaks"
        Attachment3.Position = Seat.CFrame:PointToObjectSpace(v27)
        Attachment3.Parent = Seat

        local v28 = p6:Emitter(Attachment3, {
            Texture = "rbxassetid://10439119562",
            LightEmission = 1,
            LightInfluence = 0,
            Rate = 40,
            Color = ColorSequence.new(Color3.fromRGB(210, 245, 255)),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            EmissionDirection = Enum.NormalId.Back,
            Size = NumberSequence.new(0.35, 0),
            Transparency = NumberSequence.new(0.3, 1),
            Lifetime = NumberRange.new(0.3, 0.5),
            Speed = NumberRange.new(40, 60),
            SpreadAngle = Vector2.new(25, 10)
        })
        local v29 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(0, 2, 0)))
        local Attachment4 = Instance.new("Attachment")

        Attachment4.Name = "Sparkles"
        Attachment4.Position = Seat.CFrame:PointToObjectSpace(v29)
        Attachment4.Parent = Seat

        local v30 = p6:Emitter(Attachment4, {
            Texture = "rbxassetid://122774206578249",
            LightEmission = 1,
            LightInfluence = 0,
            Acceleration = Vector3.new(0, 2, 0),
            Rate = 6,
            FlipbookLayout = Enum.ParticleFlipbookLayout.None,
            Color = ColorSequence.new(v4),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.3, 0.6),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new(0.2, 1),
            Lifetime = NumberRange.new(1.5, 2.5),
            Speed = NumberRange.new(1, 3),
            SpreadAngle = Vector2.new(180, 180)
        })

        v24.Enabled = true
        v26.Enabled = true

        local function splash(p15, p16) -- line: 300
            -- upvalues: p6 (copy)
            local v31 = p6:Anchor(Vector3.new(p15.X, 15.77, p15.Z), 3)

            p6:Emitter(v31, {
                Texture = "rbxassetid://16865903588",
                LightEmission = 1,
                LightInfluence = 0,
                Acceleration = Vector3.new(0, -45, 0),
                Color = ColorSequence.new(Color3.fromRGB(220, 245, 255)),
                Size = NumberSequence.new(p16 * 0.5, p16 * 0.2),
                Transparency = NumberSequence.new(0.1, 1),
                Lifetime = NumberRange.new(0.5, 0.9),
                Speed = NumberRange.new(p16 * 10, p16 * 18),
                SpreadAngle = Vector2.new(35, 35)
            }):Emit((math.floor(p16 * 18)))
            p6:Emitter(v31, {
                Texture = "rbxasset://textures/particles/smoke_main.dds",
                LightEmission = 1,
                LightInfluence = 0,
                Color = ColorSequence.new(Color3.fromRGB(240, 250, 255)),
                Size = NumberSequence.new(p16 * 2, p16 * 6),
                Transparency = NumberSequence.new(0.5, 1),
                Lifetime = NumberRange.new(0.6, 1),
                Speed = NumberRange.new(3, 6)
            }):Emit(6)
            p6:Emitter(v31, {
                Texture = "rbxassetid://10176632695",
                LightEmission = 1,
                LightInfluence = 0,
                Color = ColorSequence.new(Color3.fromRGB(230, 250, 255)),
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                Size = NumberSequence.new(1, p16 * 8),
                Transparency = NumberSequence.new(0.4, 1),
                Lifetime = NumberRange.new(0.5, 0.5),
                Speed = NumberRange.new(0.01, 0.01)
            }):Emit(1)
        end

        local v34 = p6:Sound("TravelWaterBed", 1, 0.25)

        if v34 then
            v34.Looped = true
            p6:Track(v34)
        end

        p6:Sound("Swoosh", 1, 0.5)

        local v35 = false
        local v36 = false
        local v37 = p6:Track((newSkipButton(p6.Gui)))
        local v38

        local function skip() -- line: 349
            -- upvalues: v35 (ref), v36 (ref), v37 (copy), v38 (ref)
            if not v36 then
                return
            end

            v36 = false
            v35 = true
            v37.Visible = false

            if v38 then
                task.cancel(v38)
            end
        end

        p6:Track(v37.Activated:Connect(skip))
        p6:Track(UserInputService.InputBegan:Connect(function(p17, p18) -- line: 363
            -- upvalues: v35 (ref), v36 (ref), v37 (copy), v38 (ref)
            if p18 or p17.KeyCode ~= Enum.KeyCode.ButtonB and p17.KeyCode ~= Enum.KeyCode.Backspace or not v36 then
                return
            end

            v36 = false
            v35 = true
            v37.Visible = false

            if v38 then
                task.cancel(v38)
            end
        end))

        local function riserBeforeTurbo(p19) -- line: 371
            -- upvalues: p6 (copy), v35 (ref)
            task.delay(math.max(0, p19 - 0.43999999999999995), function() -- line: 372
                -- upvalues: p6 (copy), v35 (ref)
                if not v35 then
                    p6:Sound("TravelRiser", 1, 0.5)
                end
            end)
        end

        local function ride() -- line: 379
            -- upvalues: p6 (copy), Iris (copy), Teleport (copy), World (copy), Unit (copy), v6 (copy), n1 (ref), n3 (ref), at (copy), v19 (copy), v20 (copy), v21 (copy), v22 (copy), v24 (copy), v26 (copy), v28 (copy), v30 (copy), splash (copy), v34 (copy), v35 (ref), v36 (ref), v37 (copy), Head (copy), v4 (copy), v3 (copy), TweenService (copy), Smoothstep (copy), lerp (copy), t1 (copy), pickFish (copy)
            local v40 = if v3 then 1.2 else 2

            p6:Shot(function(p20) -- line: 382
                -- upvalues: v40 (copy), Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                local v41 = Smoothstep(p20 / v40)
                local v43 = math.rad((lerp(100, 35, v41)))
                local Position = Head.Position
                local v49 = Position + (v6 + Unit * n1):VectorToWorldSpace((Vector3.new(math.sin(v43), 0, -math.cos(v43)))) * 10 + Vector3.new(0, lerp(0.4, 2.4, v41), 0)

                return CFrame.lookAt(v49, Position), (lerp(60, 55, v41))
            end)
            task.spawn(function() -- line: 390
                -- upvalues: Iris (copy), v36 (ref), v37 (copy)
                Iris:Out()

                if v37.Parent then
                    v36 = true
                    v37.Visible = true
                end
            end)
            p6:Pose(v19, 0.05, -0.3, 0, 1.2)

            if v3 then
                task.delay(math.max(0, v40 - 0.43999999999999995), function() -- line: 372
                    -- upvalues: p6 (copy), v35 (ref)
                    if not v35 then
                        p6:Sound("TravelRiser", 1, 0.5)
                    end
                end)
            end

            p6:Wait(v40)

            if v3 then
                p6:Sound("TravelWhoosh", 1, 0.6)
            else
                local v51 = pickFish(World)
                local clone, v52, Magnitude, clone2

                if v51 then
                    clone2 = v51:Clone()
                    clone = clone2

                    for _, descendant in ipairs(clone2:GetDescendants()) do
                        if descendant:IsA("LuaSourceContainer") or descendant:IsA("BillboardGui") then
                            descendant:Destroy()
                        elseif descendant:IsA("BasePart") then
                            descendant.Anchored = true
                            descendant.CanCollide = false
                            descendant.CanQuery = false
                            descendant.CanTouch = false
                        end
                    end

                    local v53 = clone2:FindFirstChild("Hitbox", true)

                    v52 = if v53 then clone2:GetPivot():ToObjectSpace(v53.CFrame) else CFrame.new()
                    Magnitude = select(2, clone2:GetBoundingBox()).Magnitude
                    clone2:PivotTo(CFrame.new(at(0, -20, -14)))
                    clone2.Parent = p6.Folder
                end

                local v54 = 5 + (Magnitude or 0) * 0.5

                local function leapPoint(p21) -- line: 429
                    -- upvalues: v54 (copy), Unit (copy), v6 (copy), n1 (ref)
                    local v55 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(-9, -3, -14)))
                    local v56 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(9, -3, -12)))
                    local v58 = Vector3.new(0, 4 * v54 * p21 * (1 - p21), 0)
                    local v61 = v56 - v55 + Vector3.new(0, 4 * v54 * (1 - p21 * 2), 0)

                    return v55:Lerp(v56, p21) + v58, v61
                end

                local n5 = 0
                local v62 = false

                if clone2 then
                    local v63

                    v63 = p6:OnStep(function(_, p23) -- line: 441
                        -- upvalues: clone (ref), v52 (ref), leapPoint (copy), n5 (ref), v62 (ref), v63 (ref), p6 (copy), splash (copy)
                        n5 += p23

                        local v65 = math.clamp(n5 / 1.4, 0, 1)
                        local v66, v67 = leapPoint(v65)

                        clone:PivotTo(CFrame.lookAt(v66, v66 + v67) * v52:Inverse())

                        if not (v65 >= 1) or v62 then
                            return
                        end

                        v62 = true
                        splash(v66, 0.9)
                        p6:Sound("TravelSplash", 1.05, 0.6)
                        clone:Destroy()
                        v63()
                    end)

                    local v68 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(-9, -3, -14)))
                    local v69 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(9, -3, -12)))
                    local v71 = Vector3.new(0, 4 * v54 * 0 * 1, 0)
                    local _ = v69 - v68 + Vector3.new(0, 4 * v54 * 1, 0)

                    splash(v68:Lerp(v69, 0) + v71, 0.8)
                    p6:Sound("TravelSplash", 1.15, 0.5)
                end

                p6:Shot(function(p24) -- line: 458
                    -- upvalues: leapPoint (copy), Unit (copy), v6 (copy), n1 (ref), Smoothstep (copy), lerp (copy)
                    local v75 = leapPoint((math.clamp(p24 / 1.4, 0, 1)))
                    local v77 = lerp(12, 10, Smoothstep(p24 / 1.4))
                    local v78 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(7.5, 6.5, v77)))
                    local v79 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(0, 3, -14))):Lerp(v75, 0.35)

                    return CFrame.lookAt(v78, v79), 55
                end)
                p6:Pose(v19, 0.15, 0.5, 0, 0.35)
                p6:Wait(0.63)
                p6:Pose(v19, 0.25, -0.5, 0, 0.6)
                p6:Wait(0.77)
                p6:Shot(function(p25) -- line: 470
                    -- upvalues: Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                    local v80 = Smoothstep(p25 / 1)
                    local v81 = v6 + Unit * n1
                    local Position = Head.Position
                    local v82 = Position + v81.LookVector * lerp(4.5, 3.6, v80) + v81.RightVector * 1.2 + Vector3.new(0, 0.4, 0)

                    return CFrame.lookAt(v82, Position), 50
                end)
                p6:Pose(v19, 0, 0, 0, 0.3)
                p6:Wait(0.25)
                splash((v6 + Unit * n1):PointToWorldSpace((Vector3.new(-4.5, -2, -6))), 0.8)
                p6:Sound("TravelSplash", 0.85, 0.6)
                p6:Pose(v19, -0.25, 0.5, 0.05, 0.3, Enum.EasingStyle.Back)
                p6:Pose(v20, 0, 0.25, 0, 0.3)
                task.delay(0.31000000000000005, function() -- line: 372
                    -- upvalues: p6 (copy), v35 (ref)
                    if not v35 then
                        p6:Sound("TravelRiser", 1, 0.5)
                    end
                end)
                p6:Wait(0.55)
                p6:Sound("TravelWhoosh", 1, 0.6)
                p6:Wait(0.2)
            end

            n3 = 42
            v28.Enabled = true
            v24.Rate = 40
            v26.Rate = 30
            p6:Pose(v19, -0.1, 0, 0, 0.25)
            p6:Pose(v20, -0.2, 0, 0, 0.25)
            p6:Shot(function(p26) -- line: 499
                -- upvalues: Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                local v83 = Smoothstep(p26 / 0.7)
                local v84 = lerp(1.2, 2, v83)
                local v85 = lerp(16, 13, v83)
                local v86 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(2.5, v84, v85)))
                local v88 = (1 - (1 - math.clamp(p26 / 0.35, 0, 1)) ^ 2) * 19 + 55

                return CFrame.lookAt(v86, Head.Position), v88
            end)
            p6:Wait(0.39999999999999997)

            if v34 then
                local t4 = {
                    Volume = 0.0875
                }

                TweenService:Create(v34, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t4):Play()
            end

            local v89 = Teleport.TravelGui and Teleport.TravelGui:FindFirstChild("TextLabel")

            if v89 then
                local t5 = {
                    TextTransparency = 1
                }

                TweenService:Create(v89, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t5):Play()

                local UIStroke = v89:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    local t6 = {
                        Transparency = 1
                    }

                    TweenService:Create(UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t6):Play()
                end
            end

            p6:Wait(0.19999999999999998)
            p6:Sound("Swoosh", 0.9, 0.6)
            p6:Wait(0.1)
            n3 = 12
            v28.Enabled = false
            v24.Rate = 16
            v26.Rate = 12
            v30.Enabled = true

            local v90 = if v3 then 1.4 else 1.8

            p6:Shot(function(p27) -- line: 530
                -- upvalues: v90 (copy), Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                local v93 = math.rad((lerp(35, 10, (Smoothstep(p27 / v90)))))
                local v94 = math.sin(v93) * 13
                local v95 = -math.cos(v93) * 13
                local v96 = (v6 + Unit * n1):PointToWorldSpace((Vector3.new(v94, 6, v95)))

                return CFrame.lookAt(v96, Head.Position - Vector3.new(0, 1.5, 0)), 55
            end)
            v30:Emit(18)
            p6:Punch(0.15, 8, 0.5)

            if p6.GradeFx then
                local GradeFx = p6.GradeFx
                local t7 = {
                    Saturation = 0.2,
                    TintColor = Color3.new(1, 1, 1):Lerp(v4, 0.25)
                }

                TweenService:Create(GradeFx, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t7):Play()
            end

            p6:Sound("BubblePop", 1, 0.6)
            task.delay(0.09, function() -- line: 542
                -- upvalues: p6 (copy), v35 (ref)
                if not v35 then
                    p6:Sound("BubblePop", 1.3, 0.48)
                end
            end)

            if v34 then
                local t8 = {
                    Volume = 0.25
                }

                TweenService:Create(v34, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t8):Play()
            end

            p6:Wait(v90)

            if not v3 then
                p6:Shot(function(p28) -- line: 554
                    -- upvalues: Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                    local v97 = Smoothstep(p28 / 0.8)
                    local v98 = v6 + Unit * n1
                    local Position = Head.Position
                    local v99 = Position + v98.LookVector * lerp(7.5, 6.5, v97) + Vector3.new(0, 0.6, 0)

                    return CFrame.lookAt(v99, Position), 50
                end)
                p6:Pose(v21, 2.6, 0, -0.35, 0.3, Enum.EasingStyle.Back)
                p6:Pose(v22, 2.6, 0, 0.35, 0.3, Enum.EasingStyle.Back)

                for i = 1, 3 do
                    local v100 = if i % 2 == 1 then 1 else -1

                    p6:Sound("BubblePop", t1[i] or 1.4, 0.6)
                    p6:Pose(v19, 0.25, 0, v100 * 0.12, 0.13, Enum.EasingStyle.Back)
                    p6:Pose(v20, 0.05, 0, v100 * 0.15, 0.20800000000000002)
                    p6:Wait(0.13)
                    p6:Pose(v19, 0.05, 0, 0, 0.13)
                    p6:Wait(0.13)
                end

                p6:Pose(v20, 0, 0, 0, 0.2)
                p6:Pose(v19, 0.2, 0, 0, 0.2)
                p6:Wait(0.020000000000000018)
            end

            v36 = false
            v37:Destroy()
            v30.Enabled = false
            p6:Shot(function(p29) -- line: 581
                -- upvalues: Unit (copy), v6 (copy), n1 (ref), Head (copy), Smoothstep (copy), lerp (copy)
                local v101 = Smoothstep(p29 / 0.6)
                local v102 = v6 + Unit * n1
                local Position = Head.Position
                local v103 = Position + v102.LookVector * lerp(6.5, 4.5, v101) + Vector3.new(0, 0.6, 0)

                return CFrame.lookAt(v103, Position), 50
            end)

            if v34 then
                local t9 = {
                    Volume = 0
                }

                TweenService:Create(v34, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t9):Play()
            end

            p6:Sound("BubblePop", 0.75, 0.6)
            Iris:In()
        end

        local v104 = false
        local result

        v38 = task.spawn(function() -- line: 597
            -- upvalues: ride (copy), v104 (ref), result (ref)
            local ok, result2 = pcall(ride)

            if ok then
                result2 = nil
            end

            result = result2
            v104 = true
        end)

        while not v104 and not v35 do
            task.wait()
        end

        if result then
            error(result, 0)
        end

        if not v35 then
            return
        end

        v37:Destroy()

        if v34 then
            local t10 = {
                Volume = 0
            }

            TweenService:Create(v34, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), t10):Play()
        end

        p6:Sound("BubblePop", 0.75, 0.6)
        Iris:In()
    end
end
