-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    { "Windows", "Enchantment" },
    { "Interfaces", "MutationReroll" },
    { "Interfaces", "TrailRoll" },
    { "Interfaces", "AutoEnchant" }
}
local t2 = {
    { "Windows", "FishInspect" },
    { "Windows", "ChestInspect" },
    { "Windows", "BoatInspect" },
    { "Windows", "PetInspect" }
}

return {
    AnyOpen = function(_, p2, p3) -- AnyOpen | line: 24
        for _, v1 in ipairs(p3) do
            local v2 = p2:FindFirstChild(v1[1])
            local v3 = v2 and v2:FindFirstChild(v1[2])

            if v3 and v3:IsA("GuiObject") and v3.Visible then
                return true
            end
        end

        return false
    end,
    AnyPanelOpen = function(p4, p5) -- AnyPanelOpen | line: 35
        local Interfaces = p5:FindFirstChild("Interfaces")

        if Interfaces then
            for _, child in ipairs(Interfaces:GetChildren()) do
                if child:IsA("GuiObject") and child.Visible and not p4.StationPanels[child.Name] then
                    return true
                end
            end
        end

        return false
    end,
    Init = function(p6) -- Init | line: 49
        -- upvalues: Players (copy), t1 (copy), t2 (copy)
        p6.StationPanels = {}

        for _, v4 in ipairs(t1) do
            if v4[1] == "Interfaces" then
                p6.StationPanels[v4[2]] = true
            end
        end

        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local StreakHold = p6.Events.Client("StreakHold")

        task.spawn(function() -- line: 60
            -- upvalues: p6 (copy), PlayerGui (copy), StreakHold (copy), t1 (copy), t2 (copy)
            local v5 = false
            local v6 = false
            local n1 = (-1e999)

            while true do
                local elapsed = os.clock()

                if p6:AnyOpen(PlayerGui, t1) then
                    n1 = elapsed
                end

                local v7 = elapsed - n1 < 15

                if v7 ~= v6 then
                    v6 = v7
                    StreakHold:Fire(true, v7, "Station")
                end

                local v8 = p6:AnyOpen(PlayerGui, t2) or p6:AnyPanelOpen(PlayerGui) or p6.Modules.Interaction.Dialog.AnyActive()

                if v8 ~= v5 then
                    v5 = v8
                    StreakHold:Fire(true, v8, "Menu")
                end

                task.wait(0.25)
            end
        end)
    end
}
