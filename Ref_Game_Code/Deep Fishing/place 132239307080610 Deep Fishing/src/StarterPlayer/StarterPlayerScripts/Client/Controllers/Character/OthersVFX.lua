-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {}
local t2 = {
    "Fire",
    "Smoke",
    "Sparkles"
}
local t3 = { "ParticleEmitter", "Trail", "Beam" }

local function classOf(p1) -- line: 8
    -- upvalues: t2 (copy), t3 (copy)
    for _, v1 in ipairs(t3) do
        if p1:IsA(v1) then
            return "Transparency", NumberSequence.new(1)
        end
    end

    for _, v2 in ipairs(t2) do
        if p1:IsA(v2) then
            return "Enabled", false
        end
    end

    return nil, nil
end

function t1.Hides(p2) -- line: 22
    local v3 = p2.PlayerData:Get()
    local v4 = v3 and v3.Settings

    if type(v4) == "table" then
        return v4.OthersVFX == false
    end

    return false
end

function t1.Hold(_, p4, p5) -- line: 28
    -- upvalues: classOf (copy)
    if p4.Held[p5] then
        return
    end

    local v5, v6 = classOf(p5)

    if v5 then
        local t4 = {
            Property = v5,
            Wanted = p5[v5]
        }

        p4.Held[p5] = t4
        p5[v5] = v6
        t4.Watch = p5:GetPropertyChangedSignal(v5):Connect(function() -- line: 40
            -- upvalues: p5 (copy), v5 (copy), v6 (copy), t4 (copy)
            local v7 = p5[v5]

            if v7 ~= v6 then
                t4.Wanted = v7
                p5[v5] = v6
            end
        end)
    end
end

function t1.Release(_, p7, p8) -- line: 50
    local v8 = p7.Held[p8]

    if not v8 then
        return
    end

    v8.Watch:Disconnect()
    p7.Held[p8] = nil
    p8[v8.Property] = v8.Wanted
end

function t1.ReleaseAll(p9) -- line: 61
    for _, v9 in pairs(p9.Characters) do
        for v10 in pairs(v9.Held) do
            p9:Release(v9, v10)
        end
    end
end

function t1.HoldCharacter(p10, p11, p12) -- line: 69
    for _, descendant in ipairs(p12:GetDescendants()) do
        p10:Hold(p11, descendant)
    end
end

function t1.Drop(p13, p14) -- line: 75
    local v11 = p13.Characters[p14]

    if not v11 then
        return
    end

    p13.Characters[p14] = nil

    for _, v12 in pairs(v11.Held) do
        v12.Watch:Disconnect()
    end

    for _, v13 in ipairs(v11.Connections) do
        v13:Disconnect()
    end
end

function t1.Apply(p15) -- line: 89
    local v14 = p15:Hides()

    if v14 ~= p15.Hiding then
        p15.Hiding = v14

        if v14 then
            for v15, v16 in pairs(p15.Characters) do
                p15:HoldCharacter(v16, v15)
            end
        else
            p15:ReleaseAll()
        end
    end
end

function t1.Track(p16, p17) -- line: 104
    if p16.Characters[p17] or not p17:IsDescendantOf(game) then
        return
    end

    local t5 = {
        Held = {},
        Connections = {}
    }

    p16.Characters[p17] = t5
    table.insert(t5.Connections, p17.DescendantAdded:Connect(function(p18) -- line: 110
        -- upvalues: p16 (copy), t5 (copy)
        if p16.Hiding then
            p16:Hold(t5, p18)
        end
    end))
    table.insert(t5.Connections, p17.DescendantRemoving:Connect(function(p19) -- line: 115
        -- upvalues: p16 (copy), t5 (copy)
        p16:Release(t5, p19)
    end))
    table.insert(t5.Connections, p17.AncestryChanged:Connect(function() -- line: 118
        -- upvalues: p16 (copy), p17 (copy)
        if not p17:IsDescendantOf(game) then
            p16:Drop(p17)
        end
    end))

    if p16.Hiding then
        p16:HoldCharacter(t5, p17)
    end
end

function t1.Watch(p20, p21) -- line: 128
    -- upvalues: Players (copy)
    if p21 == Players.LocalPlayer then
        return
    end

    p20.PlayerConnections[p21] = p21.CharacterAdded:Connect(function(p22) -- line: 132
        -- upvalues: p20 (copy)
        p20:Track(p22)
    end)

    if p21.Character then
        p20:Track(p21.Character)
    end
end

function t1.Init(p23) -- line: 140
    -- upvalues: Players (copy)
    p23.Characters = {}
    p23.PlayerConnections = {}
    p23.Hiding = false
    Players.PlayerAdded:Connect(function(p24) -- line: 144
        -- upvalues: p23 (copy)
        p23:Watch(p24)
    end)
    Players.PlayerRemoving:Connect(function(p25) -- line: 147
        -- upvalues: p23 (copy)
        local v20 = p23.PlayerConnections[p25]

        if v20 then
            v20:Disconnect()
            p23.PlayerConnections[p25] = nil
        end
    end)

    for _, player in ipairs(Players:GetPlayers()) do
        p23:Watch(player)
    end

    p23.PlayerData:OnUpdate("Settings", function() -- line: 157
        -- upvalues: p23 (copy)
        p23:Apply()
    end)
    p23:Apply()
end

return t1
