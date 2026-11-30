-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AutoDelete = require(ReplicatedStorage.Shared.Modules.Items.AutoDelete)
local AutoDeleteConfig = require(ReplicatedStorage.Shared.Config.AutoDeleteConfig)
local CatchFight = require(ReplicatedStorage.Shared.Modules.Fishing.CatchFight)
local Enchant = require(ReplicatedStorage.Shared.Modules.Items.Enchant)
local Lock = require(ReplicatedStorage.Shared.Modules.Items.Lock)
local t1 = {}
local t2 = {
    Secret = true,
    Exotic = true,
    Divine = true,
    Exclusive = true
}
local t3 = {}

for v1, v2 in ipairs(AutoDelete.MutationKeys()) do
    t3[v2] = v1
end

local function markerScore(p1, p2) -- line: 114
    -- upvalues: AutoDeleteConfig (copy), t3 (copy)
    local v3 = p1 and table.find(AutoDeleteConfig.Rarities, p1) or 0
    local v4

    if p2 then
        v4 = t3[p2]
        v4 = v4 or 0
    else
        v4 = 0
    end

    return v3 + v4
end

local CurrentCamera, v5, v6 = workspace.CurrentCamera, Vector2.zero, Vector2.zero
local n1 = 1

local function onScreen(p3, p4) -- line: 129
    -- upvalues: CurrentCamera (ref), v5 (ref), v6 (ref), n1 (ref)
    local v7 = CurrentCamera:WorldToViewportPoint(p3)

    if v7.Z < -p4 then
        return false
    end

    if v7.Z <= p4 then
        return true
    end

    local v8 = p4 * n1 / v7.Z

    if v7.X >= -v6.X - v8 and v7.X <= v5.X + v6.X + v8 and v7.Y >= -v6.Y - v8 then
        return v7.Y <= v5.Y + v6.Y + v8
    end

    return false
end

local function inView(p5, p6) -- line: 142
    -- upvalues: onScreen (copy)
    return onScreen(p6, p5.radius) or onScreen(p5.model:GetPivot().Position, p5.radius)
end

local function rotFromTo(p7, p8) -- line: 146
    local v10 = math.clamp(p7:Dot(p8), -1, 1)

    if v10 > 0.9999 then
        return CFrame.identity
    end

    if v10 < -0.9999 then
        local v11 = p7:Cross((Vector3.new(1, 0, 0)))

        if v11.Magnitude < 0.001 then
            v11 = p7:Cross((Vector3.new(0, 0, 1)))
        end

        return CFrame.fromAxisAngle(v11.Unit, 3.141592653589793)
    end

    return CFrame.fromAxisAngle(p7:Cross(p8).Unit, (math.acos(v10)))
end

local function hangsUpright(p9) -- line: 161
    return p9:GetAttribute("HangUpright") == true
end

local function computeRestOffset(p10, p11) -- line: 165
    -- upvalues: rotFromTo (copy)
    if p11:GetAttribute("HangUpright") == true then
        local Rotation = p10.CFrame.Rotation

        return CFrame.new(-Rotation:VectorToWorldSpace(p11.Position)) * Rotation
    end

    local v12 = -p11.Position

    if v12.Magnitude < 0.001 then
        v12 = Vector3.new(0, 0, 1)
    end

    local v14 = rotFromTo(p10.CFrame:VectorToWorldSpace(v12.Unit), (Vector3.new(0, -1, 0))) * p10.CFrame.Rotation

    return CFrame.new(-v14:VectorToWorldSpace(p11.Position)) * v14
end

local t4 = {
    Speed = 26,
    Ease = 3,
    Clear = 0.6,
    Spread = 1.7453292519943295,
    Rise = 3,
    Sway = 0.35,
    SwayRate = 0.8,
    Turn = 6,
    Settle = 4,
    Radius = { 4, 9 }
}

local function rareBandMiss(p12, p13) -- line: 194
    local v15 = 1 - (p12 - 0.5) / p13

    return (math.max(0.5 - v15, v15 - 0.8, 0))
end

local function sinkRareBands(p14, p15) -- line: 199
    local v18 = #p14

    for i = 1, v18 do
        if p15[i] then
            local v19 = 1 - (p14[i] - 0.5) / v18
            local v22 = nil
            local v23 = math.max(0.5 - v19, v19 - 0.8, 0)

            for j = 1, v18 do
                if not p15[j] then
                    local v24 = 1 - (p14[j] - 0.5) / v18
                    local v27 = math.max(0.5 - v24, v24 - 0.8, 0)

                    if v27 < v23 then
                        v23 = v27
                        v22 = j
                    end
                end
            end

            if v22 then
                local v28 = p14[v22]
                local v29 = p14[i]

                p14[i] = v28
                p14[v22] = v29
            end
        end
    end
end

local function bandY(p16, p17, p18, p19, p20) -- line: 221
    local v30 = (p16 - 1) / p17
    local v31 = p16 / p17
    local v32 = v30
    local v33 = v31

    if p20 then
        v32 = math.max(v30, 0.19999999999999996)
        v33 = math.min(v31, 0.5)

        if not (v32 < v33) then
            v33 = v31
            v32 = v30
        end
    end

    local v34 = 0.2 + math.random() * 0.6

    return p18 + (v32 + (v33 - v32) * v34) * math.max(p19 - p18, 0)
end

function t1.AddFish(p21, p22, p23, p24, p25, p26, p27, p28) -- line: 233
    -- upvalues: AutoDelete (copy), AutoDeleteConfig (copy), t3 (copy)
    local SpawnCtx = p21.SpawnCtx

    if not SpawnCtx then
        return false
    end

    local Fish = p21.Content.Item.Fish
    local v37 = p21.Cinematic.Sub.MutationStrike:IsDeferred(p23)
    local v38 = if v37 then nil else p23
    local v39 = if v38 then {
        Name = p22,
        Data = {
            Mutation = v38
        }
    } else p22
    local GetInstance = Fish.GetInstance
    local ok, result = pcall(GetInstance, Fish, v39)

    if not (ok and result and result.PrimaryPart) then
        return false
    end

    local v40 = Fish:Get(p22, true)
    local v41 = v40 and v40.Rarity
    local v42 = not p26 and not AutoDelete.Matches(SpawnCtx.autoDeleteFilter, v41, p23)

    if p24 ~= 1 then
        result:ScaleTo(p24)
    end

    local v43 = SpawnCtx.swimAxis * (if math.random() < 0.5 then 1 else -1)
    local v45 = math.max(result.PrimaryPart.Size.Y * 0.5 * (p21.CatchBandScale or 1), 1.25)
    local v47 = math.min(SpawnCtx.bottom.Y + 3 + v45, SpawnCtx.yHi)
    local v48 = SpawnCtx.yHi - SpawnCtx.yLo

    if v48 > 0 then
        v47 += (p27 - SpawnCtx.yLo) / v48 * (SpawnCtx.yHi - v47)
    end

    local v49 = Vector3.new(SpawnCtx.landing.X, v47, SpawnCtx.landing.Z)
    local v50 = v49 - v43 * 20

    result:PivotTo(CFrame.lookAt(v50, v50 + v43))
    p21.Modules.RigidModel.Weld(result)

    if p26 or p28 then
        result.Parent = nil
    else
        result.Parent = workspace
    end

    if v38 then
        p21.Modules.VFX.ParticleVFX.Wear(result.PrimaryPart, p21.Modules.VFX.ParticleVFX.Mutation(v38))
    end

    local BoundingBox, BoundingBox2 = result:GetBoundingBox()
    local Fish2 = p21.Fish
    local t5 = {
        caught = false,
        model = result,
        name = p22,
        mutation = p23,
        dir = v43,
        startPos = v50,
        index = p25,
        radius = (BoundingBox.Position - result:GetPivot().Position).Magnitude + BoundingBox2.Magnitude * 0.5,
        boss = p26
    }

    t5.pendingMutation = if v37 then p23 else nil
    t5.size = p24
    t5.rarity = v41
    t5.halfY = result.PrimaryPart.Size.Y * 0.5
    t5.halfZ = result.PrimaryPart.Size.Z * 0.5
    t5.primaryOffset = result:GetPivot():ToObjectSpace(result.PrimaryPart.CFrame)
    t5.showMarker = v42

    local v51 = v41 and table.find(AutoDeleteConfig.Rarities, v41) or 0
    local v52

    if p23 then
        v52 = t3[p23]
        v52 = v52 or 0
    else
        v52 = 0
    end

    t5.markerScore = v51 + v52
    t5.endPos = v49 + v43 * 20
    t5.crossStart = math.random() * 0.6
    t5.crossDuration = 1.5 + math.random() * 1.1
    t5.phase = math.random() * 6.2832
    table.insert(Fish2, t5)

    return true
end

function t1.RebuildMarkerOrder(p29) -- line: 290
    local SpawnCtx = p29.SpawnCtx

    local function v53() -- line: 292
        -- upvalues: p29 (copy), SpawnCtx (copy)
        p29.Cinematic.Sub.Spotlight:Evaluate(p29.Fish, SpawnCtx and SpawnCtx.depth or 0)
    end

    local ok, result = pcall(v53)

    if not ok then
        warn(string.format("FishSchool | Spotlight failed, depth meter left empty: %s", (tostring(result))))

        for _, v54 in ipairs(p29.Fish) do
            v54.spotlight = nil
        end
    end

    p29.MarkerOrder = {}

    for v55, v56 in ipairs(p29.Fish) do
        if v56.showMarker and v56.spotlight then
            table.insert(p29.MarkerOrder, v55)
        end
    end

    table.sort(p29.MarkerOrder, function(p30, p31) -- line: 307
        -- upvalues: p29 (copy)
        local v57 = p29.Fish[p30]
        local v58 = p29.Fish[p31]
        local Tier = v57.spotlight.Tier
        local Tier2 = v58.spotlight.Tier

        if Tier ~= Tier2 then
            return Tier2 < Tier
        end

        local v59 = if v57.special then 1e999 else v57.value or 0
        local v60 = if v58.special then 1e999 else v58.value or 0

        if v59 ~= v60 then
            return v60 < v59
        end

        if v57.markerScore == v58.markerScore then
            return p30 < p31
        end

        return v57.markerScore > v58.markerScore
    end)
end

function t1.SpawnExtra(p32, p33, p34) -- line: 325
    -- upvalues: CatchFight (copy)
    local SpawnCtx = p32.SpawnCtx

    if p32.Fish and SpawnCtx and type(p33) == "table" and type(p33.names) == "table" then
        local n2 = 0

        for v61, v62 in ipairs(p33.names) do
            local v63 = p33.mutations and p33.mutations[v61]
            local v64 = p32.Content.Item.Fish:Get(v62, true)
            local v65

            if CatchFight.IsFightRarity(v64 and v64.Rarity) then
                local yLo, yHi = SpawnCtx.yLo, SpawnCtx.yHi
                local v66 = math.max(0, 0.19999999999999996)
                local v67 = math.min(1, 0.5)

                if not (v66 < v67) then
                    v66 = 0
                    v67 = 1
                end

                local v68 = 0.2 + math.random() * 0.6

                v65 = yLo + (v66 + (v67 - v66) * v68) * math.max(yHi - yLo, 0)
            else
                v65 = SpawnCtx.yLo + math.random() * math.max(SpawnCtx.yHi - SpawnCtx.yLo, 0)
            end

            if p32:AddFish(v62, v63 or nil, p33.sizes and p33.sizes[v61] or 1, (p33.from or 0) + v61, false, v65, p34) then
                n2 += 1
            end
        end

        if n2 > 0 then
            p32:RebuildMarkerOrder()

            if not p34 then
                for i = #p32.Fish - n2 + 1, #p32.Fish do
                    p32.Cinematic.Sub.FishTag:Attach(p32.Fish[i])
                end
            end
        end

        return n2
    end

    return 0
end

function t1.Clock(p35) -- line: 352
    return p35.FrozenAt or os.clock() - (p35.FishStart or os.clock())
end

function t1.RevealExtra(p36, p37) -- line: 356
    if p36.Fish and p37.model and not p37.model.Parent then
        p37.crossStart = p36:Clock()
        p37.model.Parent = workspace

        local FishTag = p36.Cinematic.Sub.FishTag

        FishTag:Attach(p37)

        if FishTag.Revealed and p37.tag and p37.tag.Parent then
            FishTag:FadeTagIn(p37.tag)
        end

        return p37.model.PrimaryPart
    end

    return nil
end

function t1.FindByIndex(p38, p39) -- line: 370
    for _, v73 in ipairs(p38.Fish or {}) do
        if v73.index == p39 then
            return v73
        end
    end

    return nil
end

function t1.StrikePending(p40, p41, p42) -- line: 379
    if p41.caught or not p41.pendingMutation or not p41.model or not p41.model.Parent or p40.Cinematic.Sub.MutationStrike:IsDeferred(p41.pendingMutation) then
        return false
    end

    p40.Cinematic.Sub.MutationStrike:Fire(p41, nil, p42)

    return true
end

local function shuffledBands(p43) -- line: 390
    local v74 = table.create(p43)

    for i = 1, p43 do
        v74[i] = i
    end

    for i = p43, 2, -1 do
        local v75 = math.random(i)
        local v76 = v74[v75]
        local v77 = v74[i]

        v74[i] = v76
        v74[v75] = v77
    end

    return v74
end

function t1.Spawn(p44, p45) -- line: 402
    -- upvalues: CatchFight (copy), sinkRareBands (copy), shuffledBands (copy)
    p44:Despawn()
    p44.Fish = {}
    p44.FishStart = os.clock()
    p44.FrozenAt = nil
    p44.LurePoint = nil
    p44.LureAway = nil
    p44.LureMode = nil
    p44.SeatCount = 0
    p44.StarSeated = nil
    p44.LineAlerted = false

    local v78 = p44.PlayerData:Get()

    p44.CatchBandScale = (v78 and v78.Gamepasses and v78.Gamepasses["Fish Magnet"]) == true and not (v78.Settings and v78.Settings.FishMagnet == false) and 1.65 or 1

    local v79 = v78 and v78.Tutorial

    if type(v79) == "number" and v79 >= 1 and v79 < 100 then
        p44.CatchBandScale = math.max(p44.CatchBandScale, 2.2)
    end

    local v80 = v78 and v78.AutoDelete
    local landing, depth, swimAxis = p45.landing, p45.depth, p45.swimAxis

    if not (landing and depth and swimAxis) then
        return
    end

    local v81 = landing - Vector3.new(0, depth, 0)
    local v82 = v81.Y + 1
    local v83 = landing.Y - 1

    p44.SpawnCtx = {
        landing = landing,
        bottom = v81,
        yLo = v82,
        yHi = v83,
        swimAxis = swimAxis,
        autoDeleteFilter = v80,
        depth = depth
    }

    local v84 = p45.school or {}
    local v85 = #v84
    local Fish = p44.Content.Item.Fish
    local t6 = {}
    local t7 = {}

    for v86, v87 in ipairs(v84) do
        if t6[v87] == nil then
            local v88 = Fish:Get(v87, true)

            t6[v87] = v88 and v88.Rarity or false
        end

        if p45.boss == v86 then
            t7[v86] = false
        else
            t7[v86] = CatchFight.IsFightRarity(t6[v87])
        end
    end

    local v89 = shuffledBands(v85)

    sinkRareBands(v89, t7)

    for v90, v91 in ipairs(v84) do
        local v92 = p45.mutations and p45.mutations[v90] or nil
        local v93 = p45.sizes and p45.sizes[v90] or 1
        local v94 = p45.boss == v90
        local v95 = v89[v90]
        local v96 = t7[v90]
        local v97 = (v95 - 1) / v85
        local v98 = v95 / v85
        local v99 = v97
        local v100 = v98

        if v96 then
            v99 = math.max(v97, 0.19999999999999996)
            v100 = math.min(v98, 0.5)

            if not (v99 < v100) then
                v100 = v98
                v99 = v97
            end
        end

        local v101 = 0.2 + math.random() * 0.6

        p44:AddFish(v91, v92, v93, v90, v94, v82 + (v99 + (v100 - v99) * v101) * math.max(v83 - v82, 0))
    end

    local v104 = p45.specials or {}
    local FishingObjects = p44.Content.FishingObjects
    local t8 = {}
    local t9 = {}

    for v105, v106 in ipairs(v104) do
        local v107 = FishingObjects:Get(v106, true)

        t8[v105] = v107

        if v107 ~= nil then
            t9[v105] = v107.Rarity ~= nil
        else
            t9[v105] = false
        end
    end

    local v108 = shuffledBands(#v104)

    sinkRareBands(v108, t9)

    for v109, v110 in ipairs(v104) do
        local GetInstance = FishingObjects.GetInstance
        local ok, result = pcall(GetInstance, FishingObjects, v110)
        local v111 = t8[v109]
        local v112 = v111 and v111.Rarity

        if ok then
            if result then
                if not result.PrimaryPart then
                    local n3 = 0
                    local descendant

                    for _, descendant2 in ipairs(result:GetDescendants()) do
                        if descendant2:IsA("BasePart") then
                            local v113 = descendant2.Size.X * descendant2.Size.Y * descendant2.Size.Z

                            if n3 < v113 then
                                n3 = v113
                                descendant = descendant2
                            end
                        end
                    end

                    result.PrimaryPart = descendant
                end

                if result.PrimaryPart then
                    local _, BoundingBox = result:GetBoundingBox()
                    local Magnitude = BoundingBox.Magnitude
                    local v114 = if v111 and v111.Kind == "Key" then 9 else 4.5

                    if v111 and v111.Kind == "Fragment" then
                        local function v115() -- line: 495
                            -- upvalues: result (copy), Magnitude (copy)
                            result:ScaleTo(7.5 / Magnitude)
                        end

                        pcall(v115)
                    elseif v114 < Magnitude then
                        local function v116() -- line: 499
                            -- upvalues: result (copy), Magnitude (copy), v114 (copy)
                            result:ScaleTo(v114 / Magnitude)
                        end

                        pcall(v116)
                    end

                    local PrimaryPart = result.PrimaryPart
                    local BoundingBox2, BoundingBox3 = result:GetBoundingBox()
                    local v117 = PrimaryPart.CFrame:PointToObjectSpace(BoundingBox2.Position)
                    local v118 = (BoundingBox2.Position - result:GetPivot().Position).Magnitude + BoundingBox3.Magnitude * 0.5
                    local v119 = BoundingBox3 * 0.5 * 1.2 + Vector3.new(0.35, 0.35, 0.35)

                    if not PrimaryPart:FindFirstChild("BaitAttachment") then
                        local Attachment = Instance.new("Attachment")

                        Attachment.Name = "BaitAttachment"
                        Attachment.Position = Vector3.new(0, PrimaryPart.Size.Y * 0.5, 0)
                        Attachment.Parent = PrimaryPart
                    end

                    local v121 = swimAxis * (if math.random() < 0.5 then 1 else -1)
                    local v122 = v108[v109]
                    local v123 = #v104
                    local v124 = t9[v109]
                    local v125 = (v122 - 1) / v123
                    local v126 = v122 / v123
                    local v127 = v125
                    local v128 = v126

                    if v124 then
                        v127 = math.max(v125, 0.19999999999999996)
                        v128 = math.min(v126, 0.5)

                        if not (v127 < v128) then
                            v128 = v126
                            v127 = v125
                        end
                    end

                    local v129 = 0.2 + math.random() * 0.6
                    local v132 = v82 + (v127 + (v128 - v127) * v129) * math.max(v83 - v82, 0)
                    local v133 = Vector3.new(landing.X, v132, landing.Z)
                    local v134 = v133 - v121 * 20

                    result:PivotTo(CFrame.lookAt(v134, v134 + v121))
                    p44.Modules.RigidModel.Weld(result)
                    result.Parent = workspace
                    table.insert(p44.Fish, {
                        mutation = nil,
                        special = true,
                        size = 1,
                        markerScore = 1000,
                        caught = false,
                        model = result,
                        name = v110,
                        dir = v121,
                        startPos = v134,
                        index = #v84 + v109,
                        radius = v118,
                        primaryOffset = result:GetPivot():ToObjectSpace(PrimaryPart.CFrame),
                        catchOffset = v117,
                        catchHalf = v119,
                        findRarity = v112,
                        showMarker = v112 ~= nil,
                        endPos = v133 + v121 * 20,
                        crossStart = math.random() * 0.6,
                        crossDuration = (1.5 + math.random() * 1.1) * 1.6,
                        phase = math.random() * 6.2832
                    })
                end
            end
        else
            warn(string.format("FishSchool | special find failed to build: %s", (tostring(v110))))
        end
    end

    p44:RebuildMarkerOrder()
    p44.Cinematic.Sub.FishTag:Build(p44.Fish)
end

function t1.Update(p46, p47, p48, p49) -- line: 553
    -- upvalues: CatchFight (copy), t2 (copy), CurrentCamera (ref), v5 (ref), v6 (ref), n1 (ref), onScreen (copy), rotFromTo (copy)
    if p46.Fish then
        if p46:Dormant() then
            return
        end

        CurrentCamera = workspace.CurrentCamera
        v5 = CurrentCamera.ViewportSize
        v6 = v5 * 0.18

        local v135 = v5.Y * 0.5
        local FishStart = CurrentCamera.FieldOfView

        n1 = v135 / math.tan(math.rad(FishStart) * 0.5)

        local v137 = p49 or Vector3.new(0, 1, 0)

        p46.Cinematic.Sub.MutationStrike:Check(p46.Fish, p48.Y)
        v135 = p46:ViewBandY()

        local v138 = p46:SteerTarget()
        local v136 = os.clock() - (p46.FishStart or os.clock())
        local v139 = math.clamp(p47, 1E-04, 0.03333333333333333)

        for _, v140 in ipairs(p46.Fish) do
            if v140.model.Parent then
                if v140.caught then
                    local v141 = p48 - (v140.hangPrev or p48)

                    v140.hangPrev = p48

                    local v142 = v139 * 50

                    if v142 < v141.Magnitude then
                        v141 = v141.Unit * v142
                    end

                    v142 = (v140.swingOff - v140.swingPrev) * 0.95
                    v140.swingPrev = v140.swingOff

                    local v143 = v140.seatDir or Vector3.new(0, -1, 0)
                    local v144, v145

                    if v140.seatSwayAxis then
                        v144 = v140.seatSwayAxis
                        v145 = v136 * 0.35 * 6.2832 + (v140.phase or 0)
                        v143 = (v143 + v144 * (math.sin(v145) * 0.05235987755982989)).Unit
                    end

                    local v146 = v140.swingOff + v142 - v141 + v143 * 180 * (v139 * v139)

                    v143 = v146.Magnitude
                    v142 = if v143 < 1E-04 then Vector3.new(0, -1, 0) else v146 / v143

                    if v142:Dot((Vector3.new(0, -1, 0))) < 0.7071067811865476 then
                        v146 = (Vector3.new(0, -1, 0)):Cross(v142)
                        v142 = if v146.Magnitude > 1E-04 then CFrame.fromAxisAngle(v146.Unit, 0.7853981633974483):VectorToWorldSpace((Vector3.new(0, -1, 0))) else Vector3.new(0, -1, 0)
                    end

                    v140.swingOff = v142 * v140.rodLength

                    local v148 = (v140.renderDir or v142):Lerp(v142, 1 - math.exp(v139 * -9))

                    if not (v148.Magnitude < 1E-04) then
                        v142 = v148.Unit
                    end

                    v140.renderDir = v142
                    v148 = rotFromTo(Vector3.new(0, -1, 0), v142)

                    if v140.showcaseOrient and (v140.showcaseBlend or 0) > 0 then
                        local identity = v140.showcaseOrient

                        v145 = v140.showcaseBlend
                        v148 = v148:Lerp(identity, (math.clamp(v145, 0, 1)))
                    end

                    v143 = (1 - math.clamp(v140.showcaseBlend or 0, 0, 1)) * (1 - math.clamp(v140.showcaseCalm or 0, 0, 1))

                    if v143 > 0 then
                        v148 *= p46:Struggle(v140, v136, v143)
                    end

                    v143 = CFrame.new(p48 + v137 * (v140.seatLine or 0)) * v148 * v140.restOffset

                    if v140.hookPose and v140.hookAt then
                        v142 = (v136 - v140.hookAt) / 0.28

                        if v142 < 1 then
                            v142 = 1 - (1 - math.max(v142, 0)) ^ 3
                            v143 = v140.hookPose:Lerp(v143, v142)
                        else
                            v140.hookPose = nil
                        end
                    end

                    if v140.showcaseSpin then
                        v143 *= v140.showcaseSpin
                    end

                    if v140.hookPose or v140.showcaseOrient or v140.boss or v140.special or t2[v140.rarity] then
                        v140.model:PivotTo(v143)
                    else
                        v144 = v143.Position

                        if onScreen(v144, v140.radius) or onScreen(v140.model:GetPivot().Position, v140.radius) then
                            v140.model:PivotTo(v143)
                        end
                    end
                elseif v140.fighting then
                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                    v140.fightStart = v140.fightStart or v136
                    v140.fightPose = v140.fightPose or v140.model:GetPivot()

                    local v151 = v136 - v140.fightStart

                    if v140.restOffset then
                        local v152 = v151 * 1.8 + (v140.phase or 0)
                        local v153 = v140.dir:Cross((Vector3.new(0, 1, 0)))
                        local v154 = if v140.upright then Vector3.new(0, -1, 0) + v140.dir * (math.cos(v152) * 0.22) + v153 * (math.sin(v152) * 0.22 * 0.75) else v140.dir * math.cos(v152) + v153 * (math.sin(v152) * 0.75) - Vector3.new(0, 0.4, 0)

                        v154 = if v154.Magnitude < 1E-04 then Vector3.new(0, -1, 0) else v154.Unit

                        local v155 = v140.renderDir or v154

                        v155 = v155:Lerp(v154, 1 - math.exp(v139 * -7))

                        if not (v155.Magnitude < 1E-04) then
                            v154 = v155.Unit
                        end

                        v140.renderDir = v154
                        v154 = CFrame.new(p48) * rotFromTo(Vector3.new(0, -1, 0), v140.renderDir) * v140.restOffset

                        local v158 = math.clamp(v151 / 0.35, 0, 1)

                        if v158 < 1 then
                            v140.model:PivotTo(v140.fightPose:Lerp(v154, v158 * v158 * (3 - v158 * 2)))
                        else
                            v140.model:PivotTo(v154)
                        end
                    else
                        local v162 = (v140.fightAnchor or v140.model:GetPivot().Position) + Vector3.new(0, math.sin(v136 * 11 + v140.phase) * 0.45, 0)
                        local v159 = math.sin(v136 * 11 * 1.7 + v140.phase) * 0.22
                        local v164 = math.sin(v136 * 11 * 1.3 + v140.phase) * 0.35

                        v140.model:PivotTo(CFrame.lookAt(v162, v162 + v140.dir) * CFrame.Angles(0, v159, v164))
                    end
                elseif v140.fleeing then
                    p46:StepFlee(v140, v136)
                elseif v140.clamped and v140.clampRel then
                    local v165 = v136 * 0.45 * 6.2832 + (v140.phase or 0)
                    local v166 = CFrame.Angles(math.sin(v165 * 0.7) * 0.04363323129985824, math.sin(v165) * 0.08726646259971647, math.sin(v165 * 1.3) * 0.05235987755982989)

                    v165 = CFrame.new(p48) * v166 * v140.clampRel

                    if v140.primaryOffset then
                        v140.catchCFrame = v165 * v140.primaryOffset
                    else
                        v140.catchCFrame = nil
                    end

                    v140.model:PivotTo(v165)
                else
                    local v170 = p46.LurePoint

                    if v170 then
                        v170 = v140.special

                        if v170 then
                            if not v135 or v140 == v138 then
                                v170 = p46.FrozenAt or v136

                                local v196 = math.max(v170 - v140.crossStart, 0) / v140.crossDuration
                                local v197 = v196 % 2
                                local v195 = 1 - math.abs(1 - v197)
                                local v199 = v195 * 4 * (1 - v195)

                                v195 = v195 * v195 * (3 - v195 * 2)

                                local v198 = v140.startPos:Lerp(v140.endPos, v195)

                                v195 = v140.noticeAlpha or 0

                                local v200 = v170 * 2.4 + (v140.phase or 0)
                                local v201 = math.sin(v200) * 0.25
                                local Y = v170 * 7.5 + (v140.phase or 0)

                                v198 += Vector3.new(0, v201 + math.sin(Y) * (0.2 * v195), 0)

                                local identity, v203

                                if v197 > 0.9 and v197 < 1.1 then
                                    v203 = (v197 - 0.9) / 0.2
                                    identity = 3.141592653589793 * (v203 * v203 * (3 - 2 * v203))
                                elseif v197 >= 1.1 and v197 <= 1.9 then
                                    identity = 3.141592653589793
                                elseif v197 > 1.9 then
                                    v203 = (v197 - 1.9) / 0.2
                                    identity = 3.141592653589793 * (1 + v203 * v203 * (3 - 2 * v203))
                                elseif v197 < 0.1 and v196 >= 2 then
                                    v203 = (v197 + 0.1) / 0.2
                                    identity = 3.141592653589793 * (1 + v203 * v203 * (3 - 2 * v203))
                                else
                                    identity = 0
                                end

                                local v202 = v170 * 3.1 + (v140.phase or 0)

                                v197 = math.sin(v202) * 0.08
                                v196 = CFrame.lookAt(v198, v198 + v140.dir) * CFrame.Angles(0, identity, 0)

                                if v140.primaryOffset then
                                    v140.catchCFrame = v196 * v140.primaryOffset
                                else
                                    v140.catchCFrame = nil
                                end

                                identity = CFrame.identity
                                v203 = v140.special

                                if not v203 then
                                    v203 = v196:PointToObjectSpace(p48)
                                    v201 = math.abs(v203.Y)

                                    local v204 = (v140.halfY or 0) + 3

                                    if v201 < v204 then
                                        v204 = v203.X

                                        if math.abs(v204) < 10 then
                                            v204 = v203.Z
                                            v202 = math.abs(v204) < (v140.halfZ or 0) + 10
                                        else
                                            v202 = false
                                        end
                                    else
                                        v202 = false
                                    end

                                    v200 = if v202 then 1 else 0
                                    v204 = v200 - v195

                                    local v205 = v139 * -6

                                    v195 += v204 * (1 - math.exp(v205))
                                    v140.noticeAlpha = v195

                                    if v195 > 0.5 and not v140.rareNoticed and CatchFight.IsFightRarity(v140.rarity) then
                                        v140.rareNoticed = true
                                        p46.Cinematic.Sub.Effects:PlayPitched("Growth", 0.35, 0.65)
                                        p46.Cinematic:BaitTug((Vector3.new(0, -3, 0)))
                                        p46.Cinematic.Sub.ThrowCamera:Dolly(0.06)
                                    end

                                    if v195 > 0.01 then
                                        v201 = v203.X * v203.X + v203.Z * v203.Z
                                        v202 = math.sqrt(v201)

                                        if v202 > 0.001 then
                                            v200 = -v203.X
                                            Y = -v203.Z
                                            v204 = math.atan2(v200, Y)
                                            v201 = math.clamp(v204, -0.4537856055185257, 0.4537856055185257)
                                        else
                                            v201 = 0
                                        end

                                        Y = v203.Y
                                        v205 = math.max(v202, 1)
                                        v200 = math.atan2(Y, v205)
                                        v204 = math.clamp(v200, -0.2617993877991494, 0.2617993877991494)
                                        identity = CFrame.Angles(v204 * v195, v201 * v195, 0)
                                    end

                                    v201 = v140.flickAt

                                    if v201 then
                                        v203 = v170 - v140.flickAt

                                        if v203 < 0.3 then
                                            v201 = CFrame.Angles
                                            identity *= v201(0, math.sin(v203 * 42) * 0.22 * (1 - v203 / 0.3), 0)
                                        else
                                            v140.flickAt = nil
                                        end
                                    end
                                end

                                if v140 == v138 then
                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                    v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                    v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                else
                                    v203 = v140.boss

                                    if v203 then
                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                        v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                        v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                    else
                                        v203 = v140.feed

                                        if v203 then
                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                            v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                            v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                        else
                                            v203 = v140.lavaDrop

                                            if v203 then
                                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                                v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                            else
                                                v203 = v140.curse

                                                if v203 then
                                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                    v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                                    v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                                else
                                                    v203 = v140.turn

                                                    if v203 then
                                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                        v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                                        v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                                    else
                                                        v203 = v140.reveal

                                                        if v203 or onScreen(v198, v140.radius) or onScreen(v140.model:GetPivot().Position, v140.radius) then
                                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                            v203 = if v140.special then 0 else p46:Wiggle(v140, v170, v199, v195)
                                                            v140.model:PivotTo(v196 * identity * CFrame.Angles(0, v203, v197))
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                local v183 = v140.model:GetPivot().Position.Y - v135

                                v170 = math.abs(v183)

                                if not (v170 > 40) then
                                    v170 = p46.FrozenAt or v136
                                    v183 = math.max(v170 - v140.crossStart, 0) / v140.crossDuration

                                    local v185 = v183 % 2
                                    local v184 = 1 - math.abs(1 - v185)
                                    local v187 = v184 * 4 * (1 - v184)

                                    v184 = v184 * v184 * (3 - v184 * 2)

                                    local v186 = v140.startPos:Lerp(v140.endPos, v184)

                                    v184 = v140.noticeAlpha or 0

                                    local v188 = v170 * 2.4 + (v140.phase or 0)
                                    local v189 = math.sin(v188) * 0.25
                                    local Y = v170 * 7.5 + (v140.phase or 0)

                                    v186 += Vector3.new(0, v189 + math.sin(Y) * (0.2 * v184), 0)

                                    local identity, v191

                                    if v185 > 0.9 and v185 < 1.1 then
                                        v191 = (v185 - 0.9) / 0.2
                                        identity = 3.141592653589793 * (v191 * v191 * (3 - 2 * v191))
                                    elseif v185 >= 1.1 and v185 <= 1.9 then
                                        identity = 3.141592653589793
                                    elseif v185 > 1.9 then
                                        v191 = (v185 - 1.9) / 0.2
                                        identity = 3.141592653589793 * (1 + v191 * v191 * (3 - 2 * v191))
                                    elseif v185 < 0.1 and v183 >= 2 then
                                        v191 = (v185 + 0.1) / 0.2
                                        identity = 3.141592653589793 * (1 + v191 * v191 * (3 - 2 * v191))
                                    else
                                        identity = 0
                                    end

                                    local v190 = v170 * 3.1 + (v140.phase or 0)

                                    v185 = math.sin(v190) * 0.08
                                    v183 = CFrame.lookAt(v186, v186 + v140.dir) * CFrame.Angles(0, identity, 0)

                                    if v140.primaryOffset then
                                        v140.catchCFrame = v183 * v140.primaryOffset
                                    else
                                        v140.catchCFrame = nil
                                    end

                                    identity = CFrame.identity
                                    v191 = v140.special

                                    if not v191 then
                                        v191 = v183:PointToObjectSpace(p48)
                                        v189 = math.abs(v191.Y)

                                        local v192 = (v140.halfY or 0) + 3

                                        if v189 < v192 then
                                            v192 = v191.X

                                            if math.abs(v192) < 10 then
                                                v192 = v191.Z
                                                v190 = math.abs(v192) < (v140.halfZ or 0) + 10
                                            else
                                                v190 = false
                                            end
                                        else
                                            v190 = false
                                        end

                                        v188 = if v190 then 1 else 0
                                        v192 = v188 - v184

                                        local v193 = v139 * -6

                                        v184 += v192 * (1 - math.exp(v193))
                                        v140.noticeAlpha = v184

                                        if v184 > 0.5 and not v140.rareNoticed and CatchFight.IsFightRarity(v140.rarity) then
                                            v140.rareNoticed = true
                                            p46.Cinematic.Sub.Effects:PlayPitched("Growth", 0.35, 0.65)
                                            p46.Cinematic:BaitTug((Vector3.new(0, -3, 0)))
                                            p46.Cinematic.Sub.ThrowCamera:Dolly(0.06)
                                        end

                                        if v184 > 0.01 then
                                            v189 = v191.X * v191.X + v191.Z * v191.Z
                                            v190 = math.sqrt(v189)

                                            if v190 > 0.001 then
                                                v188 = -v191.X
                                                Y = -v191.Z
                                                v192 = math.atan2(v188, Y)
                                                v189 = math.clamp(v192, -0.4537856055185257, 0.4537856055185257)
                                            else
                                                v189 = 0
                                            end

                                            Y = v191.Y
                                            v193 = math.max(v190, 1)
                                            v188 = math.atan2(Y, v193)
                                            v192 = math.clamp(v188, -0.2617993877991494, 0.2617993877991494)
                                            identity = CFrame.Angles(v192 * v184, v189 * v184, 0)
                                        end

                                        v189 = v140.flickAt

                                        if v189 then
                                            v191 = v170 - v140.flickAt

                                            if v191 < 0.3 then
                                                v189 = CFrame.Angles
                                                identity *= v189(0, math.sin(v191 * 42) * 0.22 * (1 - v191 / 0.3), 0)
                                            else
                                                v140.flickAt = nil
                                            end
                                        end
                                    end

                                    if v140 == v138 then
                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                        v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                        v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                    else
                                        v191 = v140.boss

                                        if v191 then
                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                            v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                            v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                        else
                                            v191 = v140.feed

                                            if v191 then
                                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                                v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                            else
                                                v191 = v140.lavaDrop

                                                if v191 then
                                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                    v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                                    v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                                else
                                                    v191 = v140.curse

                                                    if v191 then
                                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                        v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                                        v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                                    else
                                                        v191 = v140.turn

                                                        if v191 then
                                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                            v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                                            v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                                        else
                                                            v191 = v140.reveal

                                                            if v191 or onScreen(v186, v140.radius) or onScreen(v140.model:GetPivot().Position, v140.radius) then
                                                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                                v191 = if v140.special then 0 else p46:Wiggle(v140, v170, v187, v184)
                                                                v140.model:PivotTo(v183 * identity * CFrame.Angles(0, v191, v185))
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                            p46:StepLure(v140, v136, v139)
                        end
                    elseif not v135 or v140 == v138 then
                        v170 = p46.FrozenAt or v136

                        local v232 = math.max(v170 - v140.crossStart, 0) / v140.crossDuration
                        local v233 = v232 % 2
                        local v231 = 1 - math.abs(1 - v233)
                        local v235 = v231 * 4 * (1 - v231)

                        v231 = v231 * v231 * (3 - v231 * 2)

                        local v234 = v140.startPos:Lerp(v140.endPos, v231)

                        v231 = v140.noticeAlpha or 0

                        local v236 = v170 * 2.4 + (v140.phase or 0)
                        local v237 = math.sin(v236) * 0.25
                        local Y = v170 * 7.5 + (v140.phase or 0)

                        v234 += Vector3.new(0, v237 + math.sin(Y) * (0.2 * v231), 0)

                        local identity, v239

                        if v233 > 0.9 and v233 < 1.1 then
                            v239 = (v233 - 0.9) / 0.2
                            identity = 3.141592653589793 * (v239 * v239 * (3 - 2 * v239))
                        elseif v233 >= 1.1 and v233 <= 1.9 then
                            identity = 3.141592653589793
                        elseif v233 > 1.9 then
                            v239 = (v233 - 1.9) / 0.2
                            identity = 3.141592653589793 * (1 + v239 * v239 * (3 - 2 * v239))
                        elseif v233 < 0.1 and v232 >= 2 then
                            v239 = (v233 + 0.1) / 0.2
                            identity = 3.141592653589793 * (1 + v239 * v239 * (3 - 2 * v239))
                        else
                            identity = 0
                        end

                        local v238 = v170 * 3.1 + (v140.phase or 0)

                        v233 = math.sin(v238) * 0.08
                        v232 = CFrame.lookAt(v234, v234 + v140.dir) * CFrame.Angles(0, identity, 0)

                        if v140.primaryOffset then
                            v140.catchCFrame = v232 * v140.primaryOffset
                        else
                            v140.catchCFrame = nil
                        end

                        identity = CFrame.identity
                        v239 = v140.special

                        if not v239 then
                            v239 = v232:PointToObjectSpace(p48)
                            v237 = math.abs(v239.Y)

                            local v240 = (v140.halfY or 0) + 3

                            if v237 < v240 then
                                v240 = v239.X

                                if math.abs(v240) < 10 then
                                    v240 = v239.Z
                                    v238 = math.abs(v240) < (v140.halfZ or 0) + 10
                                else
                                    v238 = false
                                end
                            else
                                v238 = false
                            end

                            v236 = if v238 then 1 else 0
                            v240 = v236 - v231

                            local v241 = v139 * -6

                            v231 += v240 * (1 - math.exp(v241))
                            v140.noticeAlpha = v231

                            if v231 > 0.5 and not v140.rareNoticed and CatchFight.IsFightRarity(v140.rarity) then
                                v140.rareNoticed = true
                                p46.Cinematic.Sub.Effects:PlayPitched("Growth", 0.35, 0.65)
                                p46.Cinematic:BaitTug((Vector3.new(0, -3, 0)))
                                p46.Cinematic.Sub.ThrowCamera:Dolly(0.06)
                            end

                            if v231 > 0.01 then
                                v237 = v239.X * v239.X + v239.Z * v239.Z
                                v238 = math.sqrt(v237)

                                if v238 > 0.001 then
                                    v236 = -v239.X
                                    Y = -v239.Z
                                    v240 = math.atan2(v236, Y)
                                    v237 = math.clamp(v240, -0.4537856055185257, 0.4537856055185257)
                                else
                                    v237 = 0
                                end

                                Y = v239.Y
                                v241 = math.max(v238, 1)
                                v236 = math.atan2(Y, v241)
                                v240 = math.clamp(v236, -0.2617993877991494, 0.2617993877991494)
                                identity = CFrame.Angles(v240 * v231, v237 * v231, 0)
                            end

                            v237 = v140.flickAt

                            if v237 then
                                v239 = v170 - v140.flickAt

                                if v239 < 0.3 then
                                    v237 = CFrame.Angles
                                    identity *= v237(0, math.sin(v239 * 42) * 0.22 * (1 - v239 / 0.3), 0)
                                else
                                    v140.flickAt = nil
                                end
                            end
                        end

                        if v140 == v138 then
                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                            v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                            v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                        else
                            v239 = v140.boss

                            if v239 then
                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                            else
                                v239 = v140.feed

                                if v239 then
                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                    v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                    v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                                else
                                    v239 = v140.lavaDrop

                                    if v239 then
                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                        v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                        v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                                    else
                                        v239 = v140.curse

                                        if v239 then
                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                            v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                            v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                                        else
                                            v239 = v140.turn

                                            if v239 then
                                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                                v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                                            else
                                                v239 = v140.reveal

                                                if v239 or onScreen(v234, v140.radius) or onScreen(v140.model:GetPivot().Position, v140.radius) then
                                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                    v239 = if v140.special then 0 else p46:Wiggle(v140, v170, v235, v231)
                                                    v140.model:PivotTo(v232 * identity * CFrame.Angles(0, v239, v233))
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    else
                        local v219 = v140.model:GetPivot().Position.Y - v135

                        v170 = math.abs(v219)

                        if not (v170 > 40) then
                            v170 = p46.FrozenAt or v136
                            v219 = math.max(v170 - v140.crossStart, 0) / v140.crossDuration

                            local v221 = v219 % 2
                            local v220 = 1 - math.abs(1 - v221)
                            local v223 = v220 * 4 * (1 - v220)

                            v220 = v220 * v220 * (3 - v220 * 2)

                            local v222 = v140.startPos:Lerp(v140.endPos, v220)

                            v220 = v140.noticeAlpha or 0

                            local v224 = v170 * 2.4 + (v140.phase or 0)
                            local v225 = math.sin(v224) * 0.25
                            local Y = v170 * 7.5 + (v140.phase or 0)

                            v222 += Vector3.new(0, v225 + math.sin(Y) * (0.2 * v220), 0)

                            local identity, v227

                            if v221 > 0.9 and v221 < 1.1 then
                                v227 = (v221 - 0.9) / 0.2
                                identity = 3.141592653589793 * (v227 * v227 * (3 - 2 * v227))
                            elseif v221 >= 1.1 and v221 <= 1.9 then
                                identity = 3.141592653589793
                            elseif v221 > 1.9 then
                                v227 = (v221 - 1.9) / 0.2
                                identity = 3.141592653589793 * (1 + v227 * v227 * (3 - 2 * v227))
                            elseif v221 < 0.1 and v219 >= 2 then
                                v227 = (v221 + 0.1) / 0.2
                                identity = 3.141592653589793 * (1 + v227 * v227 * (3 - 2 * v227))
                            else
                                identity = 0
                            end

                            local v226 = v170 * 3.1 + (v140.phase or 0)

                            v221 = math.sin(v226) * 0.08
                            v219 = CFrame.lookAt(v222, v222 + v140.dir) * CFrame.Angles(0, identity, 0)

                            if v140.primaryOffset then
                                v140.catchCFrame = v219 * v140.primaryOffset
                            else
                                v140.catchCFrame = nil
                            end

                            identity = CFrame.identity
                            v227 = v140.special

                            if not v227 then
                                v227 = v219:PointToObjectSpace(p48)
                                v225 = math.abs(v227.Y)

                                local v228 = (v140.halfY or 0) + 3

                                if v225 < v228 then
                                    v228 = v227.X

                                    if math.abs(v228) < 10 then
                                        v228 = v227.Z
                                        v226 = math.abs(v228) < (v140.halfZ or 0) + 10
                                    else
                                        v226 = false
                                    end
                                else
                                    v226 = false
                                end

                                v224 = if v226 then 1 else 0
                                v228 = v224 - v220

                                local v229 = v139 * -6

                                v220 += v228 * (1 - math.exp(v229))
                                v140.noticeAlpha = v220

                                if v220 > 0.5 and not v140.rareNoticed and CatchFight.IsFightRarity(v140.rarity) then
                                    v140.rareNoticed = true
                                    p46.Cinematic.Sub.Effects:PlayPitched("Growth", 0.35, 0.65)
                                    p46.Cinematic:BaitTug((Vector3.new(0, -3, 0)))
                                    p46.Cinematic.Sub.ThrowCamera:Dolly(0.06)
                                end

                                if v220 > 0.01 then
                                    v225 = v227.X * v227.X + v227.Z * v227.Z
                                    v226 = math.sqrt(v225)

                                    if v226 > 0.001 then
                                        v224 = -v227.X
                                        Y = -v227.Z
                                        v228 = math.atan2(v224, Y)
                                        v225 = math.clamp(v228, -0.4537856055185257, 0.4537856055185257)
                                    else
                                        v225 = 0
                                    end

                                    Y = v227.Y
                                    v229 = math.max(v226, 1)
                                    v224 = math.atan2(Y, v229)
                                    v228 = math.clamp(v224, -0.2617993877991494, 0.2617993877991494)
                                    identity = CFrame.Angles(v228 * v220, v225 * v220, 0)
                                end

                                v225 = v140.flickAt

                                if v225 then
                                    v227 = v170 - v140.flickAt

                                    if v227 < 0.3 then
                                        v225 = CFrame.Angles
                                        identity *= v225(0, math.sin(v227 * 42) * 0.22 * (1 - v227 / 0.3), 0)
                                    else
                                        v140.flickAt = nil
                                    end
                                end
                            end

                            if v140 == v138 then
                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                            else
                                v227 = v140.boss

                                if v227 then
                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                    v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                    v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                else
                                    v227 = v140.feed

                                    if v227 then
                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                        v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                        v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                    else
                                        v227 = v140.lavaDrop

                                        if v227 then
                                            p46.Cinematic.Sub.FishTag:Refresh(v140)
                                            v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                            v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                        else
                                            v227 = v140.curse

                                            if v227 then
                                                p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                                v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                            else
                                                v227 = v140.turn

                                                if v227 then
                                                    p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                    v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                                    v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                                else
                                                    v227 = v140.reveal

                                                    if v227 or onScreen(v222, v140.radius) or onScreen(v140.model:GetPivot().Position, v140.radius) then
                                                        p46.Cinematic.Sub.FishTag:Refresh(v140)
                                                        v227 = if v140.special then 0 else p46:Wiggle(v140, v170, v223, v220)
                                                        v140.model:PivotTo(v219 * identity * CFrame.Angles(0, v227, v221))
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        p46.Cinematic.Sub.ToxicFeed:Step(p46.Fish)
    end
end

function t1.Dormant(p50) -- line: 739
    local Cinematic, SpawnCtx = p50.Cinematic, p50.SpawnCtx
    local CurrentCamera = workspace.CurrentCamera

    if SpawnCtx and CurrentCamera and (Cinematic.ArcStart or Cinematic.BounceStart) then
        return ((CurrentCamera.CFrame.Position - SpawnCtx.landing) * Vector3.new(1, 0, 1)).Magnitude > 400
    end

    return false
end

function t1.ViewBandY(p51) -- line: 750
    local Cinematic = p51.Cinematic

    if Cinematic.ShowcaseHold or Cinematic.HoldStart or not Cinematic.PullStart and not Cinematic.DiveStart then
        return nil
    end

    local CurrentCamera = workspace.CurrentCamera

    return CurrentCamera and CurrentCamera.CFrame.Position.Y
end

function t1.SteerTarget(p52) -- line: 759
    local v243 = p52.Controllers and p52.Controllers.Fishing
    local v244 = v243 and rawget(v243, "AutoFishing")

    return v244 and rawget(v244, "Target")
end

function t1.Wiggle(_, p54, p55, p56, p57) -- line: 765
    local v247 = math.sqrt((math.clamp((p54.halfZ or 1.5) / 1.5, 1, 4)))
    local v248 = (p56 * 0.65 + 0.35) * (p57 * 0.6 + 1)

    return math.sin(p55 * (2.2 / v247) * 6.2832 + (p54.phase or 0) * 1.7) * (0.10471975511965978 / v247) * v248
end

function t1.Freeze(p58) -- line: 771
    local elapsed, v250

    if p58.Fish and not p58.FrozenAt then
        elapsed = os.clock()
        v250 = p58.FishStart or os.clock()
        p58.FrozenAt = elapsed - v250
    end
end

function t1.ApplyMutation(p59, p60, p61, p62) -- line: 778
    -- upvalues: AutoDeleteConfig (copy), t3 (copy)
    for _, v251 in ipairs(p59.Fish or {}) do
        if v251.index == p60 then
            if v251.caught
                or v251.special
                or v251.boss
                or v251.mutation
                or not v251.model
                or not v251.model.Parent then
                return false
            end

            v251.mutation = p61

            local rarity = v251.rarity

            v251.markerScore = (rarity and table.find(AutoDeleteConfig.Rarities, rarity) or 0) + (p61 and t3[p61] or 0)
            v251.value = nil
            v251.pendingMutation = p61
            v251.bypassRoom = nil

            if p62 ~= false and not p59.Cinematic.Sub.MutationStrike:IsDeferred(p61) then
                p59.Cinematic.Sub.MutationStrike:Fire(v251)
            end

            p59:RebuildMarkerOrder()

            return true
        end
    end

    return false
end

function t1.Struggle(p63, p64, p65, p66) -- line: 799
    if not p64.flurryAt then
        p64.flurryAt = p65 + 0.15
    end

    if p64.flurryAt <= p65 then
        p64.flurryStart = p65
        p64.flurryAt = p65 + 1.2 + math.random() * 1.8
        p63.Cinematic:BaitTug(Vector3.new(0, -1, 0) * (3 / math.sqrt((math.max(p63.Cinematic:CaughtFishCount(), 1)))))
    end

    local v255 = math.clamp((p64.rodLength or 2.5) / 2.5, 1, 2.5)
    local v256 = p64.phase or 0
    local v258 = math.sin(p65 * 0.8 * 6.2832 + v256) * 0.05235987755982989

    if p64.flurryStart then
        local v259 = p65 - p64.flurryStart

        if v259 < 0.45 then
            v258 += math.sin(v259 * (5.5 / v255) * 6.2832 + v256) * (0.17453292519943295 / v255) * (1 - v259 / 0.45)
        else
            p64.flurryStart = nil
        end
    end

    local v261 = v258 * p66

    return CFrame.Angles(v261, 0, v261 * 0.6)
end

function t1.Seat(p67, p68) -- line: 823
    -- upvalues: CatchFight (copy)
    local v262

    if not CatchFight.IsFightRarity(p68.rarity) or p67.StarSeated then
        p67.SeatCount = (p67.SeatCount or 0) + 1
        v262 = if p67.StarSeated then p67.SeatCount else p67.SeatCount - 1
    else
        v262 = 0
        p67.StarSeated = true
    end

    p68.seatLine = math.min(v262, 6) * 0

    if v262 <= 0 then
        p68.seatDir = Vector3.new(0, -1, 0)
        p68.seatSwayAxis = nil
    else
        local v265 = math.rad((math.min(math.sqrt(v262) * 20, 45)))
        local v266 = v262 * 2.399963

        p68.seatDir = Vector3.new(math.sin(v265) * math.cos(v266), -math.cos(v265), math.sin(v265) * math.sin(v266))
        p68.seatSwayAxis = Vector3.new(math.cos(v266 + 1.5708), 0, (math.sin(v266 + 1.5708)))
    end

    p68.swingOff = p68.seatDir * p68.rodLength
    p68.swingPrev = p68.swingOff
end

function t1.Nibble(p69, p70, p71) -- line: 846
    p70.nibbled = true
    p70.flickAt = p69.FrozenAt or os.clock() - (p69.FishStart or os.clock())

    if p71 then
        p69.Cinematic:BaitTug(Vector3.new(0, -5, 0) + p70.dir * 2.5)
        p69.Cinematic.Sub.Effects:PlayPitched("BubblePop", 0.3, 1.05 + math.random() * 0.25)
    end
end

function t1.SummonRarest(p72) -- line: 856
    if not p72.Fish then
        return nil
    end

    local v274

    for _, v275 in ipairs(p72.Fish) do
        if not (v275.caught
            or v275.escaped
            or v275.fighting
            or v275.fleeing
            or v275.special
            or v275.boss
            or v275.findRarity) and v275.model.Parent and v275.model.PrimaryPart and (not v274 or (v275.markerScore or 0) > (v274.markerScore or 0)) then
            v274 = v275
        end
    end

    if v274 then
        v274.summoned = true
    end

    return v274
end

function t1.ReleaseFighter(p73, p74) -- line: 874
    p74.fighting = nil
    p74.fightStart = nil
    p74.fightPose = nil
    p74.renderDir = nil

    if not (p74.model and p74.model.Parent) then
        return
    end

    local Position = p74.model:GetPivot().Position

    p74.startPos = Position - p74.dir * 20
    p74.endPos = Position + p74.dir * 20
    p74.crossDuration = 1.5 + math.random() * 1.1
    p74.crossStart = os.clock() - (p73.FishStart or os.clock()) - 0.5 * p74.crossDuration
end

function t1.Lure(p75, p76, p77, p78) -- line: 889
    p75.LurePoint = p76
    p75.LureAway = p77
    p75.LureMode = p78

    if not p76 then
        for _, v276 in ipairs(p75.Fish or {}) do
            v276.lure = nil
        end
    end
end

function t1.StepLure(p79, p80, p81, p82) -- line: 901
    -- upvalues: t4 (copy)
    local lure = p80.lure
    local v277 = p79.LureMode or {}
    local v278

    if lure then
        v278 = lure
    else
        local Pivot = p80.model:GetPivot()
        local ExtentsSize = p80.model:GetExtentsSize()
        local v279 = p79.LureAway or Vector3.new(1, 0, 0)
        local v280 = v277.Radius or t4.Radius

        v278 = {
            Pos = Pivot.Position,
            Home = Pivot.Position,
            Look = Pivot.LookVector
        }
        v278.Angle = math.atan2(v279.Z, v279.X) + (math.random() * 2 - 1) * (v277.Spread or t4.Spread)
        v278.Radius = math.max(v280[1] + math.random() * (v280[2] - v280[1]), math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z) * t4.Clear)
        v278.Rise = (math.random() * 2 - 1) * t4.Rise
        p80.lure = v278
    end

    local v285 = v278.Angle + (if v277.Orbit then p81 * v277.Orbit else math.sin(p81 * t4.SwayRate + (p80.phase or 0)) * t4.Sway)
    local v293 = ((if v277.Hold then v278.Home else p79.LurePoint + Vector3.new(math.cos(v285) * v278.Radius, v278.Rise + math.sin(p81 * 2.1 + (p80.phase or 0)) * 0.5, math.sin(v285) * v278.Radius)) - v278.Pos) * (1 - math.exp(-t4.Ease * p82))

    if v293.Magnitude > t4.Speed * p82 then
        v293 = v293.Unit * t4.Speed * p82
    end

    v278.Pos += v293

    local v294 = p79.LurePoint - v278.Pos
    local v295 = if v293.Magnitude > t4.Settle * p82 then v293.Unit elseif v294.Magnitude > 0.001 then v294.Unit else v278.Look
    local v297 = v278.Look:Lerp(v295, 1 - math.exp(-t4.Turn * p82))

    if v297.Magnitude > 1E-04 then
        v295 = v297.Unit
    end

    v278.Look = v295
    p80.model:PivotTo(CFrame.lookAt(v278.Pos, v278.Pos + v278.Look))
end

function t1.Scatter(p83, p84, p85, p86) -- line: 934
    p83.LurePoint = nil

    local v298 = os.clock() - (p83.FishStart or os.clock())

    for _, v299 in ipairs(p83.Fish or {}) do
        if not v299.caught and not v299.fighting and not v299.boss and not v299.special and not v299.fleeing and v299.model.Parent then
            local Position = v299.model:GetPivot().Position
            local v300 = if (Position - p84):Dot(v299.dir) >= 0 then v299.dir else -v299.dir
            local v301 = p86 and p86(v299, Position)

            if v301 and v301.Magnitude > 0.001 then
                v300 = v301.Unit
            end

            p83:Flee(v299, v298, v300)
            v299.fleeRate = p85
        end
    end
end

function t1.Devour(p87, p88, p89, p90) -- line: 949
    -- upvalues: CatchFight (copy), t2 (copy)
    if not p87.Fish or p87.FrozenAt or p87.LurePoint or p87.Cinematic.CollectAll then
        return 0
    end

    local t11 = {}
    local n4 = 0
    local n5 = 0

    for _, v302 in ipairs(p87.Fish) do
        local PrimaryPart = v302.model.PrimaryPart

        if not (v302.caught
            or v302.escaped
            or v302.fighting
            or v302.fleeing
            or v302.special
            or v302.boss
            or v302.findRarity) and v302.model.Parent and PrimaryPart and p89 <= PrimaryPart.Position.Y + PrimaryPart.Size.Y * 0.5 then
            n4 += 1
            n5 = math.max(n5, v302.markerScore or 0)

            local mutation = v302.mutation

            mutation = mutation
                or v302.pendingMutation
                or v302.clamped
                or v302.summoned
                or v302.feed
                or v302.lavaDrop
                or v302.curse
                or v302.turn
                or v302.reveal

            if not mutation and not t2[v302.rarity] and not CatchFight.IsFightRarity(v302.rarity) then
                table.insert(t11, v302)
            end
        end
    end

    table.sort(t11, function(p91, p92) -- line: 968
        return (p91.markerScore or 0) < (p92.markerScore or 0)
    end)

    local v306 = math.min(p88, (math.floor(n4 / 2)))
    local v307 = p87:Clock()
    local n6 = 0

    for _, v308 in ipairs(t11) do
        if v306 <= n6 or n5 <= (v308.markerScore or 0) and n5 > 1 then
            break
        end

        local v309 = p90 - v308.model:GetPivot().Position

        if v309.Magnitude > 0.001 then
            p87:Flee(v308, v307, v309.Unit)
            v308.fleeRate = 1.5
            n6 += 1
        end
    end

    return n6
end

function t1.Flee(p93, p94, p95, p96) -- line: 988
    p94.fleeing = p95
    p94.fleeFrom = p94.model:GetPivot().Position
    p94.fleeDir = p96
    p94.escaped = true
    p93.Cinematic.Sub.FishTag:Clear(p94)
end

function t1.StepFlee(_, p98, p99) -- line: 996
    local v310 = (p99 - p98.fleeing) * (p98.fleeRate or 1)
    local v311 = if v310 < 0.9230769230769231 then 13 * v310 * v310 else 11.076923076923077 + 24 * (v310 - 0.9230769230769231)
    local v315 = p98.fleeFrom + p98.fleeDir * v311 + Vector3.new(0, math.sin(p99 * 9 + (p98.phase or 0)) * 0.35, 0)
    local v319 = math.sin(p99 * 14 + (p98.phase or 0)) * 0.4886921905584123 * math.min(v310 * 3, 1)

    p98.model:PivotTo(CFrame.lookAt(v315, v315 + p98.fleeDir) * CFrame.Angles(0, 0, v319))

    if v310 <= 2.8 then
        return
    end

    if not p98.fleeParts then
        p98.fleeParts = {}

        for _, descendant in ipairs(p98.model:GetDescendants()) do
            if descendant:IsA("BasePart") then
                table.insert(p98.fleeParts, {
                    descendant,
                    descendant.Transparency
                })
            end
        end
    end

    local v321 = math.clamp((v310 - 2.8) / 1, 0, 1)

    for _, v322 in ipairs(p98.fleeParts) do
        v322[1].Transparency = v322[2] + (1 - v322[2]) * v321
    end

    if v321 >= 1 then
        p98.model.Parent = nil
    end
end

function t1.BossFish(p100) -- line: 1025
    for _, v323 in ipairs(p100.Fish or {}) do
        if v323.boss then
            return v323
        end
    end

    return nil
end

function t1.RevealBoss(p101, p102, p103) -- line: 1034
    local HangPoint = p101.Cinematic.HangPoint

    if HangPoint then
        local v324 = os.clock() - (p101.FishStart or os.clock())

        for _, v325 in ipairs(p101.Fish or {}) do
            if v325.boss and not v325.revealed and v325.model then
                v325.revealed = true
                v325.revealedAt = v324

                local v326 = if p103 then p103.LookVector * Vector3.new(1, 0, 1) else Vector3.new(-p102.X, 0, -p102.Z)
                local v329 = if v326.Magnitude > 0.001 then v326.Unit else v325.dir

                v325.dir = v329

                if p103 then
                    v325.clamped = true
                    v325.clampRel = CFrame.new(p103.Position - HangPoint) * p103.Rotation
                    v325.model:PivotTo(p103)
                else
                    local v330 = HangPoint - v329 * 90

                    v325.startPos = v330
                    v325.endPos = HangPoint * 2 - v330
                    v325.crossDuration = 3
                    v325.crossStart = v324
                    v325.model:PivotTo(CFrame.lookAt(v330, v330 + v329))
                end

                v325.model.Parent = workspace
            end
        end
    end
end

function t1.BossEscape(p104, p105) -- line: 1065
    if not (p105.model and p105.model.Parent) then
        return
    end

    p104:Flee(p105, os.clock() - (p104.FishStart or os.clock()), p105.dir)
end

function t1.Attach(_, p107) -- line: 1072
    -- upvalues: computeRestOffset (copy)
    local PrimaryPart = p107.model.PrimaryPart
    local v331, v332, v333

    if PrimaryPart then
        v332 = PrimaryPart:FindFirstChild("BaitAttachment")

        if v332 then
            p107.restOffset = computeRestOffset(PrimaryPart, v332)
            v331 = v332:GetAttribute("HangUpright") == true
            v333 = false
        else
            v333 = true
        end
    else
        v332 = PrimaryPart
        v333 = true
    end

    if v333 then
        return false
    end

    p107.upright = v331
    p107.rodLength = math.max(v332.Position.Magnitude, 1)
    p107.swingOff = Vector3.new(0, -1, 0) * p107.rodLength
    p107.swingPrev = p107.swingOff
    p107.hangPrev = nil

    if p107.upright then
        p107.renderDir = Vector3.new(0, -1, 0)
    else
        local v334 = -v332.Position

        if v334.Magnitude < 0.001 then
            v334 = Vector3.new(0, 0, 1)
        end

        p107.renderDir = PrimaryPart.CFrame:VectorToWorldSpace(v334.Unit)
    end

    return true
end

function t1.KickCaught(p108, p109) -- line: 1096
    local v335 = os.clock() - (p108.FishStart or os.clock())

    for _, v336 in ipairs(p108.Fish or {}) do
        if v336.caught and v336.swingOff and v336.swingPrev then
            local v337 = math.random() * 3.141592653589793 * 2
            local v340 = Vector3.new(math.cos(v337), 0.35, (math.sin(v337))).Unit * p109 * (0.6 + math.random() * 0.8)

            v336.swingPrev = v336.swingOff - v340 / 60
            v336.flurryAt = v335
        end
    end
end

function t1.TryGrab(p110, p111) -- line: 1108
    if not p110.Fish or not p110.Cinematic.Catchable or not p110.Cinematic.PullStart or p110.Cinematic.ReelRequested then
        return
    end

    local CatchMinigame = p110.Cinematic.Sub.CatchMinigame
    local HookCapacity = p110.Cinematic:GetHookCapacity()
    local BagRoom = p110.Cinematic:GetBagRoom()

    for _, v341 in ipairs(p110.Fish) do
        local v342 = if CatchMinigame:IsActive() then 1 else 0

        if not (p110.Cinematic:CaughtFishCount() >= HookCapacity - v342) and (not (BagRoom <= p110.Cinematic:CaughtRoomCount()) or p110:BypassesBagRoom(v341)) or v341.findRarity and p110.Cinematic.FindsPastCapacity then
            local PrimaryPart = v341.model.PrimaryPart

            if (not (v341.boss and v341.revealedAt) or not (os.clock() - (p110.FishStart or os.clock()) - v341.revealedAt < 1.2)) and not v341.caught and not v341.escaped and not v341.fighting and v341.model.Parent and PrimaryPart then
                local v370 = (v341.catchCFrame or PrimaryPart.CFrame):PointToObjectSpace(p111)
                local v371

                if v341.catchHalf then
                    v370 -= v341.catchOffset
                    v371 = v341.catchHalf * (p110.CatchBandScale or 1)
                else
                    v371 = PrimaryPart.Size * 0.5 * (p110.CatchBandScale or 1)
                end

                local v375 = Vector3.new(math.max(v371.X, 1.25), math.max(v371.Y, 1.25), (math.max(v371.Z, 1.25)))

                if v341.clamped or v341.summoned then
                    v341.summoned = nil

                    if CatchMinigame:Offer(v341) then
                        if not CatchMinigame:IsActive() then
                            return
                        end

                        p110:AlertOnLine(v341)
                    else
                        p110:CompleteGrab(v341)
                    end
                elseif math.abs(v370.X) <= v375.X then
                    if math.abs(v370.Y) <= v375.Y then
                        if math.abs(v370.Z) <= v375.Z then
                            v341.summoned = nil

                            if CatchMinigame:Offer(v341) then
                                if not CatchMinigame:IsActive() then
                                    return
                                end

                                p110:AlertOnLine(v341)
                            else
                                p110:CompleteGrab(v341)
                            end
                        elseif not v341.nibbled then
                            local v382 = Vector3.new(math.max(math.abs(v370.X) - v375.X, 0), math.max(math.abs(v370.Y) - v375.Y, 0), (math.max(math.abs(v370.Z) - v375.Z, 0)))

                            if v382.Magnitude < 1.3 then
                                p110:Nibble(v341, v382.Y <= 0)
                            end
                        end
                    elseif not v341.nibbled then
                        local v389 = Vector3.new(math.max(math.abs(v370.X) - v375.X, 0), math.max(math.abs(v370.Y) - v375.Y, 0), (math.max(math.abs(v370.Z) - v375.Z, 0)))

                        if v389.Magnitude < 1.3 then
                            p110:Nibble(v341, v389.Y <= 0)
                        end
                    end
                elseif not v341.nibbled then
                    local v396 = Vector3.new(math.max(math.abs(v370.X) - v375.X, 0), math.max(math.abs(v370.Y) - v375.Y, 0), (math.max(math.abs(v370.Z) - v375.Z, 0)))

                    if v396.Magnitude < 1.3 then
                        p110:Nibble(v341, v396.Y <= 0)
                    end
                end
            end
        end
    end
end

function t1.AlertOnLine(p112, p113) -- line: 1163
    -- upvalues: CatchFight (copy)
    if not p112.LineAlerted and not p113.boss and CatchFight.IsFightRarity(p113.rarity) then
        local Fight = rawget(p112.Cinematic.Sub.CatchMinigame, "Fight")

        if Fight and Fight.fish == p113 then
            p112.LineAlerted = true
            p112.Cinematic.Sub.LineAlert:Show(p113.rarity)
        end
    end
end

function t1.CompleteGrab(p114, p115, p116) -- line: 1175
    local v397, v398

    if p115.caught then
        v398 = true
    elseif p115.model.Parent then
        v397 = p115.findRarity and p114.Cinematic.FindsPastCapacity
        v398 = false
    else
        v398 = true
    end

    if v398 then
        return
    end

    local v399 = if p114.Cinematic.Sub.CatchMinigame:IsActive() then 1 else 0
    local v400 = p114:BypassesBagRoom(p115)
    local v401 = p114.Cinematic:CaughtFishCount() >= p114.Cinematic:GetHookCapacity() - v399 or not v400 and p114.Cinematic:CaughtRoomCount() >= p114.Cinematic:GetBagRoom()

    if v397 or not v401 then
        if p115.pendingMutation then
            p114.Cinematic.Sub.MutationStrike:Resolve(p115)
        end

        if p114:Attach(p115) then
            p115.caught = true
            p115.fighting = nil
            p115.hookPose = p115.model:GetPivot()
            p115.hookAt = os.clock() - (p114.FishStart or os.clock())
            p114:Seat(p115)
            p115.swingPrev = p115.swingOff - p115.dir * 0.43333333333333335
            p114.Cinematic.Sub.FishTag:Clear(p115)
            table.insert(p114.Cinematic.CaughtNames, p115.name)
            table.insert(p114.Cinematic.CaughtIndices, p115.index)

            if p115.special then
                p114.Cinematic.CaughtFinds = (p114.Cinematic.CaughtFinds or 0) + 1
            end

            if v400 then
                p114.Cinematic.CaughtBypass = (p114.Cinematic.CaughtBypass or 0) + 1
            end

            if p115.boss then
                local Controllers = p114.Controllers and p114.Controllers.Map and p114.Controllers.Map.BossEvent

                if Controllers then
                    Controllers:OnCaught()
                end
            end

            if p116 then
                p114.Events.Client("FishHooked"):Fire(true, p115.index, "won", p116)
            else
                p114.Events.Client("FishHooked"):Fire(true, p115.index)
            end

            local v402 = if p115.boss then nil else p114.Content.Item.Fish:Get(p115.name, true)

            if p115.boss or type(v402) == "table" and v402.Fight == "Boss" then
                p114.Cinematic.EarlyOutPending = true

                if p114.Cinematic.LeftHUD then
                    p114.Cinematic.LeftHUD:SetEndRunVisible(false)
                end
            end

            p114.Cinematic.Sub.Effects:ShowCatchText(p115.name, p115.model.PrimaryPart, p115.mutation)
            p114.Cinematic.Sub.Effects:CatchPop(p115)
            p114.Cinematic.Sub.Effects:CatchScalePulse(p115.model)

            local v403 = p114.Cinematic:CaughtFishCount()
            local v405 = math.clamp(p115.model.PrimaryPart.Size.Magnitude / 6, 0.6, 1.8)

            p114.Cinematic:BaitTug(Vector3.new(0, -1, 0) * (v405 * 15) + p115.dir * (v405 * 4))
            p114.Cinematic.BiteTwangAt = os.clock()
            p114.Cinematic.Sub.Effects:PlayPitched("FishBite", nil, (math.min(math.max(v403 - 1, 0) * 0.05 + 1, 1.45)))
            p114.Cinematic.Sub.Effects:SetReelLoad(v403)
            p114.Cinematic.Sub.RodFlex:Nudge(v405)

            if p114.Cinematic.FishingHUD then
                p114.Cinematic.FishingHUD:SetCatchCount(p114.Cinematic:CaughtFishCount(), p114.Cinematic.CaughtFinds)
            end
        end
    end
end

function t1.Unhook(p117, p118) -- line: 1241
    local v408 = p117:FindByIndex(p118)
    local Cinematic, v409

    if not v408 or not v408.caught or v408.taken then
        v409 = true
    elseif v408.model and v408.model.Parent then
        Cinematic = p117.Cinematic
        v408.caught = nil
        v408.renderDir = nil

        local v410 = table.find(Cinematic.CaughtIndices, p118)

        if v410 then
            table.remove(Cinematic.CaughtIndices, v410)
        end

        v409 = false
    else
        v409 = true
    end

    if v409 then
        return
    end

    local v411 = table.find(Cinematic.CaughtNames, v408.name)

    if v411 then
        table.remove(Cinematic.CaughtNames, v411)
    end

    if v408.special then
        Cinematic.CaughtFinds = math.max((Cinematic.CaughtFinds or 0) - 1, 0)
    end

    if p117:BypassesBagRoom(v408) then
        Cinematic.CaughtBypass = math.max((Cinematic.CaughtBypass or 0) - 1, 0)
    end

    p117:Flee(v408, os.clock() - (p117.FishStart or os.clock()), v408.dir)
    Cinematic.Sub.Effects:SetReelLoad(Cinematic:CaughtFishCount())

    if Cinematic.FishingHUD then
        Cinematic.FishingHUD:SetCatchCount(Cinematic:CaughtFishCount(), Cinematic.CaughtFinds)
    end
end

function t1.CollectMarkers(p119, p120, p121) -- line: 1270
    local MarkerBuffer = p119.MarkerBuffer

    if not MarkerBuffer then
        MarkerBuffer = {}
        p119.MarkerBuffer = MarkerBuffer
    end

    table.clear(MarkerBuffer)

    if not (p119.Fish and p119.MarkerOrder) then
        return MarkerBuffer
    end

    local MarkerPool = p119.MarkerPool

    if not MarkerPool then
        MarkerPool = {}
        p119.MarkerPool = MarkerPool
    end

    local v414 = p119.Cinematic.Catchable == true
    local n7 = 0

    for _, v415 in ipairs(p119.MarkerOrder) do
        local v416 = p119.Fish[v415]

        if v416 then
            local PrimaryPart = v416.model.PrimaryPart

            if not (v416.caught or v416.escaped) and v416.model.Parent and PrimaryPart then
                local Position = PrimaryPart.Position

                if not v414 or Position.Y + PrimaryPart.Size.Y * 0.5 >= p120.Y then
                    n7 += 1

                    local v420 = MarkerPool[n7]

                    if not v420 then
                        v420 = {}
                        MarkerPool[n7] = v420
                    end

                    v420.Id = v415
                    v420.Name = v416.name
                    v420.Mutation = v416.mutation
                    v420.Find = v416.special
                    v420.FindRarity = v416.findRarity
                    v420.Spotlight = v416.spotlight
                    v420.Depth = math.max(p121.Y - Position.Y, 0)
                    v420.InRange = math.abs(p120.Y - Position.Y) <= PrimaryPart.Size.Y * 0.5
                    MarkerBuffer[n7] = v420
                end
            end
        end
    end

    return MarkerBuffer
end

function t1.HasUncaughtAbove(p122, p123) -- line: 1319
    if not p122.Fish then
        return false
    end

    for _, v423 in ipairs(p122.Fish) do
        if v423.boss and not v423.caught and not v423.escaped then
            return true
        end

        local PrimaryPart = v423.model.PrimaryPart

        if not v423.caught and not v423.escaped and v423.model.Parent and PrimaryPart and p123 <= PrimaryPart.Position.Y + PrimaryPart.Size.Y * 0.5 then
            return true
        end
    end

    return false
end

function t1.BypassesBagRoom(p124, p125) -- line: 1337
    -- upvalues: CatchFight (copy)
    if p125.bypassRoom == nil then
        local v424 = not (p125.special or p125.findRarity)

        if v424 then
            p125.bypassRoom = CatchFight.BypassesBagRoom(if p125.boss then CatchFight.Boss else p124.Content.Item.Fish:Get(p125.name, true)) or not p125.boss and p124:LeavesBag(p125)
        else
            p125.bypassRoom = v424
        end
    end

    return p125.bypassRoom == true
end

function t1.LeavesBag(p126, p127) -- line: 1346
    -- upvalues: AutoDelete (copy), Enchant (copy), Lock (copy)
    local v425 = p126.PlayerData:Get()

    if AutoDelete.WouldSell(v425, p127.rarity, p127.mutation) then
        return true
    end

    if type(v425) ~= "table" or Lock.ShouldAutoLock(v425.AutoLock, p127.rarity) or Enchant.Config.MidasChance(Enchant.Add(v425, "Midas"), p127.rarity) > 0 then
        return false
    end

    return AutoDelete.Matches(v425.AutoDelete, p127.rarity, p127.mutation)
end

function t1.HasBypassAbove(p128, p129) -- line: 1360
    if not p128.Fish then
        return false
    end

    for _, v426 in ipairs(p128.Fish) do
        if not v426.caught and not v426.escaped and v426.model.Parent and p128:BypassesBagRoom(v426) then
            if v426.boss then
                return true
            end

            local PrimaryPart = v426.model.PrimaryPart

            if PrimaryPart and p129 <= PrimaryPart.Position.Y + PrimaryPart.Size.Y * 0.5 then
                return true
            end
        end
    end

    return false
end

function t1.HasFindAbove(p130, p131) -- line: 1378
    if not p130.Fish then
        return false
    end

    for _, v427 in ipairs(p130.Fish) do
        local PrimaryPart = v427.model.PrimaryPart

        if v427.findRarity and not v427.caught and not v427.escaped and v427.model.Parent and PrimaryPart and p131 <= PrimaryPart.Position.Y + PrimaryPart.Size.Y * 0.5 then
            return true
        end
    end

    return false
end

function t1.TakeCaught(p132) -- line: 1393
    local t13 = {}

    if p132.Fish then
        for _, v428 in ipairs(p132.Fish) do
            if v428.caught and v428.model and v428.model.Parent then
                v428.taken = true
                table.insert(t13, v428)
            end
        end
    end

    return t13
end

function t1.Despawn(p133) -- line: 1407
    p133.Cinematic.Sub.ToxicFeed:Clear(p133.Fish)

    if p133.Fish then
        for _, v429 in ipairs(p133.Fish) do
            if v429.model and not v429.taken then
                v429.model:Destroy()
            end
        end
    end

    p133.Fish = nil
    p133.MarkerOrder = nil
end

return t1
