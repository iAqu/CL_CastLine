-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SoundService = game:GetService("SoundService")

return function() -- line: 10
    -- upvalues: SoundService (copy)
    local Voices = SoundService:FindFirstChild("Voices")

    if not Voices then
        Voices = Instance.new("Folder")
        Voices.Name = "Voices"
        Voices.Archivable = false
        Voices.Parent = SoundService
    end

    return Voices
end
