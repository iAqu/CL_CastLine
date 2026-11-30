-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)

return function(p1) -- line: 27
    -- upvalues: Kit (copy)
    local D, B, Fx, Sets = p1.D, p1.B, p1.Fx, p1.Sets
    local Actor, STAND, FORWARD, RIGHT = p1.Actor, p1.STAND, p1.FORWARD, p1.RIGHT
    local UP, WATER_Y = p1.UP, p1.WATER_Y
    local v1 = Vector3.new(STAND.X, WATER_Y, STAND.Z) + FORWARD * 230
    local v2 = STAND - FORWARD * 9 + RIGHT * -4.5 + UP * 5.4
    local v3, v4
    local n1 = 0
    local n2 = 0

    p1.at(B.Leviathan - 0.3, function() -- line: 36
        -- upvalues: p1 (copy), Sets (copy), RIGHT (copy), UP (copy), WATER_Y (copy), v1 (copy), v3 (ref), v4 (ref), n1 (ref), n2 (ref), Kit (copy)
        v3 = Sets.Leviathan(p1, 2.6)

        local t1 = {}

        for i = 0, 8 do
            local v5 = i / 8
            local v6 = v5 * 600 + -300
            local v8 = math.sin(v5 * 3.141592653589793) * 275 + -110

            table.insert(t1, v1 + RIGHT * v6 + UP * v8)
        end

        v4 = Kit.path(t1, 30)

        for i = 2, #v4.Samples do
            local v10 = v4.Samples[i - 1]
            local v11 = v4.Samples[i]

            if n1 == 0 and v10.Y < WATER_Y and v11.Y >= WATER_Y then
                n1 = v4.Lengths[i]
            elseif n1 > 0 and n2 == 0 and v10.Y >= WATER_Y and v11.Y < WATER_Y then
                n2 = v4.Lengths[i]
            end
        end
    end, true)

    local v12 = false
    local v13 = false
    local t2 = {}

    p1.every(function(p2, _) -- line: 58
        -- upvalues: p1 (copy), D (copy), B (copy), Fx (copy), UP (copy), v3 (ref), v4 (ref), n1 (ref), n2 (ref), v12 (ref), v13 (ref), t2 (copy)
        local v14 = p2 - B.Leviathan
        local v15, v16

        if v14 < 0 or B.Return < p2 then
            v16 = true
        elseif v3 and v4 then
            v15 = n1 - 30 + v14 * 290
            v3.Pose(v4, v15, UP)

            if not v12 and n1 <= v15 then
                v12 = true

                local v17 = v4.At(n1)

                Fx:Breach(v17, 6, Color3.fromRGB(190, 120, 255))
                Fx:Mist(v17, 6, 16)
                Fx:Splash(v17, 5)
                p1.sfx("KrakenBreach", 0.85, 0.85)
                p1.sfx("CastImpact", 0.6, 0.45)
                D:Shake(0.01, 2)

                if v3.Head then
                    table.insert(t2, Fx:Pour(v3.Head, 5, 50))
                end
            end

            v16 = false
        else
            v16 = true
        end

        if v16 then
            return
        end

        if not v13 and v15 - v3.Length >= n2 then
            v13 = true
        end

        if v12 and not v13 and n2 > 0 and n2 <= v15 and #t2 < 2 then
            local v18 = v4.At(n2)

            Fx:Breach(v18, 5, Color3.fromRGB(190, 120, 255))
            Fx:Splash(v18, 5)
            Fx:Mist(v18, 6, 14)
            p1.sfx("CastImpact", 0.6, 0.5)
            table.insert(t2, true)
        end
    end)
    p1.at(B.Leviathan + 0.85, function() -- line: 91
        -- upvalues: p1 (copy)
        p1.sfx("WindWoosh", 0.7, 0.6)
        p1.sfx("KrakenFar", 0.5, 0.9)
    end)
    p1.at(B.Leviathan, function() -- line: 96
        -- upvalues: p1 (copy), B (copy), Actor (copy), STAND (copy), FORWARD (copy), UP (copy), v1 (copy)
        Actor:Place(CFrame.lookAt(STAND, STAND + FORWARD))
        Actor:Idle(0)
        Actor:Look(v1 + UP * 60)
        p1.at(B.Leviathan + 0.7, function() -- line: 100
            -- upvalues: Actor (copy)
            Actor:Hold({
                Root = { 0, 0, 0, 0, 0, 0.35 },
                Waist = { 10, 0, 0 }
            }, 1, 0.35)
        end)
        p1.at(B.Leviathan + 2.2, function() -- line: 104
            -- upvalues: Actor (copy)
            Actor:Release({
                "Root",
                "Waist"
            }, 0.5)
        end)
    end)

    local v19

    p1.shot(B.Leviathan, function(p4, p5) -- line: 109
        -- upvalues: FORWARD (copy), UP (copy), v1 (copy), v2 (copy), v3 (ref), v19 (ref), Kit (copy)
        local v20 = if not (v3 and v3.Head) then v1 + UP * 40 else v3.Head.Position
        local v21 = (v1 + UP * 74.25):Lerp(v20, 0.35)

        if v19 then
            v21 = v19:Lerp(v21, 1 - math.exp(-3 * (p5 or 0.016)))
        end

        v19 = v21

        local v24 = v2 + FORWARD * (2 * Kit.smooth(p4 / 2.6))

        return Kit.look(v24, v19) * Kit.handheld(p4, 0.5), 62
    end)
    p1.at(B.Return, function() -- line: 117
        -- upvalues: v3 (ref)
        if v3 then
            v3.Model:Destroy()
            v3 = nil
        end
    end)
end
