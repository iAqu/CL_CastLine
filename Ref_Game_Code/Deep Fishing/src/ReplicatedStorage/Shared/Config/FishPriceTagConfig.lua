-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Mode = "Everyone",
    Gamepass = "VIP"
}
local Mode

function t1.ShouldShow(p1) -- line: 43
    -- upvalues: t1 (copy), Mode (ref)
    local Mode2 = t1.Mode

    if Mode2 ~= "Disabled" then
        if Mode2 == "Everyone" then
            return true
        end

        if Mode2 == "Gamepass" then
            local v1 = p1 and p1.Gamepasses

            if type(v1) == "table" then
                return v1[t1.Gamepass] == true
            end

            return false
        end

        if Mode ~= Mode2 then
            Mode = Mode2
            warn(string.format("[FishPriceTagConfig] unknown Mode %q -- fish price tags hidden", Mode2))
        end
    end

    return false
end

return t1
