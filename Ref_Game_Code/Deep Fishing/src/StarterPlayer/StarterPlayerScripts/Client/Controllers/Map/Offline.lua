-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local v1 = Color3.new(1, 1, 1)

local function split(p1) -- line: 60
    return p1:split("")
end

local function rampFor(p2) -- line: 64
    -- upvalues: v1 (copy)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v1:Lerp(p2, 0.35)),
        ColorSequenceKeypoint.new(0.45, p2),
        ColorSequenceKeypoint.new(1, p2:Lerp(Color3.new(), 0.35))
    })
end

local function burstEmitter(p3, p4) -- line: 72
    -- upvalues: v1 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Color = ColorSequence.new(v1)

    for v2, v3 in pairs(p4) do
        if v2 == "Color" and typeof(v3) == "Color3" then
            ParticleEmitter.Color = ColorSequence.new(v3)
        else
            ParticleEmitter[v2] = v3
        end
    end

    if p4.Rotation and not p4.RotSpeed then
        ParticleEmitter.RotSpeed = NumberRange.new(0)
    end

    ParticleEmitter.Parent = p3

    return ParticleEmitter
end

return {
    Dialog = false,
    Timer = false,
    UnlockPrompt = false,
    NpcModel = function(p5) -- NpcModel | line: 102
        local NPC_Offline = p5.Modules.World.WorldFolder.Interactable("NPC_Offline")

        return if NPC_Offline and NPC_Offline:IsA("Model") then NPC_Offline else nil
    end,
    NpcAnchor = function(_, p7) -- NpcAnchor | line: 110
        local HumanoidRootPart = p7:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            return HumanoidRootPart.Position
        end

        local PrimaryPart = p7.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.Position
        end

        return p7:GetPivot().Position
    end,
    StopNudge = function(p8) -- StopNudge | line: 122
        local _nudge = p8._nudge

        if _nudge then
            p8._nudge = nil

            for _, v4 in ipairs(_nudge) do
                pcall(v4)
            end
        end
    end,
    NetFull = function(p9, p10, p11) -- NetFull | line: 133
        local OfflineConfig = p9.Config.OfflineConfig

        if p11 > 0 then
            return OfflineConfig.MaxFishFor(OfflineConfig.LevelFor(p10)) <= p11
        end

        return false
    end,
    NudgeDue = function(p12, p13) -- NudgeDue | line: 138
        -- upvalues: Exact (copy)
        if not p12:NetFull(p13, (math.floor(tonumber(p13.OfflineReward) or 0))) then
            return false
        end

        if p12._nudgedAway then
            return true
        end

        local v6 = tonumber(p13.OfflineNudgeAt) or 0

        return Exact() - v6 >= p12.Config.OfflineConfig.NudgeCooldown
    end,
    StartNudge = function(p14) -- StartNudge | line: 150
        -- upvalues: TweenService (copy)
        if p14._nudge then
            return
        end

        local v7 = p14.PlayerData:Get()

        if p14:NudgeDue(v7) then
            local v9 = math.floor(tonumber(v7.OfflineReward) or 0)
            local v10 = p14:NpcModel()

            if v10 then
                p14._nudged = true
                p14.Events.Client("OfflineNet"):Fire(true, "Nudged")

                local t2 = {}

                p14._nudge = t2
                p14.Utils.Messaging.Notification({
                    Style = "Warning",
                    Duration = 5,
                    Text = string.format("Net full! Claim <font color=\"%s\">%d fish</font> to keep catching", "#FFC800", v9)
                })

                local InfoHighlight = v10:FindFirstChild("InfoHighlight")

                if InfoHighlight and InfoHighlight:IsA("Highlight") then
                    local FillTransparency = InfoHighlight.FillTransparency

                    InfoHighlight.FillTransparency = 1
                    InfoHighlight.Enabled = true

                    local tween = TweenService:Create(InfoHighlight, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        FillTransparency = 0.5
                    })

                    tween:Play()
                    table.insert(t2, function() -- line: 207
                        -- upvalues: InfoHighlight (copy), FillTransparency (copy), tween (copy)
                        tween:Cancel()
                        InfoHighlight.Enabled = false
                        InfoHighlight.FillTransparency = FillTransparency
                    end)
                end

                local v12 = tonumber(p14.PlayerData:Get().Level) or 1
                local v13 = not p14._nudgedAway and v12 <= 25

                if p14:Root() and v13 then
                    local UserGuide = p14.Controllers.UserGuide

                    UserGuide:PathTo("OfflineNudge", p14:NpcAnchor(v10), false)
                    table.insert(t2, function() -- line: 219
                        -- upvalues: UserGuide (copy)
                        UserGuide:ClearPath("OfflineNudge")
                    end)
                end

                task.delay(10, function() -- line: 224
                    -- upvalues: p14 (copy), t2 (copy)
                    if p14._nudge == t2 then
                        p14:StopNudge()
                    end
                end)
            elseif not p14._nudgedAway then
                p14._nudgedAway = true
                p14.Events.Client("OfflineNet"):Fire(true, "Nudged")

                local v15 = p14.Config.WorldsConfig.DisplayNameOf(p14.Config.OfflineConfig.World)

                p14.Utils.Messaging.Notification({
                    Style = "Warning",
                    Duration = 5,
                    Text = string.format("Net full! Claim %d fish in <font color=\"%s\">%s</font>", v9, "#FFC800", v15 or p14.Config.OfflineConfig.World)
                })
            end
        end
    end,
    MaybeNudge = function(p15, p16) -- MaybeNudge | line: 231
        local v16 = p15.PlayerData:Get()

        if p15:NetFull(v16, p16) then
            if p15:NudgeDue(v16) and not (p15._nudged or p15._nudgeWaiting) and (not p15._nudgedAway or p15:NpcModel()) then
                p15._nudgeWaiting = true
                task.spawn(function() -- line: 247
                    -- upvalues: p15 (copy)
                    local elapsed = os.clock()

                    while true do
                        local v17 = p15.PlayerData:Get()

                        if p15:NudgeDue(v17) then
                            local ThrowCinematic = p15.Controllers.ThrowCinematic

                            if os.clock() - (p15._bootAt or 0) >= 25 and (v17.Tutorial or 0) >= 100 and (not ThrowCinematic or not ThrowCinematic.Active) then
                                p15._nudgeWaiting = false
                                p15:StartNudge()

                                return
                            end

                            if os.clock() - elapsed > 600 then
                                p15._nudgeWaiting = false

                                return
                            end

                            task.wait(1)
                            continue
                        end

                        break
                    end

                    p15._nudgeWaiting = false
                end)
            end
        else
            p15:StopNudge()
        end
    end,
    Guide = function(p17) -- Guide | line: 273
        local v18 = p17:NpcModel()
        local GuideAttachment = v18 and v18:FindFirstChild("GuideAttachment")

        return GuideAttachment and GuideAttachment:FindFirstChildWhichIsA("BillboardGui") or nil
    end,
    RefreshGuide = function(p18, p19) -- RefreshGuide | line: 283
        local v19 = p18:Guide()

        if v19 then
            v19.Enabled = math.floor(tonumber(p19) or 0) > p18.Config.OfflineConfig.GuideOver
        end
    end,
    RefreshPrompt = function(p20, p21) -- RefreshPrompt | line: 291
        local v21 = p20.Dialog and p20.Dialog.Proximity
        local v22 = v21 and v21.Instance

        if not (v22 and v22.Parent) then
            return
        end

        local OfflineConfig = p20.Config.OfflineConfig
        local v24 = math.floor(tonumber(p21) or 0)
        local v25 = OfflineConfig.MaxFishFor(OfflineConfig.LevelFor(p20.PlayerData:Get()))

        v22.ActionText = "Talk"

        if v24 == 0 then
            v22.ObjectText = "Nothing caught yet"
        else
            v22.ObjectText = string.format("%d / %d Fish", v24, v25)
        end
    end,
    BuildDialog = function(p22, p23) -- BuildDialog | line: 307
        -- upvalues: split (copy)
        local Combine = p22.Vendors.TableUtil.Combine
        local OfflineConfig = p22.Config.OfflineConfig

        p22.Dialog = p22.Modules.Interaction.Dialog.New(p23):AddHeader({
            Text = "The net's been busy!"
        }):AddProximity({
            Name = "TalkProximity",
            ActionText = "Talk",
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            Parent = p23
        }):AddSelection({
            Text = "Claim my fish",
            Button = Enum.KeyCode.DPadRight,
            Callback = function(p24) -- Callback | line: 325
                -- upvalues: p22 (copy)
                if math.floor(tonumber(p22.PlayerData:Get().OfflineReward) or 0) <= 0 then
                    p24:Talk("Net's empty -- check back later!")
                else
                    p22.Events.Client("Offline"):Fire(true)
                    p24:Talk("Hauling it in now!")
                end
            end
        }):AddSelection({
            Text = "Upgrade the net",
            Button = Enum.KeyCode.DPadDown,
            Callback = function(p25) -- Callback | line: 339
                -- upvalues: p22 (copy), Combine (copy), OfflineConfig (copy), split (copy)
                local v29 = p22.PlayerData:Get()
                local v30 = OfflineConfig.PriceFor(OfflineConfig.LevelFor(v29))

                if not v30 then
                    p25:Talk("That net's as big as it gets!")

                    return
                end

                local function quote(p26, p27) -- line: 347
                    -- upvalues: v30 (copy), p22 (copy), Combine (copy), split (copy)
                    return Combine(Combine(Combine({}, split(p26)), p22.Vendors.MoneyLib.Format(v30, p22.Content.Colors:GetHTML("Green"), "$")), split(p27))
                end

                if not ((tonumber(v29.Cash) or 0) < v30) then
                    return p25:Confirm({
                        Text = quote("A bigger net for ", "?"),
                        OnYes = function(p28) -- OnYes | line: 364
                            -- upvalues: p22 (copy)
                            p22.Events.Client("OfflineNet"):Fire(true, "Buy")
                            p28:Talk("Weaving it on now!")
                        end
                    })
                end

                p25:Talk(quote("Come back with ", "!"))
            end
        }):AddSelection({
            Text = "What is this?",
            Button = Enum.KeyCode.DPadLeft,
            Callback = function(p29) -- Callback | line: 374
                -- upvalues: p22 (copy), OfflineConfig (copy)
                local v34 = OfflineConfig.LevelFor(p22.PlayerData:Get())

                p29:Talk(string.format("One fish every %d minutes, even away. Holds %d!", math.floor(OfflineConfig.SecondsPerFishFor(v34) / 60), OfflineConfig.MaxFishFor(v34)))
            end
        }):AddSelection({
            Text = "Exit",
            Button = Enum.KeyCode.ButtonB,
            Callback = function(p30) -- Callback | line: 386
                p30:Talk("Tight lines!")
            end
        })
    end,
    Root = function(_) -- Root | line: 392
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        return if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then HumanoidRootPart else nil
    end,
    SpawnPoint = function(p32) -- SpawnPoint | line: 401
        local v36 = p32:ActiveNetModel()

        if not v36 then
            return nil
        end

        local SpawnPart = v36:FindFirstChild("SpawnPart")

        if not (SpawnPart and SpawnPart:IsA("BasePart")) then
            return v36:GetPivot().Position
        end

        return SpawnPart.Position
    end,
    ColorFor = function(p33, p34) -- ColorFor | line: 413
        local v37 = if p34.Mutation then p33.Config.MutationConfig.Get(p34.Mutation) else nil

        if v37 then
            return v37.SurfaceColor
        end

        local ThrowCinematic = p33.Controllers.ThrowCinematic

        ThrowCinematic = ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.Effects

        if ThrowCinematic then
            return ThrowCinematic:RarityVFXColor(p34.Rarity or "Common")
        end

        return Color3.new(1, 1, 1)
    end,
    FlyOne = function(p35, p36, p37) -- FlyOne | line: 426
        -- upvalues: RunService (copy)
        local function v38() -- line: 427
            -- upvalues: p35 (copy), p36 (copy)
            return p35.Content.Item.Fish:GetInstance({
                Name = p36.Name,
                Data = {
                    Mutation = p36.Mutation
                }
            })
        end

        local ok, result = pcall(v38)

        if ok and result then
            if result.PrimaryPart then
                local t7 = {}

                for _, v39 in ipairs(result:QueryDescendants("BasePart")) do
                    v39.Anchored = true
                    v39.CanCollide = false
                    v39.CanQuery = false
                    v39.CanTouch = false
                    v39.CastShadow = false
                    t7[v39] = v39.Transparency
                end

                local _, BoundingBox = result:GetBoundingBox()

                local function v40() -- line: 449
                    -- upvalues: result (copy), BoundingBox (copy)
                    result:ScaleTo(2.5 / math.max(BoundingBox.Magnitude, 0.1))
                end

                pcall(v40)
                result.Parent = workspace

                local v43 = Vector3.new(math.random(), math.random(), math.random()) * 10
                local elapsed = os.clock()
                local connection

                connection = RunService.RenderStepped:Connect(function() -- line: 457
                    -- upvalues: p35 (copy), p37 (copy), result (copy), t7 (copy), v43 (copy), elapsed (copy), connection (ref)
                    local v44 = p35:Root()
                    local v45 = if v44 then math.clamp((os.clock() - elapsed) / 0.55, 0, 1) else 1

                    if not (v45 < 1) then
                        connection:Disconnect()
                        result:Destroy()

                        return
                    end

                    local v51 = p37:Lerp(v44.Position + Vector3.new(0, 2.2, 0), v45) + Vector3.new(0, math.sin(v45 * 3.141592653589793) * 7, 0)

                    result:PivotTo(CFrame.new(v51) * CFrame.Angles(v43.X * v45, v43.Y * v45, v43.Z * v45))

                    if v45 > 0.82 then
                        local v52 = (v45 - 0.82) / 0.18000000000000005

                        for v53, v54 in pairs(t7) do
                            v53.Transparency = v54 + (1 - v54) * v52
                        end
                    end
                end)
            else
                result:Destroy()
            end
        end
    end,
    Land = function(p38, p39, p40, p41) -- Land | line: 480
        p38.Controllers.Fishing.FishesReceivedNotification:Show(p39, p40)

        local v55 = p38:Root()
        local ThrowCinematic = p38.Controllers.ThrowCinematic

        ThrowCinematic = ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.FishCollect

        if not (v55 and ThrowCinematic) then
            return
        end

        ThrowCinematic:Burst(v55.Position + Vector3.new(0, 2.2, 0), p38:ColorFor(p39), p40 and 1.8 or 0.85, false, v55, not p41)
    end,
    Arrive = function(p42, p43) -- Arrive | line: 498
        local v56 = p42.Controllers.Fishing.FishesReceivedNotification:ByRarity(p43)
        local v57 = #v56

        if v57 == 0 then
            return
        end

        local v58 = p42:SpawnPoint()
        local v60 = math.clamp(4.5 / v57, 0.08, 0.18)

        p42.Modules.Sound.Play("Collect")

        local ThrowCinematic = p42.Controllers.ThrowCinematic

        ThrowCinematic = ThrowCinematic and ThrowCinematic.Sub and ThrowCinematic.Sub.FishCollect

        local FULL_LANDINGS = ThrowCinematic and ThrowCinematic.FULL_LANDINGS or 4

        for v61, v62 in ipairs(v56) do
            local v63 = (v61 - 1) * v60

            if v58 then
                task.delay(v63, function() -- line: 516
                    -- upvalues: p42 (copy), v58 (copy), v62 (copy)
                    p42:FlyOne(v62, v58)
                end)
            end

            local v64 = v57 - v61 < FULL_LANDINGS

            task.delay(v63 + 0.55, function() -- line: 521
                -- upvalues: p42 (copy), v57 (copy), v61 (copy), v64 (copy), v62 (copy)
                p42:Land(v62, v61 == v57, v64)
            end)
        end
    end,
    Net = function(p44) -- Net | line: 527
        local NPC_Offline = p44.Modules.World.WorldFolder.Reference("NPC_Offline")
        local v66 = NPC_Offline and NPC_Offline:FindFirstChild("Fishing Net")

        return if v66 and v66:IsA("Model") then v66 else nil
    end,
    ActiveNetModel = function(p45) -- ActiveNetModel | line: 536
        local v67 = p45:Net()

        if v67 then
            for _, child in ipairs(v67:GetChildren()) do
                if child:IsA("Model") and string.match(child.Name, "^ModelLevel%d+$") then
                    return child
                end
            end
        end

        return nil
    end,
    NetTierColour = function(_, p47) -- NetTierColour | line: 549
        local n1 = -1
        local Color

        for _, v68 in ipairs({ "RimCap", "GlowRod", "CrownTip" }) do
            local v69 = p47:FindFirstChild(v68, true)

            if v69 and v69:IsA("BasePart") then
                local Color2 = v69.Color
                local v70 = Color2.R * 0.299 + Color2.G * 0.587 + Color2.B * 0.114

                if n1 < v70 then
                    n1 = v70
                    Color = Color2
                end
            end
        end

        return Color or Color3.fromRGB(255, 214, 130)
    end,
    UpgradeBurst = function(p48, p49, p50) -- UpgradeBurst | line: 564
        -- upvalues: TweenService (copy), Debris (copy), v1 (copy), rampFor (copy), burstEmitter (copy)
        local v71 = p48:NetTierColour(p49)
        local v72 = rampFor(v71)
        local v74 = math.clamp((p50 - 2) / 8, 0, 1) + 1
        local v75 = (v74 * 0.21 + 0.13) * 5
        local v77 = math.min(1, v74 * 0.275 + 0.45)
        local Part = Instance.new("Part")

        Part.Name = "NetUpgradeBurst"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Position = (p49:GetPivot() * CFrame.new(0, 1.7, 0)).Position
        Part.Parent = workspace
        Debris:AddItem(Part, 4)

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local v78 = burstEmitter(Attachment, {
            Texture = "rbxassetid://6967022163",
            ZOffset = 0.5,
            Color = v72,
            Lifetime = NumberRange.new(0.34, 0.46),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, v75 * 5),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.6, 0.2),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Rotation = NumberRange.new(0, 360)
        })
        local v79 = burstEmitter(Attachment, {
            Texture = "rbxassetid://10176632695",
            ZOffset = -1,
            Color = v72,
            Lifetime = NumberRange.new(0.5, 0.62),
            Size = NumberSequence.new(v75 * 0.6, v75 * (v74 * 3 + 3)),
            Speed = NumberRange.new(0.25),
            SpreadAngle = Vector2.new(0, 0),
            Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.45),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
        local v80 = burstEmitter(Attachment, {
            Texture = "rbxassetid://8068783649",
            Drag = 2.2,
            Acceleration = Vector3.new(0, -15, 0),
            Color = ColorSequence.new(v71, v1),
            Lifetime = NumberRange.new(0.6, 1.15),
            Speed = NumberRange.new(v77 * 11, v77 * 25),
            Size = NumberSequence.new(v75 * 0.5, 0),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-320, 320)
        })
        local v81 = burstEmitter(Attachment, {
            Texture = "rbxassetid://10439119562",
            Drag = 3,
            Color = v72,
            Lifetime = NumberRange.new(0.4, 0.7),
            Speed = NumberRange.new(v77 * 20, v77 * 40),
            Size = NumberSequence.new(v75 * 0.9, 0),
            Orientation = Enum.ParticleOrientation.VelocityParallel
        })

        v78:Emit(if v74 >= 2 then 3 elseif v74 >= 1.3 then 2 else 1)
        v79:Emit(1)
        v80:Emit((math.round((v74 - 1) * 56 + 34)))
        v81:Emit((math.round((v74 - 1) * 16 + 10)))
        task.delay(0.09, function() -- line: 646
            -- upvalues: v78 (copy), v79 (copy)
            if v78.Parent then
                v78:Emit(2)
                v79:Emit(1)
            end
        end)

        if p50 >= 8 then
            burstEmitter(Attachment, {
                Texture = "rbxassetid://10439119562",
                Drag = 2,
                Acceleration = Vector3.new(0, 8, 0),
                Color = v72,
                Lifetime = NumberRange.new(0.4, 0.65),
                Speed = NumberRange.new(v77 * 15, v77 * 25),
                SpreadAngle = Vector2.new(14, 14),
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Size = NumberSequence.new(v75 * 1.1, 0)
            }):Emit((math.round(v74 * 4 + 8)))
        end

        local Highlight = Instance.new("Highlight")

        Highlight.Name = "NetUpgradeFlash"
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Adornee = p49
        Highlight.FillColor = v71
        Highlight.OutlineColor = v71
        Highlight.FillTransparency = math.clamp(1 - v74 * 0.35, 0, 1)
        Highlight.OutlineTransparency = 0
        Highlight.Parent = p49
        TweenService:Create(Highlight, TweenInfo.new(v74 * 0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play()
        Debris:AddItem(Highlight, v74 * 0.45 + 0.2)
    end,
    SwapNetModel = function(p51, p52, p53, p54) -- SwapNetModel | line: 683
        for _, child in ipairs(p52:GetChildren()) do
            if child ~= p53 and child:IsA("Model") and string.match(child.Name, "^ModelLevel%d+$") then
                if child == p51._authored then
                    child.Parent = nil
                else
                    child:Destroy()
                end
            end
        end

        p53:PivotTo(p54 or p51:NetRest(p52))
        p53.Parent = p52
    end,
    UpgradeCeremony = function(p55, p56, p57, p58, p59) -- UpgradeCeremony | line: 697
        -- upvalues: RunService (copy), TweenService (copy)
        local t8 = {}

        p55._ceremony = t8

        local OfflineNet = p55.Controllers.Map.OfflineNet

        if OfflineNet and OfflineNet.Suspend then
            OfflineNet:Suspend(0.9700000000000001)
        end

        local v88 = p55:NetRest(p56)

        p55.Modules.Sound.Play("Power_Upgrade")

        local elapsed = os.clock()
        local v89 = false
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 712
            -- upvalues: p55 (copy), p56 (copy), p57 (copy), p58 (copy), p59 (copy), t8 (copy), v88 (copy), elapsed (copy), v89 (ref), connection (ref), TweenService (copy)
            if p55._ceremony ~= t8 then
                connection:Disconnect()

                return
            end

            local v90 = os.clock() - elapsed

            if v89 then
                local v92 = math.min((v90 - 0.2) / 0.62, 1)
                local Value = TweenService:GetValue(v92, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

                p58:PivotTo(v88 * CFrame.new(0, -3.2 * (1 - Value), 0) * CFrame.Angles(0, 0.4537856055185257 * (1 - Value), 0))

                if v92 >= 1 then
                    p58:PivotTo(v88)
                    connection:Disconnect()
                    p55._ceremony = nil
                end
            else
                local v94 = math.min(v90 / 0.2, 1)
                local Value = TweenService:GetValue(v94, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

                if p57 and p57.Parent then
                    p57:PivotTo(v88 * CFrame.new(0, -1.7 * Value, 0) * CFrame.Angles(0, -0.4537856055185257 * Value, 0))
                end

                if not (v94 < 1) then
                    v89 = true
                    p55:SwapNetModel(p56, p58, v88)
                    p55:UpgradeBurst(p58, p59)
                    p55.Modules.Sound.Play("Magic_Explosion")
                end
            end
        end)
    end,
    NetRest = function(p60, p61) -- NetRest | line: 750
        local TimerAttachment = p61:FindFirstChild("TimerAttachment")

        if TimerAttachment and TimerAttachment:IsA("Attachment") then
            if not p60._restOffset then
                local v95 = p60._authored or p61:FindFirstChild("ModelLevel1")

                if not v95 or not v95:IsA("Model") or v95.Parent ~= p61 then
                    return p61:GetPivot()
                end

                p60._restOffset = TimerAttachment.WorldCFrame:Inverse() * v95:GetPivot()
            end

            return TimerAttachment.WorldCFrame * p60._restOffset
        end

        return p61:GetPivot()
    end,
    ApplyNetLevel = function(p62, p63, p64) -- ApplyNetLevel | line: 765
        local v96 = p62:Net()

        if not v96 then
            return
        end

        if p62._authoredNet ~= v96 then
            p62._authored = nil
            p62._authoredNet = v96
        end

        if not p62._authored then
            local ModelLevel1 = v96:FindFirstChild("ModelLevel1")

            if ModelLevel1 and ModelLevel1:IsA("Model") then
                p62._authored = ModelLevel1
            end
        end

        if p62:Locked() then
            return
        end

        local v97 = "ModelLevel" .. p63
        local v98 = p62:ActiveNetModel()

        if not v98 or v98.Name ~= v97 then
            local v99

            if p63 <= 1 then
                v99 = p62._authored
            else
                local OfflineNet = p62.Modules.World.PrefabFolder.Get("OfflineNet")
                local v100 = OfflineNet and OfflineNet:FindFirstChild(v97)

                v99 = v100 and v100:Clone()
            end

            if v99 then
                if p64 then
                    p62:UpgradeCeremony(v96, v98, v99, p63)
                else
                    p62._ceremony = nil
                    p62:SwapNetModel(v96, v99)
                end
            end
        end
    end,
    NetCatch = function(p65) -- NetCatch | line: 813
        -- upvalues: RunService (copy)
        local v101 = p65:ActiveNetModel()

        if not v101 then
            return
        end

        local t9 = {}

        for _, v102 in ipairs({ "Fish", "Fish2", "Fish3" }) do
            local v103 = v101:FindFirstChild(v102)

            if v103 and v103:IsA("Model") then
                table.insert(t9, v103)
            end
        end

        if #t9 == 0 then
            return
        end

        local clone = t9[math.random(#t9)]:Clone()

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
            end
        end

        local Pivot = clone:GetPivot()

        clone.Parent = workspace

        local v104 = (Pivot.Position - v101:GetPivot().Position) * Vector3.new(1, 0, 1)
        local v105 = (Vector3.new(0, 1, 0)):Cross(if v104.Magnitude > 0.1 then v104.Unit else Vector3.new(1, 0, 0))
        local elapsed = os.clock()
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 849
            -- upvalues: clone (copy), Pivot (copy), v105 (copy), elapsed (copy), connection (ref)
            local v106 = (os.clock() - elapsed) / 2.2

            if v106 >= 1.15 then
                connection:Disconnect()
                clone:Destroy()
            else
                local v107 = 48 * v106 * (1 - v106)
                local v109 = (1 - math.cos(3.141592653589793 * math.min(v106, 1))) / 2

                clone:PivotTo(CFrame.new(Pivot.Position + Vector3.new(0, v107, 0)) * CFrame.fromAxisAngle(v105, v109 * 3.141592653589793 * 2 * 2) * Pivot.Rotation)
            end
        end)
    end,
    StartTimer = function(p66) -- StartTimer | line: 864
        local t10 = {}

        p66.Timer = t10
        task.spawn(function() -- line: 867
            -- upvalues: p66 (copy), t10 (copy)
            local NPC_Offline = p66.Modules.World.WorldFolder.Reference("NPC_Offline")
            local v110 = NPC_Offline and NPC_Offline:FindFirstChild("Fishing Net")
            local TimerAttachment = v110 and v110:FindFirstChild("TimerAttachment")
            local BillboardGui = TimerAttachment and TimerAttachment:FindFirstChild("BillboardGui")
            local Timer = BillboardGui and BillboardGui:FindFirstChild("Timer")

            if Timer and Timer:IsA("TextLabel") then
                local Amount = BillboardGui:FindFirstChild("Amount")
                local OfflineConfig = p66.Config.OfflineConfig

                while p66.Timer == t10 and Timer.Parent do
                    local v111 = p66.PlayerData:Get()
                    local v112 = OfflineConfig.LevelFor(v111)
                    local v114 = math.floor(tonumber(v111.OfflineReward) or 0)

                    if OfflineConfig.MaxFishFor(v112) <= v114 then
                        p66._cycleAt = os.clock()
                        Timer.Text = "Net full!"
                    else
                        local v117 = math.max(math.ceil(p66._cycleAt + OfflineConfig.SecondsPerFishFor(v112) - os.clock()), 0)

                        Timer.Text = string.format("%02d:%02d", v117 // 60, v117 % 60)
                    end

                    if Amount then
                        Amount.Text = string.format("%d Fish", v114)
                    end

                    task.wait(0.5)
                end
            end
        end)
    end,
    Locked = function(p67) -- Locked | line: 897
        local v118 = p67.PlayerData:Get()

        return v118 ~= nil and v118.OfflineUnlocked == false
    end,
    Blackout = function(p68) -- Blackout | line: 902
        local v119 = p68:NpcModel()
        local BlackoutHighlight = v119 and v119:FindFirstChild("BlackoutHighlight")

        return if BlackoutHighlight and BlackoutHighlight:IsA("Highlight") then BlackoutHighlight else nil
    end,
    TitleLabel = function(p69) -- TitleLabel | line: 911
        local v120 = p69:NpcModel()
        local Title = v120 and v120:FindFirstChild("Title")
        local BillboardGui = Title and Title:FindFirstChildWhichIsA("BillboardGui")
        local NPCName = BillboardGui and BillboardGui:FindFirstChild("NPCName")

        return if NPCName and NPCName:IsA("TextLabel") then NPCName else nil
    end,
    TimerGui = function(p70) -- TimerGui | line: 922
        local v121 = p70:Net()
        local TimerAttachment = v121 and v121:FindFirstChild("TimerAttachment")
        local BillboardGui = TimerAttachment and TimerAttachment:FindFirstChild("BillboardGui")

        return if BillboardGui and BillboardGui:IsA("BillboardGui") then BillboardGui else nil
    end,
    HideNet = function(p71) -- HideNet | line: 932
        local v122 = p71:Net()
        local v123 = p71:ActiveNetModel()

        if not v122 or not v123 then
            return
        end

        p71:NetRest(v122)
        p71._hiddenNet = v123
        p71._hiddenFrom = v122
        v123.Parent = nil
    end,
    ShowNet = function(p72) -- ShowNet | line: 944
        local _hiddenNet = p72._hiddenNet
        local v124 = p72:Net()

        p72._hiddenNet = nil

        if _hiddenNet and v124 and v124 == p72._hiddenFrom and not p72:ActiveNetModel() then
            p72:SwapNetModel(v124, _hiddenNet)
        end
    end,
    RevealNet = function(p73) -- RevealNet | line: 953
        local _hiddenNet = p73._hiddenNet
        local v125 = p73:Net()

        p73._hiddenNet = nil

        if _hiddenNet and v125 and v125 == p73._hiddenFrom and not p73:ActiveNetModel() then
            p73:UpgradeCeremony(v125, nil, _hiddenNet, p73.Config.OfflineConfig.LevelFor(p73.PlayerData:Get()))
        end
    end,
    ApplyLock = function(p74, p75) -- ApplyLock | line: 963
        local v126 = p74:TitleLabel()

        if v126 then
            if p74._titleLabel ~= v126 then
                p74._titleLabel = v126
                p74._titleText = v126.Text
            end

            if p75 then
                v126.Text = "Unlock Me!"
            else
                v126.Text = p74._titleText
            end
        end

        local v127 = p74:Blackout()

        if v127 then
            v127.Enabled = p75
        end

        local v128 = p74:TimerGui()

        if v128 then
            v128.Enabled = not p75
        end

        if p75 then
            p74:HideNet()
        else
            p74:ShowNet()
        end
    end,
    FadeBlackout = function(p76) -- FadeBlackout | line: 987
        local v129 = p76:Blackout()

        if v129 then
            p76.Modules.World.LockVisual.FadeBlackout(v129)
        end
    end,
    SwapTitle = function(p77, p78) -- SwapTitle | line: 995
        local v130 = p77:TitleLabel()

        if v130 then
            p77.Modules.World.LockVisual.SwapText(v130, p78)
        end
    end,
    ClearUnlockPrompt = function(p79) -- ClearUnlockPrompt | line: 1003
        local UnlockPrompt = p79.UnlockPrompt

        p79.UnlockPrompt = false

        if UnlockPrompt and UnlockPrompt.Clear then
            UnlockPrompt.Clear()
        end
    end,
    BuildUnlockPrompt = function(p80, p81) -- BuildUnlockPrompt | line: 1011
        local HumanoidRootPart = p81:FindFirstChild("HumanoidRootPart")

        if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
            return
        end

        local Proximity = p80.Modules.Interaction.Proximity

        p80.UnlockPrompt = Proximity.Create(function(p82) -- line: 1017
            -- upvalues: p80 (copy), Proximity (copy)
            Proximity.SetEnabled(p82.Instance, false)
            p80.Events.Client("OfflineNet"):Fire(true, "Unlock")
            task.delay(3, function() -- line: 1020
                -- upvalues: p80 (copy), Proximity (copy)
                local UnlockPrompt = p80.UnlockPrompt

                if UnlockPrompt and UnlockPrompt.Instance and UnlockPrompt.Instance.Parent and p80:Locked() then
                    Proximity.SetEnabled(UnlockPrompt.Instance, true)
                end
            end)
        end, {
            Name = "UnlockProximity",
            ActionText = "Unlock",
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            ObjectText = p80._titleText or "",
            Parent = HumanoidRootPart
        })
    end,
    Unlock = function(p83) -- Unlock | line: 1036
        local v131 = p83:NpcModel()

        if not v131 then
            return
        end

        p83:ClearUnlockPrompt()

        if not p83.Dialog then
            p83:BuildDialog(v131)
            p83:RefreshPrompt(p83.PlayerData:Get().OfflineReward)
        end

        p83:FadeBlackout()

        if p83._titleText then
            p83:SwapTitle(p83._titleText)
        end

        local v132 = p83:TimerGui()

        if v132 then
            v132.Enabled = true
        end

        p83._cycleAt = os.clock()
        p83:RevealNet()
    end,
    Bind = function(p84) -- Bind | line: 1058
        p84:StopNudge()
        p84:ClearUnlockPrompt()

        if p84.Dialog then
            p84.Dialog:Clean()

            if p84.Dialog.Proximity then
                p84.Dialog.Proximity.Clear()
            end

            p84.Dialog = false
        end

        p84:ApplyNetLevel(p84.Config.OfflineConfig.LevelFor(p84.PlayerData:Get()))

        local v133 = p84:Locked()

        p84:ApplyLock(v133)

        local NPC_Offline = p84.Modules.World.WorldFolder.Interactable("NPC_Offline")

        if NPC_Offline then
            if v133 then
                p84:BuildUnlockPrompt(NPC_Offline)
            else
                p84:BuildDialog(NPC_Offline)
                p84:RefreshPrompt(p84.PlayerData:Get().OfflineReward)
            end
        end

        local OfflineReward = p84.PlayerData:Get().OfflineReward

        p84:RefreshGuide(OfflineReward)
        p84:StartTimer()
        p84:MaybeNudge((math.floor(tonumber(OfflineReward) or 0)))
    end,
    Init = function(p85) -- Init | line: 1091
        if p85.Config.OfflineConfig.Enabled then
            p85._bootAt = os.clock()
            p85._cycleAt = os.clock()
            p85.Controllers.Map:OnWorldReady(function() -- line: 1099
                -- upvalues: p85 (copy)
                p85:Bind()
            end)
            p85.PlayerData:OnUpdate("OfflineReward", function(p86) -- line: 1103
                -- upvalues: p85 (copy)
                local v136 = math.floor(tonumber(p86) or 0)

                if p85._banked ~= nil and p85._banked < v136 then
                    p85._cycleAt = os.clock()
                    p85:NetCatch()
                end

                p85._banked = v136
                p85:RefreshPrompt(p86)
                p85:RefreshGuide(p86)
                p85:MaybeNudge(v136)
            end)
            p85.PlayerData:OnUpdate("OfflineNetLevel", function() -- line: 1115
                -- upvalues: p85 (copy)
                local v137 = p85.PlayerData:Get()
                local v138 = p85.Config.OfflineConfig.LevelFor(v137)
                local v139 = p85._netLevel ~= nil and p85._netLevel < v138

                p85._netLevel = v138
                p85._cycleAt = os.clock()
                p85:ApplyNetLevel(v138, v139)
                p85:RefreshPrompt(v137.OfflineReward)
            end)
            p85.PlayerData:OnUpdate("OfflineUnlocked", function(p87) -- line: 1125
                -- upvalues: p85 (copy)
                local _unlockSeen = p85._unlockSeen

                p85._unlockSeen = p87

                if _unlockSeen == false and p87 ~= false then
                    p85:Unlock()
                end
            end)
            p85.Events.Client("FishesReceivedNotification"):Connect(function(p88, p89) -- line: 1133
                -- upvalues: p85 (copy)
                if not p89 or not p89.Offline or type(p88) ~= "table" then
                    return
                end

                p85:Arrive(if p88.Name then { p88 } else p88)
            end)
        end
    end
}
