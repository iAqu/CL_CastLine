-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")

return {
    LastAt = {},
    Warned = false,
    Pulse = function(p1, p2) -- Pulse | line: 13
        -- upvalues: Debris (copy)
        local C16 = p1.Config.PolishConfig.C16
        local v1 = C16.Kinds[p2]

        if C16.Enabled and v1 then
            local elapsed = os.clock()

            if not (elapsed - (p1.LastAt[p2] or (-1e999)) < C16.MinGap) then
                p1.LastAt[p2] = elapsed

                local function v2() -- line: 25
                    -- upvalues: C16 (copy), v1 (copy), Debris (copy)
                    local HapticEffect = Instance.new("HapticEffect")

                    HapticEffect.Type = Enum.HapticEffectType[v1]
                    HapticEffect.Parent = workspace.CurrentCamera
                    HapticEffect:Play()
                    Debris:AddItem(HapticEffect, C16.Life)
                end

                local ok, result = pcall(v2)

                if not ok and not p1.Warned then
                    p1.Warned = true
                    warn(string.format("[Haptics] %s", (tostring(result))))
                end
            end
        end
    end
}
