-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t2 = {
    ["More Fish"] = true,
    ["Mutation Luck"] = true,
    ["Freeze Fish"] = true,
    ["Collect All"] = true
}

return {
    Server = function(p1) -- Server | line: 17
        -- upvalues: ReplicatedStorage (copy), t2 (copy)
        local self = setmetatable({}, {
            __mode = "k"
        })
        local ThrowCharges = p1.Events.Server("ThrowCharges")

        ThrowCharges:Connect(function(p2, p3, p4) -- line: 21
            -- upvalues: p1 (copy), self (copy), ThrowCharges (copy), ReplicatedStorage (copy), t2 (copy)
            if p3 == "Use" and type(p4) == "string" and t2[p4] then
                local elapsed = os.clock()

                if self[p2] and elapsed - self[p2] < 0.5 then
                    return
                end

                self[p2] = elapsed

                local Profile = p1.Server.ProfileStore:GetProfile(p2)

                if Profile then
                    local ThrowCharges2 = Profile.Data.ThrowCharges
                    local v2 = type(ThrowCharges2) == "table" and tonumber(ThrowCharges2[p4]) or 0

                    if not (v2 <= 0) then
                        local ThrowRod = require(ReplicatedStorage.Shared.Events.ThrowRod)

                        if ThrowRod.ApplyCharge then
                            local v4, v5 = ThrowRod.ApplyCharge(p2, p4)

                            if v4 then
                                ThrowCharges2[p4] = v2 - 1
                                Profile:Replicate({
                                    ThrowCharges = {
                                        [p4] = v2 - 1
                                    }
                                })
                                ThrowCharges:Fire(true, p2, "Used", p4)
                            elseif v5 == "Used" then
                                ThrowCharges:Fire(true, p2, "Used", p4)
                            end
                        end
                    end
                end
            end
        end)
    end
}
