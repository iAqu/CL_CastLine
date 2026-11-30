-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ButtonR2 = Enum.KeyCode.ButtonR2

return {
    HeldTool = function(_) -- HeldTool | line: 11
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local v1 = Character:FindFirstChild("Magic Mirror")

        return if v1 and v1:IsA("Tool") then v1 else nil
    end,
    Stow = function(p2) -- Stow | line: 20
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and p2:HeldTool() then
            Humanoid:UnequipTools()
        end
    end,
    IsConsole = function(p3) -- IsConsole | line: 28
        return p3.Modules.Interaction.Device:Get() == "Console"
    end,
    ShowGuide = function(p4) -- ShowGuide | line: 32
        -- upvalues: ButtonR2 (copy)
        local InputGuide = p4.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "MagicMirror",
                Action = "open Teleporter",
                ControllerKey = ButtonR2
            })
        end
    end,
    HideGuide = function(p5) -- HideGuide | line: 40
        local InputGuide = p5.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Dismiss("MagicMirror")
        end
    end,
    Bind = function(p6, p7) -- Bind | line: 47
        for _, v2 in ipairs(p6.Connections) do
            v2:Disconnect()
        end

        table.clear(p6.Connections)
        table.insert(p6.Connections, p7.ChildAdded:Connect(function(p8) -- line: 53
            -- upvalues: p6 (copy)
            if p8:IsA("Tool") and p8.Name == "Magic Mirror" then
                if p6:IsConsole() then
                    p6:ShowGuide()
                else
                    p6.UI:Open("Teleport")
                end
            end
        end))
        table.insert(p6.Connections, p7.ChildRemoved:Connect(function(p9) -- line: 64
            -- upvalues: p6 (copy)
            if not p9:IsA("Tool") or p9.Name ~= "Magic Mirror" then
                return
            end

            p6:HideGuide()

            local Teleport = p6.UI:Get("Teleport")

            if Teleport and Teleport:IsOpened() then
                Teleport:Close()
            end
        end))
    end,
    Init = function(p10) -- Init | line: 76
        -- upvalues: Players (copy)
        p10.Connections = {}
        p10.ToolActivation:RegisterNamed("Magic Mirror", function() -- line: 79
            -- upvalues: p10 (copy)
            p10:HideGuide()
            p10.UI:Open("Teleport")
        end)

        local LocalPlayer = Players.LocalPlayer

        LocalPlayer.CharacterAdded:Connect(function(p11) -- line: 85
            -- upvalues: p10 (copy)
            p10:Bind(p11)
        end)

        if LocalPlayer.Character then
            p10:Bind(LocalPlayer.Character)
        end
    end
}
