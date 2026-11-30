-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local t1 = {}
local self = setmetatable({}, {
    __mode = "k"
})

local function unlockAll(p1, p2, p3) -- line: 16
    -- upvalues: self (copy)
    local elapsed = os.clock()

    if elapsed - (self[p2] or 0) < 0.5 then
        return
    end

    self[p2] = elapsed

    local Profile = p1.Server.ProfileStore:GetProfile(p2)

    if not Profile then
        return
    end

    local Inventory = Profile.Data.Inventory
    local t4 = {}
    local t5 = {}
    local n1 = 0
    local n2 = 0

    for v2, v3 in pairs(Inventory) do
        if type(v3) == "table" and v3.Type == "Fish" and p1.Modules.Items.Lock.IsLocked(v3) then
            local Name = v3.Name

            if type(Name) == "string" then
                if t5[Name] == nil then
                    t5[Name] = p1.Content.Item.Fish:Get(Name, true) or false
                end

                local v4 = t5[Name]

                if p3 then
                    if v4 and v4.Rarity == p3 then
                        if not v4.Relic and (v4.SellPrice or 0) <= 0 then
                            n2 += 1
                        elseif not p1.Services.Backpack:HasHideTag(p2, v3, Inventory) then
                            v3.Data.Locked = nil
                            t4[v2] = {
                                Data = {
                                    Locked = "__nil"
                                }
                            }
                            n1 += 1
                        end
                    end
                elseif v4 and not v4.Relic and (v4.SellPrice or 0) <= 0 then
                    n2 += 1
                elseif not p1.Services.Backpack:HasHideTag(p2, v3, Inventory) then
                    v3.Data.Locked = nil
                    t4[v2] = {
                        Data = {
                            Locked = "__nil"
                        }
                    }
                    n1 += 1
                end
            end
        end
    end

    if n1 > 0 then
        Profile:Replicate({
            Inventory = t4
        })
    end

    local v5 = if p3 then " " .. p3 else ""
    local v6 = if n1 > 0 or n2 > 0 then string.format("Unfavorited <font color=\"#FFC800\">%d</font>%s fish!", n1, v5) else string.format("No favorited%s fish", v5)

    if n2 > 0 then
        v6 ..= string.format(" %d must be unlocked by hand.", n2)
    end

    if Profile.Data.AutoLock ~= p1.Modules.Items.Lock.NONE_KEY then
        v6 ..= " Auto-lock is still on in Settings."
    end

    p1.Utils.Messaging.Notification({
        Duration = 3,
        Player = p2,
        Text = v6,
        Style = if n1 > 0 then "Success" else nil
    })
end

function t1.Server(p4) -- line: 82
    -- upvalues: Players (copy), TextChatService (copy), unlockAll (copy)
    p4.Events.Server("Lock"):Connect(function(p5, p6, p7) -- line: 83
        -- upvalues: p4 (copy), unlockAll (copy)
        if type(p6) ~= "string" then
            return
        end

        local Profile = p4.Server.ProfileStore:GetProfile(p5, nil, true)

        if Profile then
            if p6 == "AutoLock" then
                if p4.Modules.Items.Lock.IsOption(p7) then
                    Profile.Data.AutoLock = p7
                    Profile:Replicate({
                        AutoLock = p7
                    })
                end
            elseif p6 == "UnlockAll" then
                if p7 == "All" then
                    unlockAll(p4, p5)
                elseif type(p7) == "string" and p4.Config.RarityConfig.Get(p7) then
                    unlockAll(p4, p5, p7)
                end
            elseif p6 == "Toggle" and type(p7) == "string" then
                local v7, v8 = p4.Services.Backpack:CanUseItem(p5, p7, {
                    ExpectedType = "Fish",
                    AllowLocked = true
                })

                if v7 then
                    if type(v8.Data) ~= "table" then
                        v8.Data = {}
                    end

                    if p4.Services.Backpack:RelicKey(v8) == nil or v8.Data.Locked == true then
                        local v9 = v8.Data.Locked ~= true
                        local Data = v8.Data

                        if v9 then
                            Data.Locked = true
                        else
                            Data.Locked = nil
                        end

                        Profile:Replicate({
                            Inventory = {
                                [p7] = {
                                    Data = {
                                        Locked = if v9 then true else "__nil"
                                    }
                                }
                            }
                        })
                    end
                end
            end
        end
    end)

    local UnfavAll = TextChatService:FindFirstChild("UnfavAll")

    if not (UnfavAll and UnfavAll:IsA("TextChatCommand")) then
        warn(string.format("lock_unfavall_missing: TextChatService.%s", "UnfavAll"))
    else
        UnfavAll.Triggered:Connect(function(p8) -- line: 146
            -- upvalues: p4 (copy), Players (copy), unlockAll (copy)
            local PlayerByUserId = Players:GetPlayerByUserId(p8.UserId)

            if PlayerByUserId then
                unlockAll(p4, PlayerByUserId)
            end
        end)
    end
end

return t1
