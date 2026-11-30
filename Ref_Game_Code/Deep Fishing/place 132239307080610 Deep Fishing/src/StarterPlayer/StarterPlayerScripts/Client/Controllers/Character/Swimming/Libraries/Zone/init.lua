-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Heartbeat = RunService.Heartbeat
local v1 = RunService:IsClient() and Players.LocalPlayer

game:GetService("ReplicatedStorage")

local HttpService = game:GetService("HttpService")
local enums = require(script.Enum).enums
local Janitor = require(script.Janitor)
local Signal = require(script.Signal)
local ZonePlusReference = require(script.ZonePlusReference)
local v2 = ZonePlusReference.getObject()
local ZoneController = script.ZoneController
local Tracker, CollectiveWorldModel = ZoneController.Tracker, ZoneController.CollectiveWorldModel
local ZoneController2 = require(ZoneController)
local v3 = if game:GetService("RunService"):IsClient() then "Client" else "Server"

if v2 and v2:FindFirstChild(v3) then
    return require(v2.Value)
end

local t1 = {}

t1.__index = t1
ZonePlusReference.addToReplicatedStorage()
t1.enum = enums

function t1.new(p1) -- line: 34
    -- upvalues: HttpService (copy), enums (copy), Janitor (copy), Signal (copy), ZoneController2 (copy), t1 (copy), v1 (copy)
    local t2 = {}

    setmetatable(t2, t1)

    local v4 = typeof(p1)

    if v4 ~= "table" and v4 ~= "Instance" then
        error("The zone container must be a model, folder, basepart or table!")
    end

    t2.accuracy = enums.Accuracy.High
    t2.autoUpdate = true
    t2.respectUpdateQueue = true

    local v5 = Janitor.new()

    t2.janitor = v5
    t2._updateConnections = v5:add(Janitor.new(), "destroy")
    t2.container = p1
    t2.zoneParts = {}
    t2.overlapParams = {}
    t2.region = nil
    t2.volume = nil
    t2.boundMin = nil
    t2.boundMax = nil
    t2.recommendedMaxParts = nil
    t2.zoneId = HttpService:GenerateGUID()
    t2.activeTriggers = {}
    t2.occupants = {}
    t2.trackingTouchedTriggers = {}
    t2.enterDetection = enums.Detection.Centre
    t2.exitDetection = enums.Detection.Centre
    t2._currentEnterDetection = nil
    t2._currentExitDetection = nil
    t2.totalPartVolume = 0
    t2.allZonePartsAreBlocks = true
    t2.trackedItems = {}
    t2.settingsGroupName = nil
    t2.worldModel = workspace
    t2.onItemDetails = {}
    t2.itemsToUntrack = {}
    ZoneController2.updateDetection(t2)
    t2.updated = v5:add(Signal.new(), "destroy")

    local t3 = {
        "player",
        "part",
        "localPlayer",
        "item"
    }
    local t4 = {
        "entered",
        "exited"
    }

    for _, v6 in pairs(t3) do
        local n1 = 0
        local n2 = 0

        for _, v7 in pairs(t4) do
            local destroy = v5:add(Signal.new(true), "destroy")
            local v8 = v7:sub(1, 1):upper() .. v7:sub(2)

            t2[v6 .. v8] = destroy
            destroy.connectionsChanged:Connect(function(p2) -- line: 105
                -- upvalues: t2 (copy), n1 (ref), n2 (ref), v8 (copy), v6 (copy), ZoneController2 (copy), v1 (copy)
                if v6 == "localPlayer" and not v1 and p2 == 1 then
                    error(("Can only connect to 'localPlayer%s' on the client!"):format(v8))
                end

                n2 = n1
                n1 += p2

                if n2 ~= 0 or not (n1 > 0) then
                    if n2 > 0 and n1 == 0 then
                        ZoneController2._deregisterConnection(t2, v6)
                    end
                else
                    ZoneController2._registerConnection(t2, v6, v8)
                end
            end)
        end
    end

    t1.touchedConnectionActions = {}

    for _, v9 in pairs(t3) do
        local v10 = t2[("_%sTouchedZone"):format(v9)]

        if v10 then
            t2.trackingTouchedTriggers[v9] = {}

            t1.touchedConnectionActions[v9] = function(p3) -- line: 129
                -- upvalues: t2 (copy), v10 (copy)
                v10(t2, p3)
            end
        end
    end

    t2:_update()
    ZoneController2._registerZone(t2)
    v5:add(function() -- line: 140
        -- upvalues: t2 (copy), ZoneController2 (copy)
        ZoneController2._deregisterZone(t2)
    end, true)

    return t2
end

function t1.fromRegion(p4, p5) -- line: 147
    -- upvalues: t1 (copy)
    local Model = Instance.new("Model")

    local function createCube(p6, p7) -- line: 150
        -- upvalues: Model (copy), createCube (copy)
        if not (p7.X > 2024) and not (p7.Y > 2024) and not (p7.Z > 2024) then
            local Part = Instance.new("Part")

            Part.CFrame = p6
            Part.Size = p7
            Part.Anchored = true
            Part.Parent = Model
        else
            local v11 = p7 * 0.25
            local v12 = p7 * 0.5

            createCube(p6 * CFrame.new(-v11.X, -v11.Y, -v11.Z), v12)
            createCube(p6 * CFrame.new(-v11.X, -v11.Y, v11.Z), v12)
            createCube(p6 * CFrame.new(-v11.X, v11.Y, -v11.Z), v12)
            createCube(p6 * CFrame.new(-v11.X, v11.Y, v11.Z), v12)
            createCube(p6 * CFrame.new(v11.X, -v11.Y, -v11.Z), v12)
            createCube(p6 * CFrame.new(v11.X, -v11.Y, v11.Z), v12)
            createCube(p6 * CFrame.new(v11.X, v11.Y, -v11.Z), v12)
            createCube(p6 * CFrame.new(v11.X, v11.Y, v11.Z), v12)
        end
    end

    createCube(p4, p5)

    local v13 = t1.new(Model)

    v13:relocate()

    return v13
end

function t1._calculateRegion(_, p9, p10) -- line: 179
    local t5 = {
        Min = {},
        Max = {}
    }

    for v14, v15 in pairs(t5) do
        v15.Values = {}

        function v15.parseCheck(p11, p12) -- line: 183
            -- upvalues: v14 (copy)
            if v14 == "Min" then
                return p11 <= p12
            end

            if v14 == "Max" then
                return p12 <= p11
            end
        end

        function v15.parse(p13, p14) -- line: 190
            for v16, v17 in pairs(p14) do
                local v18 = p13.Values[v16] or v17

                if p13.parseCheck(v17, v18) then
                    p13.Values[v16] = v17
                end
            end
        end
    end

    for _, v19 in pairs(p9) do
        local v20 = v19.Size * 0.5
        local t6 = {
            v19.CFrame * CFrame.new(-v20.X, -v20.Y, -v20.Z),
            v19.CFrame * CFrame.new(-v20.X, -v20.Y, v20.Z),
            v19.CFrame * CFrame.new(-v20.X, v20.Y, -v20.Z),
            v19.CFrame * CFrame.new(-v20.X, v20.Y, v20.Z),
            v19.CFrame * CFrame.new(v20.X, -v20.Y, -v20.Z),
            v19.CFrame * CFrame.new(v20.X, -v20.Y, v20.Z),
            v19.CFrame * CFrame.new(v20.X, v20.Y, -v20.Z),
            v19.CFrame * CFrame.new(v20.X, v20.Y, v20.Z)
        }

        for _, v21 in pairs(t6) do
            local Components, Components2, Components3 = v21:GetComponents()
            local t7 = {
                Components,
                Components2,
                Components3
            }

            t5.Min:parse(t7)
            t5.Max:parse(t7)
        end
    end

    local t8 = {}
    local t9 = {}

    local function roundToFour(p15) -- line: 222
        return math.floor((p15 + 2) / 4) * 4
    end

    for v23, v24 in pairs(t5) do
        for _, v25 in pairs(v24.Values) do
            table.insert(v23 == "Min" and t8 or t9, if p10 then v25 else math.floor((v25 + (if v23 == "Min" then -2 else 2) + 2) / 4) * 4)
        end
    end

    local v29 = Vector3.new(unpack(t8))
    local v30 = Vector3.new(unpack(t9))

    return Region3.new(v29, v30), v29, v30
end

function t1._displayBounds(p16) -- line: 245
    if p16.displayBoundParts then
        return
    end

    p16.displayBoundParts = true

    local t10 = {
        BoundMin = p16.boundMin,
        BoundMax = p16.boundMax
    }

    for v31, v32 in pairs(t10) do
        local Part = Instance.new("Part")

        Part.Anchored = true
        Part.CanCollide = false
        Part.Transparency = 0.5
        Part.Size = Vector3.new(1, 1, 1)
        Part.Color = Color3.fromRGB(255, 0, 0)
        Part.CFrame = CFrame.new(v32)
        Part.Name = v31
        Part.Parent = workspace
        p16.janitor:add(Part, "Destroy")
    end
end

function t1._update(p17) -- line: 264
    -- upvalues: RunService (copy)
    local container = p17.container
    local t11 = {}
    local n3 = 0

    p17._updateConnections:clean()

    local v33 = typeof(container)
    local t12 = {}

    if v33 == "table" then
        for _, v34 in pairs(container) do
            if v34:IsA("BasePart") then
                table.insert(t11, v34)
            end
        end
    elseif v33 == "Instance" then
        if container:IsA("BasePart") then
            table.insert(t11, container)
        else
            table.insert(t12, container)

            for _, descendant in pairs(container:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(t11, descendant)
                else
                    table.insert(t12, descendant)
                end
            end
        end
    end

    p17.zoneParts = t11
    p17.overlapParams = {}

    local v35 = true

    for _, v36 in pairs(t11) do
        local function v37() -- line: 298
            -- upvalues: v36 (copy)
            return v36.Shape.Name
        end

        local _, result = pcall(v37)

        if result ~= "Block" then
            v35 = false
        end
    end

    p17.allZonePartsAreBlocks = v35

    local v38 = OverlapParams.new()

    v38.FilterType = Enum.RaycastFilterType.Whitelist
    v38.MaxParts = #t11
    v38.FilterDescendantsInstances = t11
    p17.overlapParams.zonePartsWhitelist = v38

    local v39 = OverlapParams.new()

    v39.FilterType = Enum.RaycastFilterType.Blacklist
    v39.FilterDescendantsInstances = t11
    p17.overlapParams.zonePartsIgnorelist = v39

    local function update() -- line: 318
        -- upvalues: p17 (copy), n3 (ref), RunService (copy)
        if p17.autoUpdate then
            local elapsed = os.clock()
            local v40 = elapsed

            if p17.respectUpdateQueue then
                n3 += 1
                v40 = elapsed + 0.1
            end

            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 326
                -- upvalues: v40 (ref), connection (ref), p17 (copy), n3 (ref)
                if not (os.clock() >= v40) then
                    return
                end

                connection:Disconnect()

                if p17.respectUpdateQueue then
                    n3 -= 1
                end

                if n3 == 0 and p17.zoneId then
                    p17:_update()
                end
            end)
        end
    end

    local t13 = {
        "Size",
        "Position"
    }

    local function verifyDefaultCollision(p18) -- line: 340
        if p18.CollisionGroupId ~= 0 then
            error("Zone parts must belong to the 'Default' (0) CollisionGroup! Consider using zone:relocate() if you wish to move zones outside of workspace to prevent them interacting with other parts.")
        end
    end

    for _, v41 in pairs(t11) do
        for _, v42 in pairs(t13) do
            p17._updateConnections:add(v41:GetPropertyChangedSignal(v42):Connect(update), "Disconnect")
        end

        if v41.CollisionGroupId ~= 0 then
            error("Zone parts must belong to the 'Default' (0) CollisionGroup! Consider using zone:relocate() if you wish to move zones outside of workspace to prevent them interacting with other parts.")
        end

        p17._updateConnections:add(v41:GetPropertyChangedSignal("CollisionGroupId"):Connect(function() -- line: 350
            -- upvalues: v41 (copy)
            if v41.CollisionGroupId ~= 0 then
                error("Zone parts must belong to the 'Default' (0) CollisionGroup! Consider using zone:relocate() if you wish to move zones outside of workspace to prevent them interacting with other parts.")
            end
        end), "Disconnect")
    end

    local t14 = {
        "ChildAdded",
        "ChildRemoved"
    }

    for _, _ in pairs(t12) do
        for _, v43 in pairs(t14) do
            p17._updateConnections:add(p17.container[v43]:Connect(function(p19) -- line: 357
                -- upvalues: p17 (copy), n3 (ref), RunService (copy)
                if p19:IsA("BasePart") and p17.autoUpdate then
                    local elapsed = os.clock()
                    local v44 = elapsed

                    if p17.respectUpdateQueue then
                        n3 += 1
                        v44 = elapsed + 0.1
                    end

                    local connection

                    connection = RunService.Heartbeat:Connect(function() -- line: 326
                        -- upvalues: v44 (ref), connection (ref), p17 (copy), n3 (ref)
                        if not (os.clock() >= v44) then
                            return
                        end

                        connection:Disconnect()

                        if p17.respectUpdateQueue then
                            n3 -= 1
                        end

                        if n3 == 0 and p17.zoneId then
                            p17:_update()
                        end
                    end)
                end
            end), "Disconnect")
        end
    end

    local v45, v46, v47 = p17:_calculateRegion(t11)
    local v48 = p17:_calculateRegion(t11, true)

    p17.region = v45
    p17.exactRegion = v48
    p17.boundMin = v46
    p17.boundMax = v47

    local Size = v45.Size

    p17.volume = Size.X * Size.Y * Size.Z
    p17:_updateTouchedConnections()
    p17.updated:Fire()
end

function t1._updateOccupants(p20, p21, p22) -- line: 393
    local v49 = p20.occupants[p21]

    if not v49 then
        v49 = {}
        p20.occupants[p21] = v49
    end

    local t15 = {}

    for v50, v51 in pairs(v49) do
        local v52 = p22[v50]

        if v52 == nil or v52 ~= v51 then
            v49[v50] = nil

            if not t15.exited then
                t15.exited = {}
            end

            table.insert(t15.exited, v50)
        end
    end

    for v53, _ in pairs(p22) do
        if v49[v53] == nil then
            v49[v53] = v53:IsA("Player") and v53.Character or true

            if not t15.entered then
                t15.entered = {}
            end

            table.insert(t15.entered, v53)
        end
    end

    return t15
end

function t1._formTouchedConnection(p23, p24) -- line: 423
    -- upvalues: Janitor (copy)
    local v54 = "_touchedJanitor" .. p24
    local v55 = p23[v54]

    if v55 then
        v55:clean()
    else
        p23[v54] = p23.janitor:add(Janitor.new(), "destroy")
    end

    p23:_updateTouchedConnection(p24)
end

function t1._updateTouchedConnection(p25, p26) -- line: 435
    local v56 = p25["_touchedJanitor" .. p26]

    if v56 then
        for _, v57 in pairs(p25.zoneParts) do
            v56:add(v57.Touched:Connect(p25.touchedConnectionActions[p26], p25), "Disconnect")
        end
    end
end

function t1._updateTouchedConnections(p27) -- line: 444
    for v58, _ in pairs(p27.touchedConnectionActions) do
        local v59 = p27["_touchedJanitor" .. v58]

        if v59 then
            v59:cleanup()
            p27:_updateTouchedConnection(v58)
        end
    end
end

function t1._disconnectTouchedConnection(p28, p29) -- line: 455
    local v60 = "_touchedJanitor" .. p29
    local v61 = p28[v60]

    if v61 then
        v61:cleanup()
        p28[v60] = nil
    end
end

local function round(p30, p31) -- line: 464
    return math.round(p30 * 10 ^ p31) * 10 ^ (-p31)
end

function t1._partTouchedZone(p32, p33) -- line: 467
    -- upvalues: Heartbeat (copy), enums (copy), Janitor (copy)
    local part = p32.trackingTouchedTriggers.part

    if part[p33] then
        return
    end

    local n4 = 0
    local v63 = false
    local Position = p33.Position
    local elapsed = os.clock()
    local destroy = p32.janitor:add(Janitor.new(), "destroy")

    part[p33] = destroy

    local t16 = {
        HumanoidRootPart = true
    }

    if not ({
        Seat = true,
        VehicleSeat = true
    })[p33.ClassName] and t16[p33.Name] then
        p33.CanTouch = false
    end

    local v65 = math.round(p33.Size.X * p33.Size.Y * p33.Size.Z * 1E+05) * 1E-05

    p32.totalPartVolume += v65
    destroy:add(Heartbeat:Connect(function() -- line: 485
        -- upvalues: p32 (copy), p33 (copy), n4 (ref), v63 (ref), Position (ref), elapsed (ref), destroy (copy), enums (copy)
        local elapsed2 = os.clock()

        if not (n4 <= elapsed2) then
            return
        end

        local v66 = enums.Accuracy.getProperty(p32.accuracy)

        n4 = elapsed2 + v66

        local v67 = p32:findPoint(p33.CFrame) or p32:findPart(p33)

        if v63 then
            if not v67 then
                v63 = false
                Position = p33.Position
                elapsed = os.clock()
                p32.partExited:Fire(p33)
            end
        elseif v67 then
            v63 = true
            p32.partEntered:Fire(p33)
        elseif (p33.Position - Position).Magnitude > 1.5 and v66 <= elapsed2 - elapsed then
            destroy:cleanup()
        end
    end), "Disconnect")
    destroy:add(function() -- line: 516
        -- upvalues: p32 (copy), p33 (copy), part (copy), v65 (copy)
        part[p33] = nil
        p33.CanTouch = true
        p32.totalPartVolume = math.round((p32.totalPartVolume - v65) * 1E+05) * 1E-05
    end, true)
end

local t17 = {
    Ball = function(p34) -- line: 524
        return "GetPartBoundsInRadius", {
            p34.Position,
            p34.Size.X
        }
    end,
    Block = function(p35) -- line: 527
        return "GetPartBoundsInBox", {
            p35.CFrame,
            p35.Size
        }
    end,
    Other = function(p36) -- line: 530
        return "GetPartsInPart", { p36 }
    end
}

function t1._getRegionConstructor(p37, p38, p39) -- line: 534
    -- upvalues: t17 (copy)
    local function v69() -- line: 535
        -- upvalues: p38 (copy)
        return p38.Shape.Name
    end

    local ok, result = pcall(v69)
    local v70, v71

    if ok and p37.allZonePartsAreBlocks then
        local v72 = t17[result]

        if v72 then
            v70, v71 = v72(p38)
        end
    end

    if not v70 then
        v70 = "GetPartsInPart"
        v71 = { p38 }
    end

    if p39 then
        table.insert(v71, p39)
    end

    return v70, v71
end

function t1.findLocalPlayer(p40) -- line: 555
    -- upvalues: v1 (copy)
    if not v1 then
        error("Can only call 'findLocalPlayer' on the client!")
    end

    return p40:findPlayer(v1)
end

function t1._find(p41, p42, p43) -- line: 562
    -- upvalues: ZoneController2 (copy)
    ZoneController2.updateDetection(p41)

    local v73 = ZoneController2.trackers[p42]
    local v74 = ZoneController2.getTouchingZones(p43, false, p41._currentEnterDetection, v73)

    for _, v75 in pairs(v74) do
        if v75 == p41 then
            return true
        end
    end

    return false
end

function t1.findPlayer(p44, p45) -- line: 574
    local Character = p45.Character

    if Character and Character:FindFirstChildOfClass("Humanoid") then
        return p44:_find("player", p45.Character)
    end

    return false
end

function t1.findItem(p46, p47) -- line: 583
    return p46:_find("item", p47)
end

function t1.findPart(p48, p49) -- line: 587
    local v76, v77 = p48:_getRegionConstructor(p49, p48.overlapParams.zonePartsWhitelist)
    local v78 = p48.worldModel[v76](p48.worldModel, unpack(v77))

    if #v78 > 0 then
        return true, v78
    end

    return false
end

function t1.getCheckerPart(p50) -- line: 597
    -- upvalues: ZoneController2 (copy)
    local checkerPart = p50.checkerPart

    if not checkerPart then
        checkerPart = p50.janitor:add(Instance.new("Part"), "Destroy")
        checkerPart.Size = Vector3.new(0.1, 0.1, 0.1)
        checkerPart.Name = "ZonePlusCheckerPart"
        checkerPart.Anchored = true
        checkerPart.Transparency = 1
        checkerPart.CanCollide = false
        p50.checkerPart = checkerPart
    end

    local worldModel = p50.worldModel

    if worldModel == workspace then
        worldModel = ZoneController2.getWorkspaceContainer()
    end

    if checkerPart.Parent ~= worldModel then
        checkerPart.Parent = worldModel
    end

    return checkerPart
end

function t1.findPoint(p51, p52) -- line: 618
    local v79 = if typeof(p52) == "Vector3" then CFrame.new(p52) else p52
    local v80 = p51:getCheckerPart()

    v80.CFrame = v79

    local v81, v82 = p51:_getRegionConstructor(v80, p51.overlapParams.zonePartsWhitelist)
    local v83 = p51.worldModel[v81](p51.worldModel, unpack(v82))

    if #v83 > 0 then
        return true, v83
    end

    return false
end

function t1._getAll(p53, p54) -- line: 635
    -- upvalues: ZoneController2 (copy)
    ZoneController2.updateDetection(p53)

    local t18 = {}
    local v84 = ZoneController2._getZonesAndItems(p54, {
        self = true
    }, p53.volume, false, p53._currentEnterDetection)[p53]

    if v84 then
        for v85, _ in pairs(v84) do
            table.insert(t18, v85)
        end
    end

    return t18
end

function t1.getPlayers(p55) -- line: 648
    return p55:_getAll("player")
end

function t1.getItems(p56) -- line: 652
    return p56:_getAll("item")
end

function t1.getParts(p57) -- line: 656
    local t19 = {}

    if p57.activeTriggers.part then
        local part = p57.trackingTouchedTriggers.part

        for v86, _ in pairs(part) do
            table.insert(t19, v86)
        end
    else
        local PartBoundsInBox = p57.worldModel:GetPartBoundsInBox(p57.region.CFrame, p57.region.Size, p57.overlapParams.zonePartsIgnorelist)

        for _, v87 in pairs(PartBoundsInBox) do
            if p57:findPart(v87) then
                table.insert(t19, v87)
            end
        end
    end

    return t19
end

function t1.getRandomPoint(p58) -- line: 677
    local exactRegion = p58.exactRegion
    local Size, _CFrame = exactRegion.Size, exactRegion.CFrame
    local v88 = Random.new()
    local v89, v90, v91

    repeat
        v90 = _CFrame * CFrame.new(v88:NextNumber(-Size.X / 2, Size.X / 2), v88:NextNumber(-Size.Y / 2, Size.Y / 2), v88:NextNumber(-Size.Z / 2, Size.Z / 2))

        local v92

        v92, v91 = p58:findPoint(v90)

        if v92 then
            v89 = true
        end
    until v89

    return v90.Position, v91
end

function t1.setAccuracy(p59, p60) -- line: 696
    -- upvalues: enums (copy)
    local v93 = tonumber(p60)

    if v93 then
        if not enums.Accuracy.getName(v93) then
            error(("%s is an invalid enumId!"):format(v93))
        end
    else
        v93 = enums.Accuracy[p60]

        if not v93 then
            error(("'%s' is an invalid enumName!"):format(p60))
        end
    end

    p59.accuracy = v93
end

function t1.setDetection(p61, p62) -- line: 712
    -- upvalues: enums (copy)
    local v94 = tonumber(p62)

    if v94 then
        if not enums.Detection.getName(v94) then
            error(("%s is an invalid enumId!"):format(v94))
        end
    else
        v94 = enums.Detection[p62]

        if not v94 then
            error(("'%s' is an invalid enumName!"):format(p62))
        end
    end

    p61.enterDetection = v94
    p61.exitDetection = v94
end

function t1.trackItem(p63, p64) -- line: 729
    -- upvalues: Janitor (copy), Tracker (copy)
    local BasePart = p64:IsA("BasePart")
    local v95 = not BasePart and p64:FindFirstChildOfClass("Humanoid") and p64:FindFirstChild("HumanoidRootPart")

    assert(BasePart or v95, "Only BaseParts or Characters/NPCs can be tracked!")

    if p63.trackedItems[p64] then
        return
    end

    if p63.itemsToUntrack[p64] then
        p63.itemsToUntrack[p64] = nil
    end

    local destroy = p63.janitor:add(Janitor.new(), "destroy")
    local t20 = {
        janitor = destroy,
        item = p64,
        isBasePart = BasePart,
        isCharacter = v95
    }

    p63.trackedItems[p64] = t20
    destroy:add(p64.AncestryChanged:Connect(function() -- line: 754
        -- upvalues: p63 (copy), p64 (copy)
        if not p64:IsDescendantOf(game) then
            p63:untrackItem(p64)
        end
    end), "Disconnect")
    require(Tracker).itemAdded:Fire(t20)
end

function t1.untrackItem(p65, p66) -- line: 764
    -- upvalues: Tracker (copy)
    local v97 = p65.trackedItems[p66]

    if v97 then
        v97.janitor:destroy()
    end

    p65.trackedItems[p66] = nil
    require(Tracker).itemRemoved:Fire(v97)
end

function t1.bindToGroup(p67, p68) -- line: 775
    -- upvalues: ZoneController2 (copy)
    p67:unbindFromGroup();
    (ZoneController2.getGroup(p68) or ZoneController2.setGroup(p68))._memberZones[p67.zoneId] = p67
    p67.settingsGroupName = p68
end

function t1.unbindFromGroup(p69) -- line: 782
    -- upvalues: ZoneController2 (copy)
    if p69.settingsGroupName then
        local v98 = ZoneController2.getGroup(p69.settingsGroupName)

        if v98 then
            v98._memberZones[p69.zoneId] = nil
        end

        p69.settingsGroupName = nil
    end
end

function t1.relocate(p70) -- line: 792
    -- upvalues: CollectiveWorldModel (copy)
    if p70.hasRelocated then
        return
    end

    local v99 = require(CollectiveWorldModel).setupWorldModel(p70)

    p70.worldModel = v99
    p70.hasRelocated = true

    local container = p70.container

    if typeof(container) == "table" then
        container = Instance.new("Folder")

        for _, v100 in pairs(p70.zoneParts) do
            v100.Parent = container
        end
    end

    p70.relocationContainer = p70.janitor:add(container, "Destroy", "RelocationContainer")
    container.Parent = v99
end

function t1._onItemCallback(p71, p72, p73, p74, p75) -- line: 813
    local v101 = p71.onItemDetails[p74]

    if not v101 then
        v101 = {}
        p71.onItemDetails[p74] = v101
    end

    if #v101 == 0 then
        p71.itemsToUntrack[p74] = true
    end

    table.insert(v101, p74)
    p71:trackItem(p74)

    local function triggerCallback() -- line: 825
        -- upvalues: p71 (copy), p74 (copy), p75 (copy)
        p75()

        if p71.itemsToUntrack[p74] then
            p71.itemsToUntrack[p74] = nil
            p71:untrackItem(p74)
        end
    end

    local v102 = p71:findItem(p74) == p73
    local v103

    if v102 then
        p75()
        v103 = p71.itemsToUntrack[p74]
    else
        local connection

        connection = p71[p72]:Connect(function(p76) -- line: 838
            -- upvalues: p71 (copy), p74 (copy), p75 (copy), connection (ref)
            if not connection or p76 ~= p74 then
                return
            end

            connection:Disconnect()
            connection = nil
            p75()

            if p71.itemsToUntrack[p74] then
                p71.itemsToUntrack[p74] = nil
                p71:untrackItem(p74)
            end
        end)
    end

    if (not v102 or v103) and v102 then
        p71.itemsToUntrack[p74] = nil
        p71:untrackItem(p74)
    end
end

function t1.onItemEnter(p77, ...) -- line: 860
    p77:_onItemCallback("itemEntered", true, ...)
end

function t1.onItemExit(p78, ...) -- line: 864
    p78:_onItemCallback("itemExited", false, ...)
end

function t1.destroy(p79) -- line: 868
    p79:unbindFromGroup()
    p79.janitor:destroy()
end

t1.Destroy = t1.destroy

return t1
