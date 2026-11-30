-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Arc = require(game.ReplicatedStorage.Shared.Modules.Fishing.Arc)
local RodThrowVFX = require(game.ReplicatedStorage.Shared.Modules.VFX.RodThrowVFX)
local TrailFX = require(game.ReplicatedStorage.Shared.Modules.Items.TrailFX)
local t1 = {}
local v1 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.15),
    NumberSequenceKeypoint.new(0.6, 0.45),
    NumberSequenceKeypoint.new(1, 1)
})

local function easeOutBack(p1) -- line: 59
    local v2 = p1 - 1

    return v2 * 2.70158 * v2 * v2 + 1 + v2 * 1.70158 * v2
end

local function easeOutCubic(p2) -- line: 66
    local v3 = 1 - p2

    return 1 - v3 * v3 * v3
end

local function easeInQuad(p3) -- line: 71
    return p3 * p3
end

local function applyScale(p4, p5) -- line: 77
    if p4.appliedScale ~= p5 then
        p4.appliedScale = p5
        p4.model:ScaleTo(p5)
    end
end

local function rotFromTo(p6, p7) -- line: 85
    local v5 = math.clamp(p6:Dot(p7), -1, 1)

    if v5 > 0.9999 then
        return CFrame.identity
    end

    if v5 < -0.9999 then
        local v6 = p6:Cross((Vector3.new(1, 0, 0)))

        if v6.Magnitude < 0.001 then
            v6 = p6:Cross((Vector3.new(0, 0, 1)))
        end

        return CFrame.fromAxisAngle(v6.Unit, 3.141592653589793)
    end

    return CFrame.fromAxisAngle(p6:Cross(p7).Unit, (math.acos(v5)))
end

local function computeRestOffset(p8, p9) -- line: 102
    -- upvalues: rotFromTo (copy)
    if p9:GetAttribute("HangUpright") == true then
        local Rotation = p8.CFrame.Rotation

        return CFrame.new(-Rotation:VectorToWorldSpace(p9.Position)) * Rotation
    end

    local v7 = -p9.Position

    if v7.Magnitude < 0.001 then
        v7 = Vector3.new(0, 0, 1)
    end

    local v9 = rotFromTo(p8.CFrame:VectorToWorldSpace(v7.Unit), (Vector3.new(0, -1, 0))) * p8.CFrame.Rotation

    return CFrame.new(-v9:VectorToWorldSpace(p9.Position)) * v9
end

local function findRodAttachment(p10) -- line: 116
    local Tool = p10 and p10:FindFirstChildOfClass("Tool")

    if Tool then
        for _, descendant in ipairs(Tool:GetDescendants()) do
            if descendant:IsA("Attachment") and descendant.Name == "RodAttachment" then
                return descendant
            end
        end
    end

    return nil
end

function t1.GetReturnTarget(_, p12) -- line: 129
    -- upvalues: findRodAttachment (copy)
    local Owner = p12.Owner
    local v10 = Owner and Owner.Character
    local v11 = findRodAttachment(v10)

    if v11 then
        p12.LastTarget = v11.WorldPosition
    else
        local HumanoidRootPart = v10 and v10:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            p12.LastTarget = HumanoidRootPart.Position
        end
    end

    return p12.LastTarget
end

function t1.SetFlight(_, p14, p15, p16, p17) -- line: 144
    local v12 = tostring(p16) .. p17

    if p14.FlightKey == v12 then
        return
    end

    p14.FlightKey = v12

    local BaitTrail = p15:FindFirstChild("BaitTrail")

    if BaitTrail and BaitTrail:IsA("Trail") then
        BaitTrail.Enabled = p16
    end

    local Beam = p15:FindFirstChildOfClass("Beam")

    if Beam then
        Beam.CurveSize1 = p17
    end
end

function t1.BuildCaught(p18, p19, p20) -- line: 160
    -- upvalues: computeRestOffset (copy)
    local v13 = #p19.Caught + 1

    p19.Caught[v13] = {}

    local function v14() -- line: 163
        -- upvalues: p18 (copy), p20 (copy)
        return p18.Content.Item.Fish:GetInstance(p20.Name)
    end

    local ok, result = pcall(v14)

    if not (ok and result and result.PrimaryPart) then
        return
    end

    local v15 = p20.Size or 1

    if v15 ~= 1 then
        local function v16() -- line: 171
            -- upvalues: result (copy), v15 (copy)
            result:ScaleTo(v15)
        end

        pcall(v16)
    end

    local PrimaryPart = result.PrimaryPart
    local BaitAttachment = PrimaryPart:FindFirstChild("BaitAttachment")

    if not BaitAttachment then
        result:Destroy()

        return
    end

    for _, v17 in ipairs(result:QueryDescendants("BasePart")) do
        v17.CanQuery = false
    end

    p18.Modules.RigidModel.Weld(result)

    local v18 = v13 * 2.399

    result.Parent = workspace
    p19.Caught[v13] = {
        Model = result,
        Name = p20.Name,
        RestOffset = computeRestOffset(PrimaryPart, BaitAttachment),
        RodLength = math.max(BaitAttachment.Position.Magnitude, 1),
        Dir = Vector3.new(math.cos(v18) * 0.2, -1, math.sin(v18) * 0.2).Unit
    }
end

function t1.UpdateCaught(p21, p22, p23, p24, p25) -- line: 196
    -- upvalues: rotFromTo (copy)
    local Caught = p23.Caught

    if not Caught then
        return
    end

    p22.Caught = p22.Caught or {}

    for i = #p22.Caught + 1, #Caught do
        p21:BuildCaught(p22, Caught[i])
    end

    local Position = p24.Position
    local v22 = math.clamp(p25 or 0.016666666666666666, 1E-04, 0.03333333333333333)

    for _, v23 in ipairs(p22.Caught) do
        local Model = v23.Model

        if Model and Model.Parent then
            if not v23.SwingOff then
                v23.SwingOff = v23.Dir * v23.RodLength
                v23.SwingPrev = v23.SwingOff
            end

            local v24 = Position - (v23.HangPrev or Position)

            v23.HangPrev = Position

            local v25 = v22 * 50

            if v25 < v24.Magnitude then
                v24 = v24.Unit * v25
            end

            local v26 = (v23.SwingOff - v23.SwingPrev) * 0.95

            v23.SwingPrev = v23.SwingOff

            local v27 = v23.SwingOff + v26 - v24 + Vector3.new(0, -180, 0) * (v22 * v22)
            local Magnitude = v27.Magnitude
            local v28 = if Magnitude < 1E-04 then Vector3.new(0, -1, 0) else v27 / Magnitude

            if v28:Dot((Vector3.new(0, -1, 0))) < 0.7071067811865476 then
                local v29 = (Vector3.new(0, -1, 0)):Cross(v28)

                v28 = if v29.Magnitude > 1E-04 then CFrame.fromAxisAngle(v29.Unit, 0.7853981633974483):VectorToWorldSpace((Vector3.new(0, -1, 0))) else Vector3.new(0, -1, 0)
            end

            v23.SwingOff = v28 * v23.RodLength
            Model:PivotTo(CFrame.new(Position) * rotFromTo(Vector3.new(0, -1, 0), v28) * v23.RestOffset)
        end
    end
end

function t1.PlayCollectRing(p26, p27) -- line: 235
    -- upvalues: RunService (copy)
    local Caught = p27.Caught

    p27.Caught = nil

    if p26:OwnerVisible(p27) then
        local t3 = {}

        for _, v30 in ipairs(Caught or {}) do
            if v30.Model and v30.Model.Parent and v30.Model.PrimaryPart then
                table.insert(t3, v30)
            elseif v30.Model then
                v30.Model:Destroy()
            end
        end

        if #t3 ~= 0 then
            local Owner = p27.Owner
            local v31 = Owner and Owner.Character
            local HumanoidRootPart = v31 and v31:FindFirstChild("HumanoidRootPart")

            if p27.SawReturn and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                local Effects, FishCollect = p26.Controllers.ThrowCinematic.Sub.Effects, p26.Controllers.ThrowCinematic.Sub.FishCollect
                local t4 = {}

                for _, v32 in ipairs(t3) do
                    local v33 = p26.Content.Item.Fish:Get(v32.Name or "", true)
                    local v34 = v33 and v33.Rarity or "Common"
                    local Rarities = p26.Config.AutoDeleteConfig.Rarities
                    local v35 = table.find(Rarities, v34) or 1
                    local v38 = (v35 - 1) / math.max(#Rarities - 1, 1)

                    table.insert(t4, {
                        done = false,
                        model = v32.Model,
                        color = Effects:RarityVFXColor(v34),
                        rank = v35,
                        scale = v32.Model:GetScale(),
                        ringScale = FishCollect:TokenScale(v32.Model, 1.3 + 0.9000000000000001 * v38),
                        from = v32.Model:GetPivot().Position,
                        phase = math.random() * 6.2832
                    })
                end

                table.sort(t4, function(p28, p29) -- line: 291
                    return p28.rank < p29.rank
                end)

                local v39 = FishCollect.MAX_FLYERS or 10

                while v39 < #t4 do
                    table.remove(t4, 1).model:Destroy()
                end

                local v40 = #t4
                local v41 = (v40 - 1) * 0.035 + 0.3 + 0.5
                local v43 = math.clamp(0.9 / v40, 0.045, 0.1)

                for v44, v45 in ipairs(t4) do
                    v45.angle = (v44 - 1) / v40 * 3.141592653589793 * 2
                    v45.gatherAt = (v44 - 1) * 0.035
                    v45.collectAt = v41 + (v44 - 1) * v43
                end

                local elapsed = os.clock()
                local n1 = 0
                local connection

                connection = RunService.RenderStepped:Connect(function() -- line: 314
                    -- upvalues: Owner (copy), FishCollect (copy), t4 (copy), v40 (copy), elapsed (copy), n1 (ref), connection (ref)
                    local v46 = Owner and Owner.Character
                    local HumanoidRootPart = v46 and v46:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                        local v47 = v46:FindFirstChild("UpperTorso") or v46:FindFirstChild("Torso")
                        local Position = if not (v47 and v47:IsA("BasePart")) then HumanoidRootPart.Position else v47.Position
                        local v48 = os.clock() - elapsed
                        local n2 = 0

                        for _, v49 in ipairs(t4) do
                            if not v49.done then
                                if v49.model.Parent then
                                    n2 += 1

                                    local v50 = v48 - v49.gatherAt

                                    if not (v50 <= 0) then
                                        local v51 = v49.angle + v48 * 2.6
                                        local v53 = math.sin(v48 * 3 + v49.phase) * 0.45
                                        local v54 = v48 - v49.collectAt

                                        if v54 <= 0 then
                                            local v56 = 1 - math.clamp((v48 - (v49.gatherAt + 0.3)) / 0.5, 0, 1)
                                            local v57 = (1 - v56 * v56 * v56) * -1.9 + 4.5
                                            local v61 = Position + Vector3.new(math.cos(v51) * v57, v53 + 0.15, math.sin(v51) * v57)
                                            local v63 = math.clamp(v50 / 0.3, 0, 1)

                                            if v63 < 1 then
                                                local from = v49.from
                                                local v64 = v63 - 1

                                                v61 = from:Lerp(v61, v64 * 2.70158 * v64 * v64 + 1 + v64 * 1.70158 * v64)
                                            end

                                            local scale = v49.scale
                                            local v65 = v49.ringScale - v49.scale
                                            local v67 = 1 - math.min(v63 * 3, 1)
                                            local v68 = scale + v65 * (1 - v67 * v67 * v67)

                                            if v49.appliedScale ~= v68 then
                                                v49.appliedScale = v68
                                                v49.model:ScaleTo(v68)
                                            end

                                            local v71 = Vector3.new(-math.sin(v51), 0, (math.cos(v51)))
                                            local v73 = math.sin(v48 * 3.4 + v49.phase) * 0.15

                                            v49.model:PivotTo(CFrame.lookAt(v61, v61 + v71) * CFrame.Angles(0, 0, v73))
                                        else
                                            local v75 = math.clamp(v54 / 0.3, 0, 1)
                                            local v76 = v75 * v75

                                            v51 += v76 * 3.2

                                            local v77 = (1 - v76) * 2.6
                                            local v78 = (v53 + 0.15) * (1 - v76)
                                            local v81 = Position + Vector3.new(math.cos(v51) * v77, v78, math.sin(v51) * v77)
                                            local v83 = math.max(v49.ringScale * (1 - v76), 0.01)

                                            if v49.appliedScale ~= v83 then
                                                v49.appliedScale = v83
                                                v49.model:ScaleTo(v83)
                                            end

                                            if v75 >= 1 then
                                                n1 += 1
                                                v49.done = true
                                                n2 -= 1
                                                v49.model:Destroy()
                                                FishCollect:Absorb(Position, v49.color, (n1 >= v40 and 1.5 or 1) * 0.7, false, HumanoidRootPart, v40 - n1 >= (FishCollect.FULL_LANDINGS or 4))
                                            else
                                                local v87 = Vector3.new(-math.sin(v51), 0, (math.cos(v51)))
                                                local v89 = math.sin(v48 * 3.4 + v49.phase) * 0.15

                                                v49.model:PivotTo(CFrame.lookAt(v81, v81 + v87) * CFrame.Angles(0, 0, v89))
                                            end
                                        end
                                    end
                                else
                                    v49.done = true
                                end
                            end
                        end

                        if n2 <= 0 then
                            connection:Disconnect()
                        end
                    else
                        connection:Disconnect()

                        for _, v90 in ipairs(t4) do
                            if v90.model.Parent then
                                v90.model:Destroy()
                            end
                        end
                    end
                end)
            else
                for _, v91 in ipairs(t3) do
                    v91.Model:Destroy()
                end
            end
        end
    else
        for _, v92 in ipairs(Caught or {}) do
            if v92.Model then
                v92.Model:Destroy()
            end
        end
    end
end

function t1.OwnerVisible(p30, p31) -- line: 394
    local Owner = p31.Owner

    if Owner then
        return p30.Controllers.Islands:SharesWorld(Owner)
    end

    return true
end

function t1.HidesCatches(p32) -- line: 403
    local v93 = p32.PlayerData:Get()
    local v94 = v93 and v93.Settings

    if type(v94) == "table" then
        return v94.HideOtherCatches == true
    end

    return false
end

function t1.HidesEffects(p33) -- line: 410
    local v95 = p33.PlayerData:Get()
    local v96 = v95 and v95.Settings

    if type(v96) == "table" then
        return v96.OthersVFX == false
    end

    return false
end

function t1.DropCaught(_, p35) -- line: 416
    for _, v97 in ipairs(p35.Caught or {}) do
        if v97.Model then
            v97.Model:Destroy()
        end
    end

    p35.Caught = nil
end

function t1.SetHidden(p36, p37, p38, p39) -- line: 425
    -- upvalues: TrailFX (copy)
    if p37.Hidden == p39 then
        return
    end

    p37.Hidden = p39
    p38.LocalTransparencyModifier = p39 and 1 or 0

    for _, descendant in ipairs(p38:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p39 and 1 or 0
        elseif (descendant:IsA("Beam") or descendant:IsA("Trail") or descendant:IsA("ParticleEmitter")) and not descendant:FindFirstAncestor(TrailFX.ROOT_NAME) then
            descendant.Enabled = not p39
        end
    end

    if p39 then
        p36:DropCaught(p37)
    else
        p37.FlightKey = nil
    end
end

function t1.UpdateTrail(p40, p41, p42, p43, p44, p45) -- line: 451
    -- upvalues: TrailFX (copy)
    local v98, v99

    if not p44 or not p42.Trail or p41.TrailDone or p40:HidesEffects() then
        if not p41.TrailFX then
            return
        end

        p41.TrailFX:Stop()
        p41.TrailFX = nil
        p41.TrailDone = true
    else
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local v101

            v101, v98 = CurrentCamera:WorldToViewportPoint(p43.Position)
            v99 = (p43.Position - CurrentCamera.CFrame.Position).Magnitude <= 400
        else
            v99 = false
            v98 = false
        end

        if v99 then
            if not p41.TrailFX then
                if not v98 then
                    return
                end

                p41.TrailFX = TrailFX.Attach(p43, p42.Trail)
                p41.TrailLast = nil

                if not p41.TrailFX then
                    p41.TrailDone = true

                    return
                end

                p41.TrailFX:Launch()
            end

            local v102 = if p41.TrailLast and p45 and p45 > 0 then (p43.Position - p41.TrailLast) / p45 else Vector3.new(0, 0, 0)

            p41.TrailLast = p43.Position
            p41.TrailFX:Step(v102, 1)
        elseif p41.TrailFX then
            p41.TrailFX:Stop()
            p41.TrailFX = nil
            p41.TrailDone = true
        end
    end
end

function t1.Render(p46, p47, p48, p49) -- line: 496
    -- upvalues: Arc (copy)
    local Replica = p47.Replica

    if Replica:IsActive() then
        local Data = Replica.Data
        local Bait = Data.Bait

        if not (Bait and Bait.Parent) then
            p46:UpdateTrail(p47, Data, Bait, false)

            return false
        end

        local Landing = Data.Landing

        if not (Landing and Data.Start) then
            return false
        end

        p46:SetHidden(p47, Bait, not p46:OwnerVisible(p47))
        p46:WatchPeerCatch(p47, Data)

        if p47.Hidden then
            if p47.TrailFX then
                p47.TrailFX:Stop()
                p47.TrailFX = nil
            end
        else
            local v103

            if Data.State == "Returning" and Data.ReturnAt then
                if not p47.SawReturn then
                    p46:PeerSplash(Landing, p46.Config.PolishConfig.C09.LiftSplash)
                end

                p47.SawReturn = true

                local v104 = Data.ReturnDuration or 1
                local ReturnTarget = p46:GetReturnTarget(p47)

                if ReturnTarget then
                    Bait.CFrame = CFrame.new(Arc.ReelFlight(Landing, ReturnTarget, Arc.BREACH_RISE, v104, p48 - Data.ReturnAt, Data.ReturnArcHeight))
                end

                v103 = false
                p46:SetFlight(p47, Bait, true, 0)
            else
                local v105 = Data.ArcDuration or 1
                local v106 = Data.FirstLanding or Landing
                local v107 = (p48 - (Data.ThrownAt or p48)) / v105

                if v107 < 1 then
                    local v108 = math.max(v107, 0)

                    Bait.CFrame = CFrame.new(Data.Start:Lerp(v106, v108) + Vector3.new(0, 4 * (Data.ArcHeight or 0) * v108 * (1 - v108), 0))
                    v103 = true
                    p46:SetFlight(p47, Bait, true, 0.6)
                else
                    if not p47.Landed then
                        p47.Landed = true
                        p46:PeerSplash(v106, p46.Config.PolishConfig.C09.LandSplash)
                    end

                    local v111 = p48 - (Data.ThrownAt or p48) - v105

                    v103 = false

                    local v112 = false

                    for _, v113 in ipairs(Data.Bounces or {}) do
                        local v114 = v113.Duration or 0.3

                        if v111 < v114 then
                            local v116 = math.max(v111 / v114, 0)

                            Bait.CFrame = CFrame.new(v106:Lerp(v113.Position, v116) + Vector3.new(0, 4 * (v113.Height or 1) * v116 * (1 - v116), 0))
                            v103 = true
                            v112 = true
                            p46:SetFlight(p47, Bait, true, 0.6)
                            break
                        end

                        v111 -= v114
                        v106 = v113.Position
                        v103 = false
                    end

                    if not v112 then
                        Bait.CFrame = CFrame.new(Landing + Vector3.new(0, math.sin(p48 * 2.2) * 0.2, 0))
                        p46:SetFlight(p47, Bait, false, 2.5)
                    end
                end
            end

            p46.Modules.Fishing.BaitVisual.Show(Bait)
            p46:UpdateTrail(p47, Data, Bait, v103, p49)

            if Data.State == "Returning" then
                if p46:HidesCatches() then
                    p46:DropCaught(p47)
                else
                    p46:UpdateCaught(p47, Data, Bait, p49)
                end
            end
        end

        return true
    end

    p46:UpdateTrail(p47, Replica.Data or {}, nil, false)

    return false
end

function t1.WatchPeerCatch(p50, p51, p52) -- line: 600
    local Caught = p52.Caught
    local v121 = if type(Caught) == "table" then #Caught else 0
    local v122 = p51.SeenCaught or 0

    if v121 <= v122 then
        return
    end

    p51.SeenCaught = v121

    local C09 = p50.Config.PolishConfig.C09

    if not p51.Hidden and not p50:HidesCatches() and not p50:HidesEffects() and C09.Enabled and p52.Landing then
        for i = v122 + 1, v121 do
            local v124 = type(Caught[i]) == "table" and p50.Content.Item.Fish.Items[Caught[i].Name]
            local v125 = v124 and v124.Rarity

            if v125 and C09.Rarities[v125] then
                p50:Pillar(p52.Landing, v125)

                return
            end
        end
    end
end

function t1.Pillar(p53, p54, p55) -- line: 623
    -- upvalues: Players (copy), TweenService (copy), v1 (copy)
    local C09 = p53.Config.PolishConfig.C09

    if Players.LocalPlayer:GetAttribute("EventPerformanceTier") == "Low" then
        return
    end

    local v126, v127

    for _, v128 in ipairs(p53.Pillars) do
        if not v128.Busy and v128.Host.Parent then
            v126 = v128
            v127 = v128
            break
        end
    end

    if not v127 then
        if #p53.Pillars >= C09.PillarMax then
            return
        end

        local Part = Instance.new("Part")

        Part.Name = "PeerCatchPillar"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.Parent = workspace

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part

        local Attachment2 = Instance.new("Attachment")

        Attachment2.Parent = Part

        local Beam = Instance.new("Beam")

        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment2
        Beam.Texture = "rbxassetid://5310883966"
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = C09.TextureLength
        Beam.TextureSpeed = C09.TextureSpeed
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.FaceCamera = true
        Beam.Transparency = v1
        Beam.Width0 = 0
        Beam.Width1 = 0
        Beam.Parent = Part
        v127 = {
            Host = Part,
            Bottom = Attachment,
            Top = Attachment2,
            Beam = Beam
        }
        v126 = v127
        table.insert(p53.Pillars, v127)
    end

    v127.Busy = true
    v127.Host.CFrame = CFrame.new(p54)
    v127.Bottom.WorldPosition = p54
    v127.Top.WorldPosition = p54 + Vector3.new(0, C09.Height, 0)
    v127.Beam.Color = ColorSequence.new(p53.Controllers.ThrowCinematic.Sub.Effects:RarityVFXColor(p55))

    local v129 = TweenInfo.new(C09.OpenTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    TweenService:Create(v127.Beam, v129, {
        Width0 = C09.Width,
        Width1 = C09.Width * C09.TopShare
    }):Play()
    task.delay(C09.OpenTime + C09.HoldTime, function() -- line: 677
        -- upvalues: C09 (copy), v126 (ref), TweenService (copy)
        local v130 = TweenInfo.new(C09.CloseTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        TweenService:Create(v126.Beam, v130, {
            Width0 = 0,
            Width1 = 0
        }):Play()
        task.delay(C09.CloseTime, function() -- line: 680
            -- upvalues: v126 (ref)
            v126.Busy = false
        end)
    end)
end

function t1.PeerSplash(p56, p57, p58) -- line: 687
    local C09 = p56.Config.PolishConfig.C09
    local CurrentCamera = workspace.CurrentCamera

    if C09.Enabled and CurrentCamera and not ((CurrentCamera.CFrame.Position - p57).Magnitude > C09.SplashRange) then
        local Map = p56.Controllers.Map
        local v131 = Map and rawget(Map, "SeaLife")

        if v131 and rawget(v131, "Folder") then
            v131:Splash(p57, p58, true)
        end
    end
end

function t1.Init(p59) -- line: 700
    -- upvalues: Exact (copy), Players (copy), RunService (copy), RodThrowVFX (copy)
    p59.Active = {}
    p59.Pillars = {}

    local Replica = p59.Controllers.Replica

    Replica.RequestData()
    Replica.OnNew("Bait", function(p60) -- line: 707
        -- upvalues: p59 (copy), Players (copy), RodThrowVFX (copy)
        if p60.Data.Owner == Players.LocalPlayer.UserId then
            return
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p60.Data.Owner)

        p59.Active[p60] = {
            Replica = p60,
            Owner = PlayerByUserId
        }

        if PlayerByUserId and p60.Data.ThrowVFX and p59.Controllers.Islands:SharesWorld(PlayerByUserId) then
            RodThrowVFX.Play(PlayerByUserId.Character, p60.Data.ThrowVFX)
        end
    end)
    RunService.RenderStepped:Connect(function(p61) -- line: 721
        -- upvalues: p59 (copy), Exact (copy)
        if not next(p59.Active) then
            return
        end

        local v132 = Exact()

        for v133, v134 in pairs(p59.Active) do
            if not p59:Render(v134, v132, p61) then
                p59:PlayCollectRing(v134)
                p59.Active[v133] = nil
            end
        end
    end)
end

return t1
