-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Janitor = require(script.Parent.Janitor)
local _Enum = require(script.Parent.Enum)

require(script.Parent.Signal)

local Tracker = require(script.Tracker)
local CollectiveWorldModel = require(script.CollectiveWorldModel)
local enums = _Enum.enums
local Players = game:GetService("Players")
local t1 = {}
local n1 = 0
local t2 = {}
local t3 = {}
local t4 = {}
local t5 = {}
local t6 = {}
local t7 = {}
local n2 = 0
local RunService = game:GetService("RunService")
local Heartbeat = RunService.Heartbeat
local t8 = {}
local v1 = RunService:IsClient() and Players.LocalPlayer
local t10 = {
    player = Tracker.new("player"),
    item = Tracker.new("item")
}
local t9 = {}

t9.trackers = t10

local function dictLength(p1) -- line: 40
    local n3 = 0

    for _, _ in pairs(p1) do
        n3 += 1
    end

    return n3
end

local function fillOccupants(p2, p3, p4) -- line: 48
    local v2 = p2[p3]

    if not v2 then
        v2 = {}
        p2[p3] = v2
    end

    v2[p4] = p4:IsA("Player") and p4.Character or true
end

local t11 = {
    player = function(p5) -- line: 59
        -- upvalues: t1 (copy), n1 (ref), t9 (copy)
        return t9._getZonesAndItems("player", t1, n1, true, p5)
    end,
    localPlayer = function(p6) -- line: 62
        -- upvalues: t9 (copy), t10 (copy), v1 (copy)
        local t12 = {}
        local Character = v1.Character

        if Character then
            local v3 = t9.getTouchingZones(Character, true, p6, t10.player)

            for _, v4 in pairs(v3) do
                if v4.activeTriggers.localPlayer then
                    local v5 = t12[v4]

                    if not v5 then
                        v5 = {}
                        t12[v4] = v5
                    end

                    v5[v1] = v1:IsA("Player") and v1.Character or true
                end
            end
        end

        return t12
    end,
    item = function(p7) -- line: 76
        -- upvalues: t1 (copy), n1 (ref), t9 (copy)
        return t9._getZonesAndItems("item", t1, n1, true, p7)
    end
}

function t9._registerZone(p8) -- line: 84
    -- upvalues: Janitor (copy), t3 (copy), t9 (copy)
    t3[p8] = true

    local destroy = p8.janitor:add(Janitor.new(), "destroy")

    p8._registeredJanitor = destroy
    destroy:add(p8.updated:Connect(function() -- line: 88
        -- upvalues: t9 (copy)
        t9._updateZoneDetails()
    end), "Disconnect")
    t9._updateZoneDetails()
end

function t9._deregisterZone(p9) -- line: 94
    -- upvalues: t3 (copy), t9 (copy)
    t3[p9] = nil
    p9._registeredJanitor:destroy()
    p9._registeredJanitor = nil
    t9._updateZoneDetails()
end

function t9._registerConnection(p10, p11) -- line: 101
    -- upvalues: t1 (copy), t2 (copy), n2 (ref), t9 (copy), t11 (copy)
    local activeTriggers = p10.activeTriggers
    local n4 = 0

    for _, _ in pairs(activeTriggers) do
        n4 += 1
    end

    n2 += 1

    if n4 == 0 then
        t1[p10] = true
        t9._updateZoneDetails()
    end

    local v6 = t2[p11]

    t2[p11] = v6 and v6 + 1 or 1
    p10.activeTriggers[p11] = true

    if p10.touchedConnectionActions[p11] then
        p10:_formTouchedConnection(p11)
    end

    if t11[p11] then
        t9._formHeartbeat(p11)
    end
end

function t9.updateDetection(p12) -- line: 121
    -- upvalues: Tracker (copy), enums (copy)
    local t13 = {
        enterDetection = "_currentEnterDetection",
        exitDetection = "_currentExitDetection"
    }

    for v8, v9 in pairs(t13) do
        local v10 = p12[v8]
        local v11 = Tracker.getCombinedTotalVolumes()

        if v10 == enums.Detection.Automatic then
            v10 = if v11 > 729000 then enums.Detection.Centre else enums.Detection.WholeBody
        end

        p12[v9] = v10
    end
end

function t9._formHeartbeat(p13) -- line: 140
    -- upvalues: enums (copy), t1 (copy), Heartbeat (copy), t8 (copy), t9 (copy), t11 (copy)
    if t8[p13] then
        return
    end

    local n5 = 0

    t8[p13] = Heartbeat:Connect(function() -- line: 150
        -- upvalues: p13 (copy), n5 (ref), enums (copy), t1 (copy), t9 (copy), t11 (copy)
        local elapsed = os.clock()

        if not (n5 <= elapsed) then
            return
        end

        local accuracy, _currentEnterDetection

        for v12, _ in pairs(t1) do
            if v12.activeTriggers[p13] then
                local accuracy2 = v12.accuracy

                if accuracy == nil or accuracy2 < accuracy then
                    accuracy = accuracy2
                end

                t9.updateDetection(v12)

                local _currentEnterDetection2 = v12._currentEnterDetection

                if _currentEnterDetection == nil or _currentEnterDetection2 < _currentEnterDetection then
                    _currentEnterDetection = _currentEnterDetection2
                end
            end
        end

        local v13 = t11[p13](_currentEnterDetection)
        local t14 = {}
        local t15 = {}

        for v14, v15 in pairs(v13) do
            local v16 = v14.settingsGroupName and t9.getGroup(v14.settingsGroupName)

            if v16 and v16.onlyEnterOnceExitedAll == true then
                for v17, _ in pairs(v15) do
                    local v18 = t14[v14.settingsGroupName]

                    if not v18 then
                        v18 = {}
                        t14[v14.settingsGroupName] = v18
                    end

                    v18[v17] = v14
                end

                t15[v14] = v15
            end
        end

        for v19, v20 in pairs(t15) do
            local v21 = t14[v19.settingsGroupName]

            if v21 then
                for v22, _ in pairs(v20) do
                    local v23 = v21[v22]

                    if v23 and v23 ~= v19 then
                        v20[v22] = nil
                    end
                end
            end
        end

        local t16 = {
            {},
            {}
        }

        for v24, _ in pairs(t1) do
            if v24.activeTriggers[p13] then
                local accuracy2 = v24.accuracy
                local v25 = v13[v24] or {}
                local v26 = false

                for _, _ in pairs(v25) do
                    v26 = true
                    break
                end

                if v26 and accuracy < accuracy2 then
                    accuracy = accuracy2
                end

                local v27 = v24:_updateOccupants(p13, v25)

                t16[1][v24] = v27.exited
                t16[2][v24] = v27.entered
            end
        end

        local t17 = {
            "Exited",
            "Entered"
        }

        for v28, v29 in pairs(t16) do
            local v31 = p13 .. t17[v28]

            for v32, v33 in pairs(v29) do
                local v34 = v32[v31]

                if v34 then
                    for _, v35 in pairs(v33) do
                        v34:Fire(v35)
                    end
                end
            end
        end

        n5 = elapsed + enums.Accuracy.getProperty(accuracy)
    end)
end

function t9._deregisterConnection(p14, p15) -- line: 249
    -- upvalues: t1 (copy), t2 (copy), n2 (ref), t8 (copy), t9 (copy)
    n2 -= 1

    if t2[p15] == 1 then
        t2[p15] = nil

        local v36 = t8[p15]

        if v36 then
            t8[p15] = nil
            v36:Disconnect()
        end
    else
        t2[p15] -= 1
    end

    p14.activeTriggers[p15] = nil

    local activeTriggers = p14.activeTriggers
    local n6 = 0

    for _, _ in pairs(activeTriggers) do
        n6 += 1
    end

    if n6 == 0 then
        t1[p14] = nil
        t9._updateZoneDetails()
    end

    if p14.touchedConnectionActions[p15] then
        p14:_disconnectTouchedConnection(p15)
    end
end

function t9._updateZoneDetails() -- line: 271
    -- upvalues: t1 (copy), n1 (ref), t3 (copy), t4 (ref), t5 (ref), t6 (ref), t7 (ref)
    t4 = {}
    t5 = {}
    t6 = {}
    t7 = {}
    n1 = 0

    for v37, _ in pairs(t3) do
        local v38 = t1[v37]

        if v38 then
            n1 += v37.volume
        end

        for _, v40 in pairs(v37.zoneParts) do
            if v38 then
                table.insert(t4, v40)
                t5[v40] = v37
            end

            table.insert(t6, v40)
            t7[v40] = v37
        end
    end
end

function t9._getZonesAndItems(p16, p17, p18, p19, p20) -- line: 293
    -- upvalues: CollectiveWorldModel (copy), Players (copy), t9 (copy), t10 (copy)
    local v41 = p18

    if not p18 then
        local v42 = p18

        for v43, _ in pairs(p17) do
            v42 += v43.volume
            v41 = v42
        end
    end

    local t22 = {}
    local v44 = t10[p16]

    if v44.totalVolume < v41 then
        for _, v45 in pairs(v44.items) do
            local v46 = t9.getTouchingZones(v45, p19, p20, v44)

            for _, v47 in pairs(v46) do
                if not p19 or v47.activeTriggers[p16] then
                    local PlayerFromCharacter = if p16 == "player" then Players:GetPlayerFromCharacter(v45) else v45

                    if PlayerFromCharacter then
                        local v49 = t22[v47]

                        if not v49 then
                            v49 = {}
                            t22[v47] = v49
                        end

                        v49[PlayerFromCharacter] = PlayerFromCharacter:IsA("Player") and PlayerFromCharacter.Character or true
                    end
                end
            end
        end
    else
        for v50, _ in pairs(p17) do
            if not p19 or v50.activeTriggers[p16] then
                local PartBoundsInBox = CollectiveWorldModel:GetPartBoundsInBox(v50.region.CFrame, v50.region.Size, v44.whitelistParams)
                local t24 = {}

                for _, v56 in pairs(PartBoundsInBox) do
                    local v57 = v44.partToItem[v56]

                    if not t24[v57] then
                        t24[v57] = true
                    end
                end

                for v58, _ in pairs(t24) do
                    if p16 == "player" then
                        local PlayerFromCharacter = Players:GetPlayerFromCharacter(v58)

                        if v50:findPlayer(PlayerFromCharacter) then
                            local v59 = t22[v50]

                            if not v59 then
                                v59 = {}
                                t22[v50] = v59
                            end

                            v59[PlayerFromCharacter] = PlayerFromCharacter:IsA("Player") and PlayerFromCharacter.Character or true
                        end
                    elseif v50:findItem(v58) then
                        local v60 = t22[v50]

                        if not v60 then
                            v60 = {}
                            t22[v50] = v60
                        end

                        v60[v58] = v58:IsA("Player") and v58.Character or true
                    end
                end
            end
        end
    end

    return t22
end

function t9.getZones() -- line: 354
    -- upvalues: t3 (copy)
    local t25 = {}

    for v61, _ in pairs(t3) do
        table.insert(t25, v61)
    end

    return t25
end

function t9.getTouchingZones(p21, p22, p23, p24) -- line: 374
    -- upvalues: Tracker (copy), CollectiveWorldModel (copy), enums (copy), t4 (ref), t5 (ref), t6 (ref), t7 (ref)
    local v62

    if p24 then
        v62 = p24.exitDetections[p21]
        p24.exitDetections[p21] = nil
    end

    local v63 = v62 or p23
    local BasePart = p21:IsA("BasePart")
    local v64 = not BasePart
    local v65 = {}
    local Size, CFrame

    if BasePart then
        Size = p21.Size
        CFrame = p21.CFrame
        table.insert(v65, p21)
    elseif v63 == enums.Detection.WholeBody then
        Size, CFrame = Tracker.getCharacterSize(p21)
        v65 = p21:GetChildren()
    else
        local HumanoidRootPart = p21:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            Size = HumanoidRootPart.Size
            CFrame = HumanoidRootPart.CFrame
            table.insert(v65, HumanoidRootPart)
        end
    end

    if not (Size and CFrame) then
        return {}
    end

    local v66 = p22 and t4 or t6
    local v67 = p22 and t5 or t7
    local v68 = OverlapParams.new()

    v68.FilterType = Enum.RaycastFilterType.Whitelist
    v68.MaxParts = #v66
    v68.FilterDescendantsInstances = v66

    local t26 = {}
    local t27 = {}
    local PartBoundsInBox = CollectiveWorldModel:GetPartBoundsInBox(CFrame, Size, v68)
    local t28 = {}

    for _, v69 in pairs(PartBoundsInBox) do
        local v70 = v67[v69]

        if v70 and v70.allZonePartsAreBlocks then
            t27[v70] = true
            t26[v69] = v70
        else
            table.insert(t28, v69)
        end
    end

    local v71 = #t28

    if v71 > 0 then
        local v72 = OverlapParams.new()

        v72.FilterType = Enum.RaycastFilterType.Whitelist
        v72.MaxParts = v71
        v72.FilterDescendantsInstances = t28

        local n7 = 0

        for _, v73 in pairs(v65) do
            if v73:IsA("BasePart") and not (v64 and Tracker.bodyPartsToIgnore[v73.Name]) then
                local PartsInPart = CollectiveWorldModel:GetPartsInPart(v73, v72)
                local v74 = n7
                local v75 = false

                for _, v76 in pairs(PartsInPart) do
                    if not t26[v76] then
                        local v77 = v67[v76]

                        if v77 then
                            t27[v77] = true
                            t26[v76] = v77
                            v74 += 1
                        end

                        if v74 == v71 then
                            n7 = v74
                            v75 = true
                            break
                        end
                    end

                    n7 = v74
                end

                if v75 then
                    break
                end
            end
        end
    end

    local t29 = {}
    local _currentExitDetection

    for v78, _ in pairs(t27) do
        if _currentExitDetection == nil or v78._currentExitDetection < _currentExitDetection then
            _currentExitDetection = v78._currentExitDetection
        end

        table.insert(t29, v78)
    end

    if _currentExitDetection and p24 then
        p24.exitDetections[p21] = _currentExitDetection
    end

    return t29, t26
end

local t30 = {}

function t9.setGroup(p25, p26) -- line: 491
    -- upvalues: t30 (copy)
    local v79 = t30[p25]

    if not v79 then
        v79 = {}
        t30[p25] = v79
    end

    v79.onlyEnterOnceExitedAll = true
    v79._name = p25
    v79._memberZones = {}

    if typeof(p26) == "table" then
        for v80, v81 in pairs(p26) do
            v79[v80] = v81
        end
    end

    return v79
end

function t9.getGroup(p27) -- line: 515
    -- upvalues: t30 (copy)
    return t30[p27]
end

local v82
local v83 = string.format("ZonePlus%sContainer", if RunService:IsClient() then "Client" else "Server")

function t9.getWorkspaceContainer() -- line: 521
    -- upvalues: v82 (ref), v83 (copy)
    local v84 = v82 or workspace:FindFirstChild(v83)

    if not v84 then
        v84 = Instance.new("Folder")
        v84.Name = v83
        v84.Parent = workspace
        v82 = v84
    end

    return v84
end

return t9
