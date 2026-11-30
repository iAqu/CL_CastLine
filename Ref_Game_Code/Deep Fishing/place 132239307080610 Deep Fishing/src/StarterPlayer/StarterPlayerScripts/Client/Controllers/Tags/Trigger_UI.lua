-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Tag = script.Name
}

function t1.OnAdded(p1, p2) -- line: 8
    local Name = if p2.Name == "ProximityPrompt" then p2.Parent.Name else p2.Name

    p1.Modules.Interaction.Proximity.Register(p2)
    p2.Triggered:Connect(function(_) -- line: 13
        -- upvalues: p1 (copy), Name (copy)
        local v1 = p1.UI:Get(Name)

        if v1 and not v1:IsOpened() then
            v1:Open()
        end
    end)
end

function t1.OnRemoved(_, _) -- line: 28
end

function t1.Init(_) -- line: 32
end

return t1
