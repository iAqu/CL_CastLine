-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CrownFX = require(script.Parent.Parent:WaitForChild("CrownFX"))
local t1 = {
    Reveal = 5.6
}
local _ = {
    Pass = 0.6,
    Split = 1.4,
    Turn = 2.1,
    Back = 2.7,
    Breath = 3.7,
    Wave = 4.1,
    Button = 4.9
}
local t2 = {
    { 0, (Vector3.new(95, 2, -6)) },
    { 0.6, (Vector3.new(90, 2, -6)) },
    { 1.6, (Vector3.new(-140, 2, -6)) },
    { 1.7, (Vector3.new(-145, 3, -8)) },
    { 2, (Vector3.new(-70, 10, -95)) },
    { 2.1, (Vector3.new(-60, 10, -95)) },
    { 2.4, (Vector3.new(-25, 9, -110)) },
    { 2.7, (Vector3.new(5, 8, -90)) },
    { 3.7, (Vector3.new(0, 0.5, -2.5)) },
    { 4.1, (Vector3.new(0, 0.3, -1.5)) }
}
local t3 = {
    { 1.65, (Vector3.new(-1, 0, 0)) },
    { 1.85, (Vector3.new(0, 0, -1)) },
    { 2, (Vector3.new(1, 0, 0)) },
    { 2.1, (Vector3.new(1, 0, 0)) },
    { 2.4, (Vector3.new(0.7, 0, 0.7)) },
    { 2.7, (Vector3.new(0, 0, 1)) }
}
local t4 = {
    { 0, 0.3 },
    { 1.7, 0.3 },
    { 2.7, 0.3 },
    { 3.7, 0.21 }
}
local t5 = {
    { 0.45, 0 },
    { 0.6, 1 },
    { 1.6, 1 },
    { 1.7, 0 },
    { 2, 0 },
    { 2.15, 1.2 },
    { 3.7, 1.1 },
    { 3.9, 0.12 },
    { 4.1, 0.12 },
    { 4.9, 1 }
}
local _ = {
    Time = 0.7,
    Width = 0.12,
    Last = 1.15,
    Flash = 0.8
}
local _ = {
    Side = 45
}
local _ = {
    Rate = 2.5
}
local _ = {
    Dolly = 0.05
}
local v1 = Color3.new(1, 1, 1)

function t1.Start(p1) -- line: 76
    local Kit = p1.Kit

    p1.Boss:PlayEventSound(p1.View, "Far", 1, 0.55)

    if p1.School then
        p1.School:Lure(Kit.World(p1, (Vector3.new(45, 0, 0))), nil, {
            Hold = true
        })
    end

    Kit.Tug(p1, (Vector3.new(1.5, 0, 0)))
    p1.Grade = 0.85
end

function t1.Step(p2, p3, _) -- line: 86
    -- upvalues: CrownFX (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    local Kit, View = p2.Kit, p2.View

    for v2, v3 in ipairs({ 0.7, 1, 1.3 }) do
        if Kit.Cue(p2, "Shimmer" .. v2, v3) then
            Kit.Play(p2, "Twinkle", 0.85 + 0.1 * v2, 0.35)
        end
    end

    if Kit.Cue(p2, "Follow", 0.9) then
        Kit.Tug(p2, (Vector3.new(-2, 0, 0)))
    end

    if Kit.Cue(p2, "Split", 1.4) then
        if p2.School then
            local Hang = p2.Hang

            p2.School:Scatter(Hang, 2.5, function(_, p6) -- line: 101
                -- upvalues: p2 (copy), Kit (copy), Hang (copy)
                if p6.Y >= Hang.Y then
                    return (Kit.Dir(p2, (Vector3.new(-1, 0.6, -0.3))))
                end

                return (Kit.Dir(p2, (Vector3.new(1, -0.6, -0.3))))
            end)
        end

        p2.Boss:PlayEventSound(View, "Far", 0.95, 0.7)
        Kit.Tug(p2, (Vector3.new(0, 1.5, 0)))
    end

    if Kit.Cue(p2, "Turn", 2.1) then
        p2.Boss:PlayEventSound(View, "Crest", 0.9, 0.7)
    end

    if Kit.Cue(p2, "Back", 2.7) then
        Kit.Dolly(p2, 0.05)

        local Crown = View.Crown

        if Crown and Crown.Shed then
            Kit.Emit(Crown.Shed, 10)
        end
    end

    if Kit.Cue(p2, "Pearls", 3.2) then
        local Crown = View.Crown

        if Crown and Crown.Shed then
            Kit.Emit(Crown.Shed, 8)
        end
    end

    if Kit.Cue(p2, "Wave", 4.1) then
        local t6 = {}
        local n1 = 1e999
        local n2 = (-1e999)

        for _, v4 in ipairs(View.Rig.Glow or {}) do
            local v5 = (v4.Part.Position - p2.Hang):Dot(p2.Far)

            n1 = math.min(n1, v5)
            n2 = math.max(n2, v5)
            table.insert(t6, {
                Entry = v4,
                Along = v5,
                Crown = string.find(v4.Part.Name, "Crown") ~= nil
            })
        end

        for _, v6 in ipairs(t6) do
            if v6.Crown then
                v6.Along = 1.15
            else
                v6.Along = (v6.Along - n1) / math.max(n2 - n1, 0.001)
            end
        end

        p2.Lights = t6
        p2.WaveAt = p3

        if View.Crown then
            CrownFX.Roar(View)
        end

        p2.Boss:PlayEventSound(View, "Crest", 1, 0.9)
        Kit.Play(p2, "Twinkle", 0.75, 0.5)
        Kit.Tug(p2, (Vector3.new(0, -5, 0)))

        if p2.Cinematic then
            p2.Cinematic.BiteTwangAt = os.clock()
        end

        p2.Grade = 1
    end

    if Kit.Cue(p2, "Button", 4.9) then
        p2.Grade = 0.55
    end

    local v9 = if p3 < 1.65 then Vector3.new(-1, 0, 0) elseif p3 >= 2.7 then Vector3.new(0, 0, 1) else Kit.Track(t3, p3)
    local v10 = Kit.Track(t4, p3)

    if p3 >= 4.1 then
        v10 += (p2.FishScale - v10) * Kit.Smooth((p3 - 4.1 - 0.2) / 0.7)
    end

    local v11 = Kit.Track(t2, p3)
    local v12 = 58 * v10

    return {
        Mouth = Vector3.new(v11.X, math.min(v11.Y, (math.max(p2.Headroom - v12, 0))), v11.Z),
        Nose = v9,
        Scale = v10,
        Fade = Kit.Smooth((p3 - 2.1) / 0.7),
        Glow = Kit.Track(t5, p3),
        Wave = 1 - Kit.Smooth((p3 - 4.9 + 0.3) / 0.6)
    }
end

function t1.AfterPose(p7) -- line: 175
    -- upvalues: t5 (copy), v1 (copy)
    local Lights = p7.Lights

    if not Lights then
        return
    end

    local Clock = p7.Clock
    local v17 = math.clamp(p7.Kit.Track(t5, Clock), 0, 1)
    local v18 = (Clock - p7.WaveAt) / 0.7 * 1.27

    for _, v19 in ipairs(Lights) do
        local Entry = v19.Entry
        local v21 = math.exp(-((v19.Along - v18) / 0.12) ^ 2)
        local v22 = if v19.Along <= v18 then 1 else v17
        local v23 = Entry.Dim:Lerp(Entry.Color, (math.max(v22, v17)))

        Entry.Part.Color = v23:Lerp(v1, (math.clamp(v21 * 0.8, 0, 1)))
    end
end

return t1
