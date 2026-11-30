-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    Lock = function(p1) -- Lock | line: 8
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return
        end

        if not p1.CharacterLocked then
            p1.CharacterLocked = true
            p1.SavedAutoRotate = Humanoid.AutoRotate
        end

        p1.Controllers.Character:Freeze()
        Humanoid.AutoRotate = false
    end,
    Unlock = function(p2) -- Unlock | line: 24
        -- upvalues: Players (copy)
        if p2.CharacterLocked then
            p2.CharacterLocked = false
            p2.Controllers.Character:Unfreeze()

            local Character = Players.LocalPlayer.Character
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                Humanoid.AutoRotate = p2.SavedAutoRotate ~= false
            end
        end
    end
}
