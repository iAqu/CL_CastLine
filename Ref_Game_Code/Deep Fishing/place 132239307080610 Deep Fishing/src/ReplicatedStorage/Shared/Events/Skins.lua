-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 13
        local self = setmetatable({}, {
            __mode = "k"
        })

        local function apply(p2, p3, p4, p5) -- line: 17
            -- upvalues: p1 (copy)
            p3.Data.SkinEquipped = p4
            p3.Data.SkinSerialEquipped = p5
            p3:Replicate({
                SkinEquipped = p4,
                SkinSerialEquipped = p5
            })
            p1.Server.Controllers.Fishing.Rod:GiveEquipped(p2, p3)
        end

        local function applyDisplay(p6, p7, p8, p9) -- line: 26
            -- upvalues: p1 (copy)
            p7.Data.SkinDisplayed = p8
            p7.Data.SkinDisplaySerial = p9
            p7:Replicate({
                SkinDisplayed = p8,
                SkinDisplaySerial = p9
            })
            p1.Server.Controllers.Fishing.Rod:GiveEquipped(p6, p7)
        end

        local function resolveCopy(p10, p11, p12) -- line: 36
            -- upvalues: p1 (copy)
            if type(p11) ~= "string" then
                return nil
            end

            local Skin = p1.Content.Item.Skin

            if Skin:Get(p11, true) then
                local v2 = tonumber(p12) or 0
                local v3 = if v2 ~= v2 or v2 < 0 or v2 == 1e999 then 0 else v2
                local v5 = math.floor(v3)

                if Skin:IsSerial(p11) and v5 <= 0 and not Skin:Owns(p10.Data, p11, 0) then
                    v5 = Skin:GetSerials(p10.Data, p11)[1] or 0
                end

                if Skin:Owns(p10.Data, p11, v5) then
                    return v5
                end
            end

            return nil
        end

        p1.Events.Server("Skins"):Connect(function(p13, p14, p15, p16) -- line: 59
            -- upvalues: p1 (copy), self (copy), apply (copy), applyDisplay (copy), resolveCopy (copy)
            if type(p14) ~= "string" then
                return
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p13)

            if Profile and not p1.Server.Controllers.Fishing.Fishing:IsCasting(p13) then
                local elapsed = os.clock()

                if not (elapsed - (self[p13] or 0) < 0.3) then
                    self[p13] = elapsed

                    if p14 == "Unequip" then
                        if (Profile.Data.SkinEquipped or "") ~= "" then
                            apply(p13, Profile, "", 0)
                        end
                    elseif p14 == "Equip" then
                        local v6 = resolveCopy(Profile, p15, p16)

                        if v6 and (Profile.Data.SkinEquipped ~= p15 or (Profile.Data.SkinSerialEquipped or 0) ~= v6) then
                            apply(p13, Profile, p15, v6)
                        end
                    elseif p14 == "StopDisplay" then
                        if (Profile.Data.SkinDisplayed or "") ~= "" then
                            applyDisplay(p13, Profile, "", 0)
                        end
                    elseif p14 == "Display" then
                        local v7 = resolveCopy(Profile, p15, p16)

                        if not v7 or Profile.Data.SkinDisplayed == p15 and (Profile.Data.SkinDisplaySerial or 0) == v7 then
                            return
                        end

                        applyDisplay(p13, Profile, p15, v7)
                    end
                end
            end
        end)
    end
}
