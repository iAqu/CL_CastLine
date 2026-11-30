-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)

return {
    Model = false,
    Home = false,
    Pivot = false,
    Parts = {},
    Ropes = {},
    Props = {},
    Phase = "Docked",
    PhaseAt = 0,
    Shown = -1,
    WakeFx = false,
    Glint = false,
    Connection = false,
    Polish = function(p1) -- Polish | line: 36
        return p1.Config.PolishConfig.PE12
    end,
    FrameAt = function(p2, p3) -- FrameAt | line: 42
        local v1 = p2:Polish()
        local Home = p2.Home
        local v2 = v1.Run * (p3 * p3) / (p3 + 1)
        local v4 = math.min(v2 / v1.TurnAfter, 1) * v1.Turn
        local v5 = Home.LookVector * math.cos(v4) - Vector3.new(0, 0, 1) * math.sin(v4)
        local v6 = Home.Position + v5 * v2

        return CFrame.lookAt(v6, v6 + v5) * CFrame.Angles(0, 0, -v4 * v1.Lean) + Vector3.new(0, 1, 0) * math.sin(p3 * v1.BobRate) * v1.Bob
    end,
    Place = function(p4, p5) -- Place | line: 52
        p4.Model:PivotTo(p5 * p4.Pivot)
    end,
    SetHidden = function(p6, p7) -- SetHidden | line: 57
        for _, v9 in ipairs(p6.Parts) do
            v9.LocalTransparencyModifier = p7 and 1 or 0
        end

        if not p7 then
            for _, v10 in ipairs(p6.Props) do
                if not v10.Visible then
                    for _, v11 in ipairs(v10.Parts) do
                        v11.LocalTransparencyModifier = 1
                    end
                end
            end
        end
    end,
    SetRopes = function(p8, p9) -- SetRopes | line: 72
        for _, v12 in ipairs(p8.Ropes) do
            v12.LocalTransparencyModifier = p9 and 1 or 0
        end
    end,
    Read = function(p10) -- Read | line: 79
        -- upvalues: Exact (copy)
        local v13 = p10.PlayerData:Get()
        local v14 = type(v13) == "table" and v13.Cargo

        if type(v14) ~= "table" then
            return 0, "Docked"
        end

        local Voyage = v14.Voyage

        if not (type(Voyage) == "table" and type(Voyage.ReturnAt) == "number") then
            local Order = v14.Order
            local _ipairs = ipairs
            local v17, v18

            if type(Order) == "table" then
                if type(Order.Slots) == "table" then
                    local Slots = Order.Slots

                    if Slots then
                        v17 = Slots
                        v18 = true
                    else
                        v18 = false
                    end
                else
                    v18 = false
                end
            else
                v18 = false
            end

            if not v18 then
                v17 = {}
            end

            local n1 = 0
            local n2 = 0

            for _, v19 in _ipairs(v17) do
                n1 += tonumber(v19.Need) or 0
                n2 += math.min(tonumber(v19.Given) or 0, tonumber(v19.Need) or 0)
            end

            return if n1 > 0 then n2 / n1 else 0, "Docked"
        end

        if Exact() < Voyage.ReturnAt then
            return 1, "Away"
        end

        return 1, "Back"
    end,
    ShowProps = function(p11, p12, p13) -- ShowProps | line: 99
        -- upvalues: Splash (copy)
        local v25 = math.clamp(math.ceil(p12 * #p11.Props - 1E-06), 0, #p11.Props)

        if v25 == p11.Shown then
            return
        end

        local v26 = p11:Polish()

        for v27, v28 in ipairs(p11.Props) do
            local v29 = v27 <= v25
            local Visible = v28.Visible

            v28.Visible = v29

            for _, v30 in ipairs(v28.Parts) do
                v30.LocalTransparencyModifier = v29 and 0 or 1
            end

            if v29 then
                if not Visible and p13 then
                    v28.PopAt = os.clock()
                    v28.Model:ScaleTo(v28.Scale * v26.PopFrom)

                    if Splash.Folder then
                        Splash.Sparkles(v28.Model:GetPivot().Position, v26.PopColor, v26.PopSparkSize, v26.PopSparks)
                    end
                end
            else
                v28.PopAt = nil
                v28.Model:ScaleTo(v28.Scale)
            end
        end

        p11.Shown = v25
        p11:Run()
    end,
    StartWake = function(p14) -- StartWake | line: 127
        -- upvalues: Splash (copy)
        if not p14.WakeFx and Splash.Folder then
            p14.WakeFx = Splash.Wake(p14:Polish().WakeSize)
        end
    end,
    StopWake = function(p15) -- StopWake | line: 134
        if p15.WakeFx then
            p15.WakeFx.Stop()
            p15.WakeFx = false
        end
    end,
    SetGlint = function(p16, p17) -- SetGlint | line: 141
        local v31 = p16:Polish()

        if not p17 or p16.Glint then
            if not p17 and p16.Glint then
                p16.Glint:Destroy()
                p16.Glint = false
            end
        else
            local Cargo = p16.Model:FindFirstChild("Cargo")
            local v32 = Cargo and Cargo:FindFirstChildWhichIsA("BasePart", true)

            if v32 then
                local ParticleEmitter = Instance.new("ParticleEmitter")

                ParticleEmitter.Name = "BoatGlint"
                ParticleEmitter.Texture = v31.GlintTexture
                ParticleEmitter.LightEmission = v31.GlintGlow
                ParticleEmitter.LightInfluence = 0
                ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1), v31.PopColor)
                ParticleEmitter.Rate = v31.GlintRate
                ParticleEmitter.Lifetime = NumberRange.new(v31.GlintLifeMin, v31.GlintLifeMax)
                ParticleEmitter.Speed = NumberRange.new(v31.GlintSpeed)
                ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter.Rotation = NumberRange.new(0, 360)
                ParticleEmitter.LockedToPart = true
                ParticleEmitter.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.3, v31.GlintSize),
                    NumberSequenceKeypoint.new(1, 0)
                })
                ParticleEmitter.Parent = v32
                p16.Glint = ParticleEmitter
            end
        end
    end,
    Update = function(p18, p19) -- Update | line: 176
        if p18.Model then
            local v34, v35 = p18:Read()
            local Phase = p18.Phase

            if v35 == "Docked" then
                if Phase ~= "Docked" then
                    p18:Settle()
                end

                p18:ShowProps(v34, p19)
            elseif v35 == "Away" then
                p18:ShowProps(1, false)

                if Phase == "Docked" and p19 then
                    local elapsed = os.clock()

                    p18.Phase = "Leaving"
                    p18.PhaseAt = elapsed
                    p18:SetRopes(true)
                    p18.Modules.Sound.Play({
                        Name = p18:Polish().Horn,
                        Volume = p18:Polish().HornVolume
                    })
                    p18:StartWake()
                    p18:Run()
                elseif Phase ~= "Leaving" and Phase ~= "Away" then
                    p18:Away()
                end
            elseif v35 == "Back" then
                p18:ShowProps(1, false)

                if Phase == "Away" and p19 then
                    local elapsed = os.clock()

                    p18.Phase = "Returning"
                    p18.PhaseAt = elapsed
                    p18:SetHidden(false)
                    p18:SetRopes(true)
                    p18:StartWake()
                    p18:Run()
                elseif Phase ~= "Returning" and Phase ~= "Waiting" then
                    p18:Arrive()
                end
            end
        end
    end,
    Away = function(p20) -- Away | line: 212
        p20.Phase = "Away"
        p20:StopWake()
        p20:SetGlint(false)
        p20:SetHidden(true)
        p20:Place(p20.Home)
    end,
    Arrive = function(p21) -- Arrive | line: 220
        local elapsed = os.clock()

        p21.Phase = "Waiting"
        p21.PhaseAt = elapsed
        p21:StopWake()
        p21:SetHidden(false)
        p21:SetRopes(false)
        p21:SetGlint(true)
        p21:Run()
    end,
    Settle = function(p22) -- Settle | line: 229
        p22.Phase = "Docked"
        p22:StopWake()
        p22:SetGlint(false)
        p22:SetHidden(false)
        p22:SetRopes(false)
        p22:Place(p22.Home)
    end,
    Step = function(p23) -- Step | line: 239
        -- upvalues: Sea (copy)
        local v36 = p23:Polish()
        local elapsed = os.clock()
        local v37

        if p23.Phase == "Leaving" or p23.Phase == "Returning" then
            local v38 = elapsed - p23.PhaseAt
            local v39

            if p23.Phase == "Leaving" then
                v39 = p23:FrameAt(v38)

                if v36.LeaveTime <= v38 then
                    v39 = nil
                    p23:Away()
                end
            else
                local v41 = math.clamp(v38 / v36.ReturnTime, 0, 1)

                v39 = p23:FrameAt(v36.LeaveTime * (1 - v41) ^ 2)

                if v41 >= 1 then
                    p23:Arrive()
                end
            end

            if v39 then
                p23:Place(v39)

                local WakeFx = p23.WakeFx

                if WakeFx then
                    local v42 = v39.Position - v39.LookVector * v36.SternBack

                    WakeFx.Move(Vector3.new(v42.X, Sea.SurfaceY(), v42.Z), -v39.LookVector)
                end
            end

            v37 = true
        elseif p23.Phase == "Waiting" then
            local v44 = elapsed - p23.PhaseAt
            local Home = p23.Home
            local v45 = v44 * v36.BobRate

            v37 = true
            p23:Place(Home + Vector3.new(0, 1, 0) * math.sin(v45) * v36.Bob)
        else
            v37 = false
        end

        for _, v46 in ipairs(p23.Props) do
            if v46.PopAt then
                local v48 = math.clamp((elapsed - v46.PopAt) / v36.PopTime, 0, 1)
                local v49 = (v48 - 1) ^ 3 * 2.70158 + 1 + (v48 - 1) ^ 2 * 1.70158

                v46.Model:ScaleTo(v46.Scale * (v36.PopFrom + (1 - v36.PopFrom) * v49))

                if v48 >= 1 then
                    v46.PopAt = nil
                    v46.Model:ScaleTo(v46.Scale)
                end

                v37 = true
            end
        end

        if not v37 then
            p23:Sleep()
        end
    end,
    Run = function(p24) -- Run | line: 291
        -- upvalues: RunService (copy)
        if not p24.Connection then
            p24.Connection = RunService.Heartbeat:Connect(function() -- line: 295
                -- upvalues: p24 (copy)
                p24:Step()
            end)
        end
    end,
    Sleep = function(p25) -- Sleep | line: 300
        if p25.Connection then
            p25.Connection:Disconnect()
            p25.Connection = false
        end
    end,
    Unbind = function(p26) -- Unbind | line: 308
        p26:Sleep()
        p26:StopWake()
        p26:SetGlint(false)

        local Model = p26.Model

        if Model and Model.Parent and p26.Home then
            p26:Place(p26.Home)
        end

        for _, v50 in ipairs(p26.Parts) do
            v50.LocalTransparencyModifier = 0
        end

        for _, v51 in ipairs(p26.Props) do
            if v51.Model.Parent then
                v51.Model:ScaleTo(v51.Scale)
            end
        end

        p26.Model = false
        p26.Home = false
        p26.Pivot = false

        local t2 = {}
        local t3 = {}

        p26.Parts = {}
        p26.Ropes = t2
        p26.Props = t3
        p26.Phase = "Docked"
        p26.Shown = -1
    end,
    Bind = function(p27, p28) -- Bind | line: 329
        -- upvalues: Players (copy)
        p27:Unbind()

        local v52 = p27.Controllers.Islands:CurrentPond() == Players.LocalPlayer.UserId
        local v53 = p28.Name == "Pond" and p28:FindFirstChild("Interactable")
        local TaskBoat = v53 and v53:FindFirstChild("TaskBoat")

        if p27:Polish().Enabled and v52 and TaskBoat and TaskBoat:IsA("Model") then
            local BoundingBox = TaskBoat:GetBoundingBox()
            local v54 = BoundingBox:ToObjectSpace(TaskBoat:GetPivot())

            p27.Model = TaskBoat
            p27.Home = BoundingBox
            p27.Pivot = v54

            for _, descendant in ipairs(TaskBoat:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(p27.Parts, descendant)
                end
            end

            local Ropes = TaskBoat:FindFirstChild("Ropes")

            for _, v55 in ipairs(Ropes and Ropes:GetDescendants() or {}) do
                if v55:IsA("BasePart") then
                    table.insert(p27.Ropes, v55)
                end
            end

            local Cargo = TaskBoat:FindFirstChild("Cargo")

            for _, v56 in ipairs(Cargo and Cargo:GetChildren() or {}) do
                if v56:IsA("Model") then
                    local t4 = {}

                    for _, descendant in ipairs(v56:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            table.insert(t4, descendant)
                        end
                    end

                    table.insert(p27.Props, {
                        Visible = true,
                        Model = v56,
                        Parts = t4,
                        Scale = v56:GetScale()
                    })
                end
            end

            p27:Update(false)
        end
    end,
    Start = function(p29) -- Start | line: 365
        -- upvalues: Players (copy)
        p29.Controllers.Map:OnWorldReady(function(p30) -- line: 366
            -- upvalues: p29 (copy)
            p29:Bind(p30)
        end)
        p29.Controllers.Islands:OnPondsChanged(function() -- line: 369
            -- upvalues: p29 (copy), Players (copy)
            local Model = p29.Model
            local v57 = p29.Controllers.Islands:CurrentPond() == Players.LocalPlayer.UserId

            if Model and not v57 then
                p29:Unbind()
            end
        end)
        p29.PlayerData:OnUpdate("Cargo", function() -- line: 376
            -- upvalues: p29 (copy)
            p29:Update(true)
        end)
        task.spawn(function() -- line: 379
            -- upvalues: p29 (copy)
            while true do
                task.wait(p29:Polish().CheckEvery)

                if p29.Model then
                    local Update = p29.Update
                    local ok, result = pcall(Update, p29, true)

                    if not ok then
                        warn(string.format("[TaskBoardBoat] %s", (tostring(result))))
                    end
                end
            end
        end)
    end
}
