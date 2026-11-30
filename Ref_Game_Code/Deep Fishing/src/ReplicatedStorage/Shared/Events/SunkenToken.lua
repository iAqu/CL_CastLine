-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 5
        local self = setmetatable({}, {
            __mode = "k"
        })

        p1.Events.Server("SunkenToken"):Connect(function(p2, p3, p4) -- line: 8
            -- upvalues: p1 (copy), self (copy)
            if type(p3) ~= "string" then
                return
            end

            local elapsed = os.clock()

            if not (elapsed - (self[p2] or 0) < p1.Config.SunkenTokenConfig.ClaimCooldown) then
                self[p2] = elapsed

                local SunkenToken = p1.Server.Controllers.SunkenToken
                local Profile = p1.Server.ProfileStore:GetProfile(p2)

                if SunkenToken and Profile then
                    if p3 == "Activate" then
                        SunkenToken:Activate(p2, Profile)
                    elseif p3 == "Claim" and type(p4) == "string" and #p4 <= 64 then
                        SunkenToken:Claim(p2, Profile, p4)
                    end
                end
            end
        end)
    end
}
