-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t2 = {
    Electro = "MutationStrike",
    Toxic = "ToxicFeed",
    Lava = "LavaDrop",
    Cursed = "CurseHex",
    Yang = "YinYangTurn",
    Yin = "YinYangTurn"
}

return {
    Lead = 11,
    Revealed = function(p1, p2) -- Revealed | line: 83
        local MutationReveal = p1.Cinematic.Sub.MutationReveal

        return MutationReveal ~= nil and (MutationReveal:Handles(p2))
    end,
    StagerOf = function(p3, p4) -- StagerOf | line: 88
        -- upvalues: t2 (copy)
        local v1 = t2[p4]

        if not v1 then
            if p3:Revealed(p4) then
                return "MutationReveal"
            end

            v1 = "MutationStrike"
        end

        return v1
    end,
    IsDeferred = function(p5, p6) -- IsDeferred | line: 92
        -- upvalues: t2 (copy)
        if p6 == nil then
            return false
        end

        if t2[p6] == nil then
            return (p5:Revealed(p6))
        end

        return true
    end,
    BoltColor = function(p7, p8) -- BoltColor | line: 96
        local v2 = p7.Config.MutationConfig.Get(p8)
        local v3, v4

        if v2 then
            local PrimaryColor = v2.PrimaryColor

            if PrimaryColor then
                v3 = PrimaryColor
                v4 = true
            else
                local SurfaceColor = v2.SurfaceColor

                if SurfaceColor then
                    v3 = SurfaceColor
                    v4 = true
                else
                    v4 = false
                end
            end
        else
            v4 = false
        end

        if not v4 then
            v3 = Color3.new(1, 1, 1)
        end

        return v3
    end,
    PlaySound = function(p9, p10) -- PlaySound | line: 101
        p9.Modules.Sound.PlayAt({
            Name = "Zap",
            Position = p10
        })
    end,
    BuildBolt = function(_, p12, p13, p14) -- BuildBolt | line: 115
        local Model = Instance.new("Model")

        Model.Name = "ElectroStrike"

        local v5 = math.random() * 3.141592653589793 * 2
        local v7 = math.rad(35 + math.random() * 45)
        local v11 = p12 + Vector3.new(math.cos(v5) * math.cos(v7), math.sin(v7), math.sin(v5) * math.cos(v7)) * (9 + (p14 or 0))
        local Unit = (p12 - v11).Unit
        local v12 = Unit:Cross((Vector3.new(0, 1, 0)))

        if v12.Magnitude < 0.001 then
            v12 = Unit:Cross((Vector3.new(1, 0, 0)))
        end

        local Unit2 = v12.Unit
        local Unit3 = Unit:Cross(Unit2).Unit
        local v13 = v11

        for i = 1, 5 do
            local v14 = v11:Lerp(p12, i / 5)

            if i < 5 then
                v14 += Unit2 * ((math.random() * 2 - 1) * 1.1) + Unit3 * ((math.random() * 2 - 1) * 1.1)
            end

            local Magnitude = (v14 - v13).Magnitude

            if Magnitude > 0.001 then
                local Part = Instance.new("Part")

                Part.Name = "Segment"
                Part.Anchored = true
                Part.CanCollide = false
                Part.CanQuery = false
                Part.CanTouch = false
                Part.CastShadow = false
                Part.Material = Enum.Material.Neon
                Part.Color = p13
                Part.Size = Vector3.new(0.22, 0.22, Magnitude)
                Part.CFrame = CFrame.lookAt(v13:Lerp(v14, 0.5), v14)
                Part.Parent = Model
            end

            v13 = v14
        end

        Model.WorldPivot = CFrame.new(p12)

        return Model
    end,
    Follow = function(_, p16, p17) -- Follow | line: 174
        -- upvalues: RunService (copy)
        local v15 = os.clock() + 0.35
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 177
            -- upvalues: p16 (copy), p17 (copy), v15 (copy), connection (ref)
            local model = p17.model and p17.model.Parent and p17.model.PrimaryPart

            if p16.Parent and model and not (os.clock() > v15) then
                p16:PivotTo(CFrame.new(model.Position))
            else
                connection:Disconnect()
            end
        end)
    end,
    Swap = function(p18, p19, p20) -- Swap | line: 191
        local model = p19.model

        if model and model.Parent then
            local Fish = p18.Content.Item.Fish
            local GetInstance = Fish.GetInstance
            local t3 = {
                Name = p19.name,
                Data = {
                    Mutation = p20
                }
            }
            local ok, result = pcall(GetInstance, Fish, t3)

            if ok and result and result.PrimaryPart then
                if (p19.size or 1) ~= 1 then
                    result:ScaleTo(p19.size)
                end

                result:PivotTo(model:GetPivot())
                p18.Modules.RigidModel.Weld(result)
                result.Parent = workspace
                p18.Modules.VFX.ParticleVFX.Wear(result.PrimaryPart, p18.Modules.VFX.ParticleVFX.Mutation(p20))
                model:Destroy()
                p19.model = result

                return true
            end

            warn(string.format("[MutationStrike] could not build the mutated %s", (tostring(p19.name))))
        end

        return false
    end,
    ShowMutatedText = function(_, p22, p23) -- ShowMutatedText | line: 225
        -- upvalues: Debris (copy), TweenService (copy)
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "MutatedPopup"
        BillboardGui.Size = UDim2.fromOffset(190, 46)
        BillboardGui.StudsOffset = Vector3.new(0, 2.4, 0)
        BillboardGui.AlwaysOnTop = true
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = 250
        BillboardGui.Adornee = p22
        BillboardGui.Parent = p22

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.Text = "Mutated!"
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = p23
        TextLabel.TextStrokeColor3 = Color3.fromRGB(20, 20, 20)
        TextLabel.TextStrokeTransparency = 0.1
        TextLabel.Parent = BillboardGui
        TweenService:Create(BillboardGui, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            StudsOffset = BillboardGui.StudsOffset + Vector3.new(0, 1.5, 0)
        }):Play()
        task.delay(0.75, function() -- line: 250
            -- upvalues: TextLabel (copy), TweenService (copy)
            if TextLabel.Parent then
                TweenService:Create(TextLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    TextTransparency = 1,
                    TextStrokeTransparency = 1
                }):Play()
            end
        end)
        Debris:AddItem(BillboardGui, 1.1)
    end,
    Resolve = function(p24, p25) -- Resolve | line: 263
        local pendingMutation = p25.pendingMutation

        if not pendingMutation then
            return
        end

        p25.pendingMutation = nil
        p24.Cinematic.Sub.ToxicFeed:Cancel(p25)

        local LavaDrop = p24.Cinematic.Sub.LavaDrop

        if LavaDrop then
            LavaDrop:Cancel(p25)
        end

        local CurseHex = p24.Cinematic.Sub.CurseHex

        if CurseHex then
            CurseHex:Cancel(p25)
        end

        local YinYangTurn = p24.Cinematic.Sub.YinYangTurn

        if YinYangTurn then
            YinYangTurn:Cancel(p25)
        end

        local MutationReveal = p24.Cinematic.Sub.MutationReveal

        if MutationReveal then
            MutationReveal:Cancel(p25)
        end

        p24:Swap(p25, pendingMutation)
    end,
    Fire = function(p26, p27, _, p29) -- Fire | line: 293
        -- upvalues: Debris (copy)
        local pendingMutation = p27.pendingMutation
        local v18 = p27.model and p27.model.PrimaryPart

        if not (pendingMutation and v18) then
            return
        end

        p27.pendingMutation = nil

        local v19 = p26:BoltColor(pendingMutation)
        local v20 = p26:BuildBolt(v18.Position, v19, v18.Size.Magnitude * 0.5)

        v20.Parent = workspace
        Debris:AddItem(v20, 0.35)
        p26:Follow(v20, p27)

        local Part = Instance.new("Part")

        Part.Name = "ElectroStrikeLight"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = CFrame.new(v18.Position)
        Part.Parent = workspace

        local PointLight = Instance.new("PointLight")

        PointLight.Color = v19
        PointLight.Range = 26
        PointLight.Brightness = 6
        PointLight.Parent = Part
        Debris:AddItem(Part, 0.35)

        if not p29 then
            p26:PlaySound(v18.Position)
        end

        task.spawn(function() -- line: 336
            -- upvalues: v20 (copy)
            task.wait(0.06)

            for _, child in ipairs(v20:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Transparency = 1
                end
            end

            task.wait(0.03)

            for _, child in ipairs(v20:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Transparency = 0
                end
            end
        end)
        task.delay(0.07, function() -- line: 353
            -- upvalues: p26 (copy), p27 (copy), pendingMutation (copy), v19 (copy)
            if p27.model and p27.model.Parent and p26:Swap(p27, pendingMutation) and p27.model.PrimaryPart then
                p26:ShowMutatedText(p27.model.PrimaryPart, v19)
            end
        end)
    end,
    Timing = function(p30, p31) -- Timing | line: 366
        local W10Early = p30.Config.PolishConfig.W10Early

        if W10Early.Enabled then
            return true, W10Early.Lead, W10Early.MinLead, true, W10Early.DiveZone
        end

        return false, p31.Lead or 11, p31.MinLead or 0, p31.FiresOnDive == true, p31.DiveZone
    end,
    Pace = function(p32, p33, p34, p35) -- Pace | line: 377
        local W10Early = p32.Config.PolishConfig.W10Early

        if not W10Early.Enabled or not p34 then
            return 1
        end

        return (math.clamp((p34 / 10 + (p35 or 0) - W10Early.CatchMargin) / math.max(p33, 0.001), W10Early.PaceMin, 1))
    end,
    InView = function(p36, p37, p38, p39) -- InView | line: 388
        if p37.CanFire then
            return p37:CanFire(p38, p39)
        end

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return true
        end

        local ScreenMargin = p36.Config.PolishConfig.W10Early.ScreenMargin
        local v22 = CurrentCamera:WorldToViewportPoint(p39.Position)
        local ViewportSize = CurrentCamera.ViewportSize

        if v22.Z > 0 and v22.X >= ViewportSize.X * ScreenMargin and v22.X <= ViewportSize.X * (1 - ScreenMargin) and v22.Y >= ViewportSize.Y * ScreenMargin then
            return v22.Y <= ViewportSize.Y * (1 - ScreenMargin)
        end

        return false
    end,
    Check = function(p40, p41, p42) -- Check | line: 406
        local Cinematic = p40.Cinematic
        local v23 = if p40.Config.PolishConfig.W10Early.Enabled then Cinematic.PullStart ~= nil else Cinematic.Catchable == true
        local v24 = not v23 and Cinematic.DiveStart ~= nil and Cinematic.DiveTo ~= nil and Cinematic.DiveDuration ~= nil

        if v23 or v24 then
            for _, v25 in ipairs(p41) do
                if v25.pendingMutation and not v25.caught and not v25.feed and not v25.lavaDrop and not v25.curse and not v25.turn and not v25.reveal and v25.model and v25.model.Parent then
                    local PrimaryPart = v25.model.PrimaryPart
                    local v26 = Cinematic.Sub[p40:StagerOf(v25.pendingMutation)]
                    local v27 = PrimaryPart and v26 and PrimaryPart.Position.Y - PrimaryPart.Size.Y * 0.5

                    if v27 then
                        local v28, v29, v30, v31, v32 = p40:Timing(v26)

                        if v23 then
                            local CanFire

                            if v28 then
                                CanFire = p42 < v27 - v30 and not p40:InView(v26, v25, PrimaryPart)
                            else
                                CanFire = v26.CanFire

                                if CanFire then
                                    CanFire = p42 < v27 - v30 and not p40:InView(v26, v25, PrimaryPart)
                                end
                            end

                            if v27 - v29 <= p42 and not CanFire then
                                v26:Fire(v25, v27 - p42)
                            end
                        elseif v31 and v27 - Cinematic.DiveTo.Y < (v32 or v29) and p40:InView(v26, v25, PrimaryPart) then
                            local v34 = math.max(Cinematic.DiveDuration - (os.clock() - Cinematic.DiveStart), 0)
                            local v35 = v27 - Cinematic.DiveTo.Y

                            if v26 == p40 then
                                v34 = nil
                            end

                            v26:Fire(v25, v35, v34)
                        end
                    end
                end
            end
        end
    end
}
