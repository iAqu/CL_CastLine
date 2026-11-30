-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

return {
    Handle = function(p1, p2) -- Handle | line: 9
        if not p2.Name then
            error("No command name")
        end

        if p1[p2.Name] and rawget(p1[p2.Name], "Run") then
            return p1[p2.Name]:Run(p2)
        end
    end,
    FilterRegistry = function(p3, p4) -- FilterRegistry | line: 21
        -- upvalues: Players (copy)
        local v2 = p4 and p4.Registry

        if not v2 then
            return
        end

        local LocalPlayer = Players.LocalPlayer

        for i = #v2.CommandsArray, 1, -1 do
            local v3 = v2.CommandsArray[i]

            if not p3.Config.CMDR:CanRun(LocalPlayer, v3.Name) then
                table.remove(v2.CommandsArray, i)
                v2.Commands[v3.Name:lower()] = nil

                for _, v4 in ipairs(v3.Aliases or {}) do
                    v2.Commands[v4:lower()] = nil
                end
            end
        end
    end,
    AddMenuButton = function(p5, p6) -- AddMenuButton | line: 46
        local v5 = p5.UI:Get("Header")
        local v6 = os.clock() + 20

        while not v5 and os.clock() < v6 do
            task.wait(0.25)
            v5 = p5.UI:Get("Header")
        end

        if v5 then
            v5:AddMenuAction("Cmdr", function() -- line: 57
                -- upvalues: p6 (copy)
                p6:Toggle()
            end)
        else
            warn("[CMDR] no Header, the dropdown has no Commands button")
        end
    end,
    Init = function(p7) -- Init | line: 62
        -- upvalues: RunService (copy), ReplicatedStorage (copy), Players (copy)
        if p7.Config.CMDR:HasAnyCommand(Players.LocalPlayer) then
            task.spawn(function() -- line: 64
                -- upvalues: p7 (copy), ReplicatedStorage (copy)
                local CmdrClient = require(ReplicatedStorage:WaitForChild("CmdrClient"))

                p7:FilterRegistry(CmdrClient)
                p7:AddMenuButton(CmdrClient)
            end)
        end

        for _, descendant in pairs(script:GetDescendants()) do
            if descendant:IsA("ModuleScript") then
                RunService.Heartbeat:Wait()

                local v7 = require(descendant)

                setmetatable(v7, {
                    __index = p7
                })

                if rawget(v7, "Init") then
                    task.spawn(v7.Init, v7)
                end

                p7[descendant.Name] = v7
            end
        end

        p7.Events.Client("CMDR"):Connect(function(p8) -- line: 88
            -- upvalues: p7 (copy)
            p7:Handle(p8)
        end)
    end
}
