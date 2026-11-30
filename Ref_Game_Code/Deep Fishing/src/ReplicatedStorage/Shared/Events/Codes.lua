-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Server = function(p1) -- Server | line: 7
        local DataStoreService = game:GetService("DataStoreService")
        local CodeList = require(game.ServerScriptService.Modules.CodeList)
        local self = setmetatable({}, {
            __mode = "k"
        })
        local self2 = setmetatable({}, {
            __mode = "k"
        })
        local result

        local function getStockStore() -- line: 15
            -- upvalues: DataStoreService (copy), result (ref)
            if result then
                return result
            end

            local function v3() -- line: 17
                -- upvalues: DataStoreService (copy)
                return DataStoreService:GetDataStore("CodeStock")
            end

            local ok, result2 = pcall(v3)

            if ok then
                result = result2
            else
                warn("code_stock_store: " .. tostring(result2))
            end

            return result
        end

        local function claimStock(p2, p3) -- line: 29
            -- upvalues: DataStoreService (copy), result (ref)
            if not result then
                local function v4() -- line: 17
                    -- upvalues: DataStoreService (copy)
                    return DataStoreService:GetDataStore("CodeStock")
                end

                local ok, result2 = pcall(v4)

                if ok then
                    result = result2
                else
                    warn("code_stock_store: " .. tostring(result2))
                end
            end

            local result2 = result

            if result2 then
                local v5

                local function v6() -- line: 35
                    -- upvalues: p2 (copy), p3 (copy), result2 (copy), v5 (ref)
                    result2:UpdateAsync(p3, function(p4) -- line: 36
                        -- upvalues: p2 (copy), v5 (ref)
                        v5 = nil

                        local v7 = tonumber(p4) or 0

                        if p2.Stock <= v7 then
                            return nil
                        end

                        v5 = v7 + 1

                        return v5
                    end)
                end

                local ok, result = pcall(v6)

                if ok then
                    if v5 then
                        return v5, nil
                    end

                    return nil, "SoldOut"
                end

                warn("code_stock_claim: " .. tostring(result))
            end

            return nil, "Unavailable"
        end

        local function readStock(p5, p6) -- line: 56
            -- upvalues: DataStoreService (copy), result (ref)
            if not result then
                local function v8() -- line: 17
                    -- upvalues: DataStoreService (copy)
                    return DataStoreService:GetDataStore("CodeStock")
                end

                local ok, result2 = pcall(v8)

                if ok then
                    result = result2
                else
                    warn("code_stock_store: " .. tostring(result2))
                end
            end

            local result2 = result

            if result2 then
                local GetAsync = result2.GetAsync
                local ok, result = pcall(GetAsync, result2, p6)

                if ok then
                    return (math.max(p5.Stock - (tonumber(result) or 0), 0))
                end

                warn("code_stock_read: " .. tostring(result))
            end

            return nil
        end

        local function collectGrants(p7, p8) -- line: 69
            -- upvalues: p1 (copy)
            local t5 = {}
            local t6 = {}

            if p7.Cash and p7.Cash > 0 then
                table.insert(t5, {
                    Type = "Currency",
                    Amount = p7.Cash
                })
                table.insert(t6, p1.Vendors.MoneyLib.HandleMoney(p7.Cash))
            end

            for _, v10 in ipairs(p7.Baits or {}) do
                local v11 = p1.Content.Item:FindInfo(v10.Name)

                if v11 then
                    table.insert(t5, {
                        Type = v11.Type,
                        Name = v11.Name,
                        Amount = v10.Amount
                    })
                    table.insert(t6, string.format("%dx %s", v10.Amount, v11.UIName or v11.Name))
                else
                    warn(string.format("code_bait_missing: %s (%s)", v10.Name, p8))
                end
            end

            for _, v13 in ipairs(p7.Potions or {}) do
                local v14 = p1.Config.PotionConfig.Get(v13.Name)

                if v14 then
                    local v15 = v13.Amount or 1

                    table.insert(t5, {
                        Type = "Potion",
                        Name = v13.Name,
                        Amount = v15
                    })
                    table.insert(t6, if v15 > 1 then string.format("%dx %s", v15, v14.DisplayName) else v14.DisplayName)
                else
                    warn(string.format("code_potion_missing: %s (%s)", v13.Name, p8))
                end
            end

            local t10 = {}

            for _, v17 in ipairs(p7.Skins or {}) do
                local v18 = p1.Content.Item:FindInfo(v17.Name)

                if v18 and v18.Type == "Skin" then
                    local t11 = {
                        Type = "Skin",
                        Name = v18.Name,
                        Amount = v17.Amount or 1
                    }

                    table.insert(t5, t11)
                    table.insert(t10, t11)
                else
                    warn(string.format("code_skin_missing: %s (%s)", v17.Name, p8))
                end
            end

            return t5, t6, t10
        end

        local function addSkinLines(p9, p10) -- line: 114
            -- upvalues: p1 (copy)
            for _, v19 in ipairs(p9) do
                if v19.Type == "Skin" then
                    local v20 = type(v19.Serials) == "table" and v19.Serials[1] or nil

                    table.insert(p10, p1.Content.Item.Skin:DisplayName(v19.Name, v20))
                end
            end
        end

        local function redeemSecret(p11, p12) -- line: 123
            -- upvalues: p1 (copy), collectGrants (copy), addSkinLines (copy)
            local SecretCodeConfig = p1.Config.SecretCodeConfig

            if type(p12) ~= "string" or #p12 > p1.Config.CodesConfig.MaxLength then
                return "Invalid"
            end

            local v21 = p1.Config.CodesConfig.Normalize(p12)

            if not SecretCodeConfig.IsValid(v21) then
                return "Invalid"
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p11)

            if not Profile then
                return nil
            end

            local v22 = Profile.Data.SecretCodeRedeemed == true

            if v21 == Profile.Data.SecretCode then
                if v22 then
                    return "AlreadyRedeemed"
                end

                local SecretCode, SecretCode2 = collectGrants(SecretCodeConfig.Reward, "SecretCode")

                if #SecretCode == 0 then
                    warn(string.format("code_grants_nothing: %s", "SecretCode"))

                    return "Invalid"
                end

                Profile.Data.SecretCodeRedeemed = true
                Profile:Replicate({
                    SecretCodeRedeemed = true
                })

                local v23 = p1.Server.Controllers.Economy.Reward:BulkGrand(p11, SecretCode) or {}
                local t12 = {}

                if SecretCodeConfig.Title then
                    table.insert(t12, string.format("\"%s\" Title", SecretCodeConfig.Title))
                end

                addSkinLines(v23, t12)

                for _, v24 in ipairs(SecretCode2) do
                    table.insert(t12, v24)
                end

                p1.Utils.Messaging.Notification({
                    Style = "Reward",
                    Duration = 8,
                    Sound = "CatchSecret",
                    Confetti = true,
                    Player = p11,
                    Text = "<rainbow>SECRET CODE</rainbow> CRACKED! " .. table.concat(t12, " + ")
                })

                return "Redeemed"
            end

            if v22 then
                return "Invalid"
            end

            return "SecretWrong"
        end

        local function redeem(p13, p14) -- line: 177
            -- upvalues: p1 (copy), CodeList (copy), claimStock (copy), readStock (copy), collectGrants (copy), addSkinLines (copy), redeemSecret (copy)
            local CodesConfig = p1.Config.CodesConfig
            local v25 = CodeList.Find(p14)

            if not v25 then
                return (redeemSecret(p13, p14))
            end

            if v25.Expired then
                return "Expired"
            end

            local Profile = p1.Server.ProfileStore:GetProfile(p13)

            if not Profile then
                return nil
            end

            if type(Profile.Data.Codes) ~= "table" then
                Profile.Data.Codes = {}
            end

            local v26 = CodesConfig.Normalize(v25.Code)

            if Profile.Data.Codes[v26] then
                if v25.Stock then
                    return "AlreadyRedeemed", {
                        Remaining = readStock(v25, v26),
                        Stock = v25.Stock
                    }
                end

                return "AlreadyRedeemed"
            end

            local v27, v28, v29 = collectGrants(v25, v25.Code)

            if #v27 == 0 then
                warn(string.format("code_grants_nothing: %s", v25.Code))

                return "Invalid"
            end

            local t13

            if v25.Stock then
                local v30, v31 = claimStock(v25, v26)

                if not v30 then
                    return v31, {
                        Remaining = 0,
                        Stock = v25.Stock
                    }
                end

                t13 = {
                    Remaining = v25.Stock - v30,
                    Stock = v25.Stock
                }

                if not Profile:IsActive() then
                    warn(string.format("code_stock_orphan: %s #%d user %d", v26, v30, p13.UserId))

                    return nil
                end

                for _, v32 in ipairs(v29) do
                    if v32.Amount == 1 and p1.Content.Item.Skin:IsSerial(v32.Name) then
                        v32.Serials = { v30 }
                    end
                end
            end

            Profile.Data.Codes[v26] = true
            Profile:Replicate({
                Codes = {
                    [v26] = true
                }
            })
            addSkinLines(p1.Server.Controllers.Economy.Reward:BulkGrand(p13, v27) or {}, v28)

            local v34 = "Code Redeemed: " .. table.concat(v28, " + ") .. "!"

            if t13 then
                v34 ..= " " .. CodesConfig.StockText(t13.Remaining, t13.Stock)
            end

            p1.Utils.Messaging.Notification({
                Style = "Reward",
                Duration = 6,
                Sound = "Magic_Logo",
                Confetti = true,
                Player = p13,
                Text = v34
            })

            return "Redeemed", t13
        end

        p1.Events.Server("Codes"):Connect(function(p15, p16) -- line: 253
            -- upvalues: p1 (copy), self (copy), self2 (copy), redeem (copy)
            local function reply(p17, p18) -- line: 254
                -- upvalues: p15 (copy), p1 (copy)
                p1.Events.Server("Codes"):Fire(true, p15, p17, p18)
            end

            local elapsed = os.clock()

            if self2[p15] or elapsed - (self[p15] or 0) < 1 then
                return reply("Cooldown")
            end

            self[p15] = elapsed
            self2[p15] = true

            local v35, v36, v37 = pcall(redeem, p15, p16)

            self2[p15] = nil

            if not v35 then
                warn("code_redeem_error: " .. tostring(v36))

                return reply("Unavailable")
            end

            if v36 then
                p1.Events.Server("Codes"):Fire(true, p15, v36, v37)
            end
        end)
    end,
    Client = function(p19) -- Client | line: 278
        p19.Events.Client("Codes"):Connect(function(p20, p21) -- line: 279
            -- upvalues: p19 (copy)
            local CodesConfig = p19.Config.CodesConfig
            local v38 = CodesConfig.Feedback[p20]

            if v38 and not v38.Success then
                local Text = v38.Text

                if p21 and type(p21.Remaining) == "number" and p21.Remaining > 0 then
                    Text ..= " " .. CodesConfig.StockText(p21.Remaining, p21.Stock)
                end

                p19.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Sound = "Error",
                    Text = Text
                })
            end
        end)
    end
}
