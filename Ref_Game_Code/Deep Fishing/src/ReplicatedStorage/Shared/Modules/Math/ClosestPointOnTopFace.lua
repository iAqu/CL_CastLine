-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local NormalIdForForTopFace = require(script.Parent.NormalIdForForTopFace)

return function(p1, p2) -- line: 3
    -- upvalues: NormalIdForForTopFace (copy)
    local v1 = NormalIdForForTopFace(p2)
    local v2 = v1.Value % 3
    local EnumItems = Enum.Axis:GetEnumItems()
    local v3 = EnumItems[(v2 + 1) % 3 + 1]
    local v4 = EnumItems[(v2 + 2) % 3 + 1]
    local v5 = Vector3.FromNormalId(v1)
    local v6 = Vector3.FromAxis(v3)
    local v7 = Vector3.FromAxis(v4)
    local v8 = p2.CFrame:PointToObjectSpace(p1)
    local v18 = math.abs((p2.Size:Dot(v5))) * 0.5 * v5 + math.clamp(v8:Dot(v6), -0.5 * p2.Size:Dot(v6), 0.5 * p2.Size:Dot(v6)) * v6 + math.clamp(v8:Dot(v7), -0.5 * p2.Size:Dot(v7), 0.5 * p2.Size:Dot(v7)) * v7

    return p2.CFrame:PointToWorldSpace(v18)
end
