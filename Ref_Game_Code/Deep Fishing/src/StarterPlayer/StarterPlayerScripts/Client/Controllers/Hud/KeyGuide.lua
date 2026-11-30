-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    {
        Config = "MazeConfig",
        Data = "Maze"
    },
    {
        Config = "CaveConfig",
        Data = "Cave"
    },
    {
        Config = "VolcanoConfig",
        Data = "Volcano"
    },
    {
        Config = "JungleConfig",
        Data = "Jungle"
    }
}

return {
    Gate = function(p1, p2) -- Gate | line: 21
        -- upvalues: t1 (copy)
        for _, v1 in ipairs(t1) do
            local v2 = p1.Config[v1.Config]

            if v2 and v2.Key == p2 then
                return v1, v2
            end
        end

        return nil, nil
    end,
    Inserted = function(_, p4, p5) -- Inserted | line: 31
        local v3 = p5 and p5[p4.Data]

        if type(v3) == "table" then
            return v3.KeyInserted == true
        end

        return false
    end,
    KeeperName = function(_, p7) -- KeeperName | line: 37
        return "the " .. string.gsub(string.gsub(p7.Keeper, "^NPC_", ""), "(%l)(%u)", "%1 %2")
    end,
    HeldKeys = function(_, p9) -- HeldKeys | line: 44
        local t3 = {}

        if type(p9.FoundKeys) == "table" then
            for v4, v5 in pairs(p9.FoundKeys) do
                if v5 == true then
                    t3[v4] = true
                end
            end
        end

        for _, v6 in pairs(p9.Inventory or {}) do
            if type(v6) == "table" and v6.Type == "Key" and type(v6.Name) == "string" then
                t3[v6.Name] = true
            end
        end

        return t3
    end,
    Check = function(p10, p11) -- Check | line: 62
        if type(p11) ~= "table" then
            return
        end

        local v7 = p10:HeldKeys(p11)

        p10.Held = v7

        local v8 = p10.Seen ~= false
        local v9 = if v8 then p10.Seen else {}
        local P05 = p10.Config.PolishConfig.P05

        for v10, v11 in pairs(v7) do
            if v11 == true and not v9[v10] then
                v9[v10] = true

                local v12, v13 = p10:Gate(v10)

                if v8 and v12 and P05.Enabled and not p10:Inserted(v12, p11) then
                    p10.Utils.Messaging.Notification({
                        Style = "Reward",
                        Text = string.format(P05.FoundFormat, v10, p10:KeeperName(v13), p10.Config.WorldsConfig.DisplayNameOf(v13.World) or v13.World),
                        Duration = P05.FoundDuration
                    })
                end
            end
        end

        p10.Seen = v9
    end,
    StopBeam = function(p12) -- StopBeam | line: 89
        if p12.Beam then
            p12.Beam = false
            p12.Controllers.UserGuide:ClearPath("KeyGuide")
        end
    end,
    StartBeam = function(p13, p14) -- StartBeam | line: 97
        local UserGuide = p13.Controllers.UserGuide

        UserGuide:PathTo("KeyGuide", p14, false)

        if not UserGuide:HasPath("KeyGuide") then
            return false
        end

        p13.Beam = {
            Shown = 0
        }

        return true
    end,
    EquippedKey = function(p15, p16) -- EquippedKey | line: 108
        local Backpack = p15.Controllers.Backpack
        local v14 = Backpack and rawget(Backpack, "EquippedGUID")

        if type(v14) == "string" then
            local v15 = p16 and p16.Inventory and p16.Inventory[v14]

            if type(v15) ~= "table" then
                local ToolActivation = rawget(Backpack, "ToolActivation")
                local v16 = ToolActivation and ToolActivation:ResolveSlot(v14)

                v15 = v16 and v16.ItemData
            end

            if type(v15) == "table" and v15.Type == "Key" and type(v15.Name) == "string" then
                return v15.Name
            end
        end

        return nil
    end,
    Pending = function(p17, p18) -- Pending | line: 127
        -- upvalues: t1 (copy)
        local Held = p17.Held

        if Held and p18 then
            local World = p18.World

            for _, v17 in ipairs(t1) do
                local v18 = p17.Config[v17.Config]
                local v19 = v18 and p17.Config.WorldsConfig.Get(v18.World)

                if v19 and v19.UIName == World and Held[v18.Key] == true and not p17:Inserted(v17, p18) then
                    return v17, v18
                end
            end
        end

        return nil, nil
    end,
    KeeperPosition = function(p19, p20) -- KeeperPosition | line: 143
        local v20 = p19.Modules.World.WorldFolder.Interactable(p20.Keeper)

        if v20 then
            if v20:IsA("BasePart") then
                return v20.Position
            end

            local v21 = v20:FindFirstChild("HumanoidRootPart", true)

            if v21 and v21:IsA("BasePart") then
                return v21.Position
            end

            if v20:IsA("Model") then
                return v20:GetPivot().Position
            end
        end

        return nil
    end,
    StepBeam = function(p21, _) -- StepBeam | line: 160
        local P05 = p21.Config.PolishConfig.P05
        local ThrowCinematic = p21.Controllers.ThrowCinematic
        local v22 = ThrowCinematic ~= nil and ThrowCinematic.Active == true
        local v23, v24

        if P05.Enabled then
            local v25 = p21.PlayerData:Get()

            v23, v24 = p21:Pending(v25)

            if v23 and p21:EquippedKey(v25) ~= v24.Key then
                v23 = nil
                v24 = nil
            end
        end

        local Beam = p21.Beam

        if Beam then
            if v23 and Beam.Key == v24.Key and p21.Controllers.UserGuide:HasPath("KeyGuide") then
                p21.Controllers.UserGuide:PathVisible("KeyGuide", not v22)
            else
                p21:StopBeam()
            end
        elseif v23 and not v22 then
            local v26 = p21:KeeperPosition(v24)

            if v26 and p21:StartBeam(v26) then
                p21.Beam.Key = v24.Key
            end
        end
    end,
    Init = function(p23) -- Init | line: 191
        -- upvalues: RunService (copy)
        p23.Seen = false
        p23.Held = false
        p23.Beam = false
        p23.PlayerData:OnUpdate("FoundKeys", function() -- line: 196
            -- upvalues: p23 (copy)
            p23:Check(p23.PlayerData:Get())
        end)
        p23.PlayerData:OnUpdate("Inventory", function() -- line: 199
            -- upvalues: p23 (copy)
            p23:Check(p23.PlayerData:Get())
        end)
        p23:Check(p23.PlayerData:Get())

        local n1 = 0

        RunService.Heartbeat:Connect(function(p24) -- line: 205
            -- upvalues: p23 (copy), n1 (ref)
            n1 += p24

            if n1 < 0.5 then
                return
            end

            local v27 = n1

            n1 = 0
            p23:StepBeam(v27)
        end)
    end
}
