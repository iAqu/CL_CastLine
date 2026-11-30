-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ButtonR2 = Enum.KeyCode.ButtonR2

return {
    HeldTool = function(_) -- HeldTool | line: 10
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local Inventory = Character:FindFirstChild("Inventory")

        return if Inventory and Inventory:IsA("Tool") then Inventory else nil
    end,
    Stow = function(p2) -- Stow | line: 19
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and p2:HeldTool() then
            Humanoid:UnequipTools()
        end
    end,
    IsConsole = function(p3) -- IsConsole | line: 27
        return p3.Modules.Interaction.Device:Get() == "Console"
    end,
    ShowGuide = function(p4) -- ShowGuide | line: 31
        -- upvalues: ButtonR2 (copy)
        local InputGuide = p4.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Inventory",
                Action = "open Inventory",
                ControllerKey = ButtonR2
            })
        end
    end,
    HideGuide = function(p5) -- HideGuide | line: 39
        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("Inventory")
        end
    end,
    Bind = function(p6, p7) -- Bind | line: 46
        for _, v1 in ipairs(p6.Connections) do
            v1:Disconnect()
        end

        table.clear(p6.Connections)
        table.insert(p6.Connections, p7.ChildAdded:Connect(function(p8) -- line: 52
            -- upvalues: p6 (copy)
            if p8:IsA("Tool") and p8.Name == "Inventory" then
                if p6:IsConsole() then
                    p6:ShowGuide()
                else
                    p6.UI:Open("Inventory")
                end
            end
        end))
        table.insert(p6.Connections, p7.ChildRemoved:Connect(function(p9) -- line: 63
            -- upvalues: p6 (copy)
            if not p9:IsA("Tool") or p9.Name ~= "Inventory" then
                return
            end

            p6:HideGuide()

            local Inventory = p6.UI:Get("Inventory")

            if Inventory and Inventory:IsOpened() then
                Inventory:Close()
            end
        end))
    end,
    Init = function(p10) -- Init | line: 75
        -- upvalues: Players (copy)
        p10.Connections = {}
        p10.ToolActivation:RegisterNamed("Inventory", function() -- line: 78
            -- upvalues: p10 (copy)
            p10:HideGuide()
            p10.UI:Open("Inventory")
        end)

        local LocalPlayer = Players.LocalPlayer

        LocalPlayer.CharacterAdded:Connect(function(p11) -- line: 84
            -- upvalues: p10 (copy)
            p10:Bind(p11)
        end)

        if LocalPlayer.Character then
            p10:Bind(LocalPlayer.Character)
        end
    end
}
