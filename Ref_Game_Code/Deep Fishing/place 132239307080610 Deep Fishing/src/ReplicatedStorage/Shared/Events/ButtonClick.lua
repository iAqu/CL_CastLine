-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local AnalyticsService = game:GetService("AnalyticsService")
local RunService = game:GetService("RunService")
local t2 = {
    Shop = true,
    Index = true,
    Teleport = true,
    GroupReward = true,
    Party = true,
    Settings = true,
    Achievements = true,
    Quests = true,
    GiftInbox = true,
    EventNotify = true
}

return {
    Server = function(p1) -- Server | line: 28
        -- upvalues: AnalyticsService (copy), RunService (copy), t2 (copy)
        local t3 = {}

        game:GetService("Players").PlayerRemoving:Connect(function(p2) -- line: 31
            -- upvalues: t3 (copy)
            t3[p2] = nil
        end)
        p1.Events.Server("ButtonClick"):Connect(function(p3, p4) -- line: 35
            -- upvalues: t3 (copy), AnalyticsService (copy), RunService (copy), t2 (copy)
            if type(p4) ~= "string" or not t2[p4] then
                return
            end

            local v1 = t3[p3] or {}

            t3[p3] = v1

            local elapsed = os.clock()

            if v1[p4] and elapsed - v1[p4] < 1 then
                return
            end

            v1[p4] = elapsed

            local function v2() -- line: 47
                -- upvalues: p3 (copy), p4 (copy), AnalyticsService (copy)
                AnalyticsService:LogCustomEvent(p3, "ButtonClick", 1, {
                    [Enum.AnalyticsCustomFieldKeys.CustomField01.Name] = p4
                })
            end

            local ok, result = pcall(v2)

            if ok then
                if RunService:IsStudio() then
                    print(string.format("[ButtonClick] %s clicked %s", p3.Name, p4))
                end
            else
                warn(string.format("[ButtonClick] LogCustomEvent failed for %s: %s", p4, (tostring(result))))
            end
        end)
    end,
    Client = function(p5) -- Client | line: 65
        -- upvalues: t2 (copy)
        task.defer(function() -- line: 67
            -- upvalues: p5 (copy), t2 (copy)
            local function v3() -- line: 68
                -- upvalues: p5 (copy), t2 (copy)
                local TopbarPlus = p5.Vendors.TopbarPlus
                local t4 = {}

                local function hook(p6) -- line: 71
                    -- upvalues: t4 (copy), p5 (copy), t2 (copy)
                    if t4[p6] then
                        return
                    end

                    t4[p6] = true
                    p6.selected:Connect(function(p7) -- line: 76
                        -- upvalues: p6 (copy), p5 (copy), t2 (copy)
                        if p7 == "User" and t2[p6.name] then
                            p5.Events.Client("ButtonClick"):Fire(true, p6.name)
                        end
                    end)
                end

                TopbarPlus.iconAdded:Connect(hook)

                for _, v4 in pairs(TopbarPlus.getIcons()) do
                    if not t4[v4] then
                        t4[v4] = true
                        v4.selected:Connect(function(p8) -- line: 76
                            -- upvalues: v4 (copy), p5 (copy), t2 (copy)
                            if p8 == "User" and t2[v4.name] then
                                p5.Events.Client("ButtonClick"):Fire(true, v4.name)
                            end
                        end)
                    end
                end
            end

            local ok, result = pcall(v3)

            if not ok then
                warn(string.format("[ButtonClick] topbar hook failed: %s", (tostring(result))))
            end
        end)
    end
}
