-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {}

t1.__index = t1

local t2 = {
    "BasePart",
    "Decal",
    "ParticleEmitter",
    "Trail",
    "Beam",
    "Fire",
    "Smoke",
    "Sparkles"
}
local t3 = {
    "Highlight",
    "BillboardGui",
    "SurfaceGui",
    "Light"
}

local function isAny(p1, p2) -- line: 13
    for _, v1 in ipairs(p2) do
        if p1:IsA(v1) then
            return true
        end
    end

    return false
end

local function switchOff(p3, p4) -- line: 22
    if p4.Enabled then
        p3.Off[p4] = true
        p4.Enabled = false
    end
end

function t1.new(p5) -- line: 29
    -- upvalues: t1 (copy)
    return (setmetatable({
        Alpha = 0,
        Token = 0,
        Islands = p5,
        Entries = {}
    }, t1))
end

function t1.Track(p6, p7, p8) -- line: 38
    -- upvalues: t2 (copy), t3 (copy)
    local t5 = {
        Character = p8,
        Faded = {},
        Switches = {},
        Off = {}
    }

    p6.Entries[p7] = t5

    local function add(p9) -- line: 41
        -- upvalues: p6 (copy), t5 (copy), t2 (copy), t3 (copy)
        local v2 = false
        local v3

        for _, v4 in ipairs(t2) do
            if p9:IsA(v4) then
                v3 = true
                v2 = true
                break
            end
        end

        if not v2 then
            v3 = false
        end

        if v3 then
            t5.Faded[p9] = true
            p9.LocalTransparencyModifier = p6.Alpha
        else
            local v5 = false
            local v6

            for _, v7 in ipairs(t3) do
                if p9:IsA(v7) then
                    v6 = true
                    v5 = true
                    break
                end
            end

            if not v5 then
                v6 = false
            end

            if v6 then
                t5.Switches[p9] = true

                if p9.Enabled then
                    t5.Off[p9] = true
                    p9.Enabled = false
                end
            end
        end
    end

    t5.Added = p8.DescendantAdded:Connect(add)

    for _, descendant in ipairs(p8:GetDescendants()) do
        local v8 = false
        local v9

        for _, v10 in ipairs(t2) do
            if descendant:IsA(v10) then
                v9 = true
                v8 = true
                break
            end
        end

        if not v8 then
            v9 = false
        end

        if v9 then
            t5.Faded[descendant] = true
            descendant.LocalTransparencyModifier = p6.Alpha
        else
            local v11 = false
            local v12

            for _, v13 in ipairs(t3) do
                if descendant:IsA(v13) then
                    v12 = true
                    v11 = true
                    break
                end
            end

            if not v11 then
                v12 = false
            end

            if v12 then
                t5.Switches[descendant] = true

                if descendant.Enabled then
                    t5.Off[descendant] = true
                    descendant.Enabled = false
                end
            end
        end
    end
end

function t1.Release(p10, p11, p12, p13) -- line: 56
    p12.Added:Disconnect()
    p10.Entries[p11] = nil

    if p13 then
        for v14 in pairs(p12.Off) do
            if p13.Enabled[v14] == false then
                p13.Enabled[v14] = true
            end
        end
    else
        for v15 in pairs(p12.Faded) do
            v15.LocalTransparencyModifier = 0
        end

        for v16 in pairs(p12.Off) do
            if v16.Parent then
                v16.Enabled = true
            end
        end
    end
end

function t1.Scan(p14) -- line: 77
    -- upvalues: Players (copy)
    local States = p14.Islands.States

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer then
            local v17 = States[player]
            local Character = player.Character
            local v18 = p14.Entries[player]

            if v18 and (v17 or v18.Character ~= Character) then
                p14:Release(player, v18, v17)
                v18 = nil
            end

            if v18 then
                for v19 in pairs(v18.Switches) do
                    if v19.Enabled then
                        v18.Off[v19] = true
                        v19.Enabled = false
                    end
                end
            elseif Character and not v17 then
                p14:Track(player, Character)
            end
        end
    end

    for v20, v21 in pairs(p14.Entries) do
        if v20.Parent ~= Players then
            p14:Release(v20, v21)
        end
    end
end

function t1.FadeTo(p15, p16, p17, p18) -- line: 105
    -- upvalues: RunService (copy)
    if p15.Fading then
        p15.Fading:Disconnect()
    end

    local Alpha = p15.Alpha
    local elapsed = os.clock()

    p15.Fading = RunService.Heartbeat:Connect(function() -- line: 111
        -- upvalues: p15 (copy), p16 (copy), p17 (copy), p18 (copy), Alpha (copy), elapsed (copy)
        local v23 = math.min((os.clock() - elapsed) / p17, 1)

        p15.Alpha = Alpha + (p16 - Alpha) * v23

        for _, v24 in pairs(p15.Entries) do
            for v25 in pairs(v24.Faded) do
                v25.LocalTransparencyModifier = p15.Alpha
            end
        end

        if v23 < 1 then
            return
        end

        p15.Fading:Disconnect()
        p15.Fading = nil

        if p18 then
            p18()
        end
    end)
end

function t1.Hide(p19) -- line: 130
    p19.Token += 1

    local Token = p19.Token

    p19:Scan()
    p19:FadeTo(1, 0.4)
    task.spawn(function() -- line: 135
        -- upvalues: p19 (copy), Token (copy)
        while true do
            task.wait(0.25)

            if Token == p19.Token then
                p19:Scan()
                continue
            end

            break
        end
    end)
end

function t1.Show(p20) -- line: 146
    p20.Token += 1
    p20:FadeTo(0, 0.6, function() -- line: 148
        -- upvalues: p20 (copy)
        local v26 = false

        for v27, v28 in pairs(p20.Entries) do
            local v29 = p20.Islands.States[v27]

            v26 = v26 or v29 ~= nil
            p20:Release(v27, v28, v29)
        end

        if v26 then
            p20.Islands:Reapply()
        end
    end)
end

return t1
