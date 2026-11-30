-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Tag = script.Name
}

function t1.OnAdded(_, p2) -- line: 8
    local v1 = p2:FindFirstChildWhichIsA("Animation", true)

    if v1 then
        local v2 = p2:FindFirstChildWhichIsA("Animator", true)

        if v2 then
            local track = v2:LoadAnimation(v1)

            track.Looped = true
            track.Priority = Enum.AnimationPriority.Action4
            track:Play()
        end
    end
end

function t1.OnRemoved(_) -- line: 21
end

function t1.Init(_) -- line: 25
end

return t1
