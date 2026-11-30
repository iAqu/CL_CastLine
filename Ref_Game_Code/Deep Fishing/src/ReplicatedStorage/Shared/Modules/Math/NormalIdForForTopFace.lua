-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return function(p1) -- line: 1
    local v1 = 0
    local v2 = Enum.NormalId.Top

    for _, v3 in Enum.NormalId:GetEnumItems() do
        local Y = p1.CFrame:VectorToWorldSpace(Vector3.FromNormalId(v3)).Y

        if v1 < Y then
            v2 = v3
            v1 = Y
        end
    end

    return v2
end
