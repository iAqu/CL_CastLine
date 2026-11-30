-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Tag = script.Name
}

function t1.OnAdded(p1, p2) -- line: 8
    if p2:IsA("BillboardGui") then
        local Visuals = p1.Utils.Text.Visuals
        local v1 = p2:WaitForChild("Rarity", 5)

        if not p2:IsDescendantOf(game) then
            return
        end

        if v1 and v1:IsA("TextLabel") and Visuals.HasRamp(v1.Text) then
            Visuals.PaintRarity(v1, v1.Text)
        end

        local v2 = p2:WaitForChild("Mutation", 5)

        if p2:IsDescendantOf(game) and v2 and v2:IsA("TextLabel") then
            Visuals.PaintMutation(v2, v2.Text)
        end
    end
end

function t1.OnRemoved(p3, p4) -- line: 32
    local Visuals = p3.Utils.Text.Visuals

    for _, v3 in ipairs({ "Rarity", "Mutation" }) do
        local v4 = p4:FindFirstChild(v3)

        if v4 then
            Visuals.Clear(v4)
        end
    end
end

return t1
