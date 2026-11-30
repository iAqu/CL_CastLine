-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local _ = game:GetService("RunService").Heartbeat
local Signal = require(script.Parent.Parent.Signal)
local Janitor = require(script.Parent.Parent.Janitor)
local t1 = {}

t1.__index = t1

local t2 = {}

t1.trackers = t2
t1.itemAdded = Signal.new()
t1.itemRemoved = Signal.new()
t1.bodyPartsToIgnore = {
    UpperTorso = true,
    LowerTorso = true,
    Torso = true,
    LeftHand = true,
    RightHand = true,
    LeftFoot = true,
    RightFoot = true
}

function t1.getCombinedTotalVolumes() -- line: 28
    -- upvalues: t2 (copy)
    local n1 = 0

    for v1, _ in pairs(t2) do
        n1 += v1.totalVolume
    end

    return n1
end

function t1.getCharacterSize(p1) -- line: 36
    local v3 = p1 and p1:FindFirstChild("Head")
    local v2 = p1 and p1:FindFirstChild("HumanoidRootPart")

    if v2 and v3 then
        local Y = (if v3:IsA("BasePart") then v3 else v2).Size.Y
        local Size = v2.Size

        return Size * Vector3.new(2, 2, 1) + Vector3.new(0, Y, 0), v2.CFrame * CFrame.new(0, Y / 2 - Size.Y / 2, 0)
    end

    return nil
end

function t1.new(p2) -- line: 52
    -- upvalues: Players (copy), Janitor (copy), t1 (copy), t2 (copy)
    local t3 = {}

    setmetatable(t3, t1)
    t3.name = p2
    t3.totalVolume = 0
    t3.parts = {}
    t3.partToItem = {}
    t3.items = {}
    t3.whitelistParams = nil
    t3.characters = {}
    t3.baseParts = {}
    t3.exitDetections = {}
    t3.janitor = Janitor.new()

    if p2 == "player" then
        local function updatePlayerCharacters() -- line: 68
            -- upvalues: t3 (copy), Players (copy)
            local t4 = {}

            for _, player in pairs(Players:GetPlayers()) do
                local Character = player.Character

                if Character then
                    t4[Character] = true
                end
            end

            t3.characters = t4
        end

        local function playerAdded(p3) -- line: 79
            -- upvalues: t3 (copy), updatePlayerCharacters (copy)
            local function charAdded(p4) -- line: 80
                -- upvalues: t3 (copy), updatePlayerCharacters (copy)
                local v4 = p4:WaitForChild("Humanoid", 3)

                if not v4 then
                    return
                end

                updatePlayerCharacters()
                t3:update()

                for _, child in pairs(v4:GetChildren()) do
                    if child:IsA("NumberValue") then
                        child.Changed:Connect(function() -- line: 87
                            -- upvalues: t3 (copy)
                            t3:update()
                        end)
                    end
                end
            end

            if p3.Character then
                charAdded(p3.Character)
            end

            p3.CharacterAdded:Connect(charAdded)
            p3.CharacterRemoving:Connect(function(p5) -- line: 98
                -- upvalues: t3 (copy)
                t3.exitDetections[p5] = nil
                t3.characters[p5] = nil
            end)
        end

        Players.PlayerAdded:Connect(playerAdded)

        for _, player in pairs(Players:GetPlayers()) do
            playerAdded(player)
        end

        Players.PlayerRemoving:Connect(function(_) -- line: 109
            -- upvalues: t3 (copy), updatePlayerCharacters (copy)
            updatePlayerCharacters()
            t3:update()
        end)
    elseif p2 == "item" then
        local function updateItem(p7, p8) -- line: 116
            -- upvalues: t3 (copy)
            if p7.isCharacter then
                t3.characters[p7.item] = p8
            elseif p7.isBasePart then
                t3.baseParts[p7.item] = p8
            end

            t3:update()
        end

        t1.itemAdded:Connect(function(p9) -- line: 124
            -- upvalues: t3 (copy)
            if p9.isCharacter then
                t3.characters[p9.item] = true
            elseif p9.isBasePart then
                t3.baseParts[p9.item] = true
            end

            t3:update()
        end)
        t1.itemRemoved:Connect(function(p10) -- line: 127
            -- upvalues: t3 (copy)
            t3.exitDetections[p10.item] = nil

            if p10.isCharacter then
                t3.characters[p10.item] = nil
            elseif p10.isBasePart then
                t3.baseParts[p10.item] = nil
            end

            t3:update()
        end)
    end

    t2[t3] = true
    task.defer(t3.update, t3)

    return t3
end

function t1._preventMultiFrameUpdates(p11, p12, ...) -- line: 140
    p11._preventMultiDetails = p11._preventMultiDetails or {}

    local v5 = p11._preventMultiDetails[p12]

    if not v5 then
        v5 = {
            calling = false,
            callsThisFrame = 0,
            updatedThisFrame = false
        }
        p11._preventMultiDetails[p12] = v5
    end

    v5.callsThisFrame += 1

    if v5.callsThisFrame ~= 1 then
        return true
    end

    local v6 = table.pack(...)

    task.defer(function() -- line: 155
        -- upvalues: p11 (copy), p12 (copy), v5 (ref), v6 (copy)
        local callsThisFrame = v5.callsThisFrame

        v5.callsThisFrame = 0

        if callsThisFrame > 1 then
            p11[p12](p11, unpack(v6))
        end
    end)

    return false
end

function t1.update(p13) -- line: 167
    -- upvalues: Janitor (copy), t1 (copy)
    if p13:_preventMultiFrameUpdates("update") then
        return
    end

    p13.totalVolume = 0
    p13.parts = {}
    p13.partToItem = {}
    p13.items = {}

    for v8, _ in pairs(p13.characters) do
        local v9 = t1.getCharacterSize(v8)

        if v9 then
            local v10 = v9.X * v9.Y * v9.Z

            p13.totalVolume += v10

            local v11 = p13.janitor:add(Janitor.new(), "destroy", "trackCharacterParts-" .. p13.name)

            local function updateTrackerOnParentChanged(p14) -- line: 187
                -- upvalues: p13 (copy), v11 (ref)
                local v12 = v11

                v12:add(p14.AncestryChanged:Connect(function() -- line: 188
                    -- upvalues: p14 (copy), p13 (copy), v11 (ref)
                    if p14:IsDescendantOf(game) or p14.Parent ~= nil or v11 == nil then
                        return
                    end

                    v11:destroy()
                    v11 = nil
                    p13:update()
                end), "Disconnect")
            end

            for _, child in pairs(v8:GetChildren()) do
                if child:IsA("BasePart") and not t1.bodyPartsToIgnore[child.Name] then
                    p13.partToItem[child] = v8
                    table.insert(p13.parts, child)

                    local connection = child.AncestryChanged:Connect(function() -- line: 188
                        -- upvalues: p13 (copy), v11 (ref), child (copy)
                        if child:IsDescendantOf(game) or child.Parent ~= nil or v11 == nil then
                            return
                        end

                        v11:destroy()
                        v11 = nil
                        p13:update()
                    end)

                    v11:add(connection, "Disconnect")
                end
            end

            local connection = v8.AncestryChanged:Connect(function() -- line: 188
                -- upvalues: p13 (copy), v8 (copy), v11 (ref)
                if v8:IsDescendantOf(game) or v8.Parent ~= nil or v11 == nil then
                    return
                end

                v11:destroy()
                v11 = nil
                p13:update()
            end)

            v11:add(connection, "Disconnect")
            table.insert(p13.items, v8)
        end
    end

    for v13, _ in pairs(p13.baseParts) do
        local Size = v13.Size
        local v14 = Size.X * Size.Y * Size.Z

        p13.totalVolume += v14
        p13.partToItem[v13] = v13
        table.insert(p13.parts, v13)
        table.insert(p13.items, v13)
    end

    p13.whitelistParams = OverlapParams.new()
    p13.whitelistParams.FilterType = Enum.RaycastFilterType.Whitelist
    p13.whitelistParams.MaxParts = #p13.parts
    p13.whitelistParams.FilterDescendantsInstances = p13.parts
end

return t1
