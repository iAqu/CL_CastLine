-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WorldFolder = require(ReplicatedStorage.Shared.Modules.World.WorldFolder)
local Skin = require(ReplicatedStorage.Shared.Content.Item.Skin)
local t2 = { "EquippedFish", "HotbarItems", "HotbarOrder" }

return {
    Server = function(p1) -- Server | line: 21
        -- upvalues: WorldFolder (copy), Skin (copy), t2 (copy)
        local ThanksgivingConfig = p1.Config.ThanksgivingConfig
        local HandIn = ThanksgivingConfig.HandIn
        local Thanksgiving = p1.Events.Server("Thanksgiving")
        local self = setmetatable({}, {
            __mode = "k"
        })

        local function pick(p2, p3, p4, p5) -- line: 28
            -- upvalues: p1 (copy)
            local v2 = if type(p3.EquippedFish) == "table" then p3.EquippedFish else {}
            local t5 = {}

            for v3, v4 in pairs(p3.Inventory or {}) do
                if type(v4) == "table" and v4.Name == p4 and p1.Config.CargoConfig.UsableFish(p1, p2, p3, v4) then
                    table.insert(t5, {
                        guid = v3,
                        rank = v2[v3] == nil and 0 or 1,
                        value = p1.Services.Item:GetSellValue(p2, v4) or 0
                    })
                end
            end

            table.sort(t5, function(p6, p7) -- line: 44
                if p6.rank ~= p7.rank then
                    return p6.rank < p7.rank
                end

                if p6.value == p7.value then
                    return p6.guid < p7.guid
                end

                return p6.value < p7.value
            end)

            local t7 = {}

            for i = 1, math.min(p5, #t5) do
                t7[i] = t5[i].guid
            end

            return t7
        end

        local function remove(p8, p9, p10) -- line: 60
            -- upvalues: t2 (copy)
            p8.Inventory[p9] = nil
            p10.Inventory = p10.Inventory or {}
            p10.Inventory[p9] = "__nil"

            for _, v6 in ipairs(t2) do
                local v7 = p8[v6]

                if type(v7) == "table" and v7[p9] ~= nil then
                    v7[p9] = nil
                    p10[v6] = p10[v6] or {}
                    p10[v6][p9] = "__nil"
                end
            end
        end

        local function inRange(p11, p12) -- line: 74
            -- upvalues: p1 (copy), HandIn (copy), WorldFolder (copy)
            if p1.Config.WorldsConfig.KeyFromUIName(p12.Data.World or "") ~= HandIn.World then
                return false
            end

            local v8 = WorldFolder.ForKey(HandIn.World)
            local Interactable = v8 and v8:FindFirstChild("Interactable")
            local v9 = Interactable and Interactable:FindFirstChild(HandIn.Island)
            local v10 = v9 and v9:FindFirstChild(HandIn.NPC, true)
            local v11 = p11.Character and p11.Character:FindFirstChild("HumanoidRootPart")

            if v10 and v10:IsA("Model") and v11 and v11:IsA("BasePart") then
                return (v11.Position - v10:GetPivot().Position).Magnitude <= HandIn.Range
            end

            return false
        end

        local function grant(p13, p14, p15, p16, p17) -- line: 91
            -- upvalues: p1 (copy), Skin (copy)
            p15[p16] = true
            p14:Replicate({
                Thanksgiving = p15
            })

            if Skin:RoomFor(p14.Data, p17) <= 0 then
                return true
            end

            local function v12() -- line: 97
                -- upvalues: p13 (copy), p17 (copy), p1 (copy)
                return p1.Server.Controllers.Economy.Reward:Grand(p13, {
                    Type = "Skin",
                    Amount = 1,
                    Name = p17
                })
            end

            local ok, result = pcall(v12)
            local Notification, t8, format, v13, v14

            if ok and type(result) == "table" and #result ~= 0 then
                local v15 = Skin.Items[p17]

                Notification = p1.Utils.Messaging.Notification
                t8 = {
                    Style = "Reward",
                    Duration = 6,
                    Sound = "Magic_Logo",
                    Confetti = true,
                    Player = p13
                }
                format = string.format
                v13 = "You got the <font color=\"#FFC800\">%s</font>!"
                v14 = v15 and v15.UIName or p17
                t8.Text = format(v13, v14)
                Notification(t8)

                return true
            end

            warn(string.format("thanksgiving_grant_failed: %s %s (%s)", p13.Name, p17, (tostring(result))))
            p15[p16] = false
            p14:Replicate({
                Thanksgiving = p15
            })

            return false
        end

        local function give(p18, p19, p20, p21) -- line: 118
            -- upvalues: ThanksgivingConfig (copy), HandIn (copy), pick (copy), remove (copy), grant (copy)
            local Data = p19.Data
            local v16 = ThanksgivingConfig.NextFish(Data)
            local v17 = if v16 then pick(p18, Data, v16, 1) else {}
            local t9 = {}
            local t10 = {}

            if v17[1] and v16 then
                remove(Data, v17[1], t10)
                p20.Given[v16] = true
                table.insert(t9, v16)
            end

            local v18 = ThanksgivingConfig.GivenCount(Data)
            local v19 = #ThanksgivingConfig.Order <= v18

            if #t9 == 0 and not v19 then
                p21("Refused", "Nothing", v16)

                return
            end

            t10.Thanksgiving = p20
            p19:Replicate(t10)
            p21("Given", t9, v19 and grant(p18, p19, p20, "Claimed", HandIn.Reward), v18, ThanksgivingConfig.NextFish(Data))
        end

        local function cook(p22, p23, p24, p25) -- line: 145
            -- upvalues: ThanksgivingConfig (copy), pick (copy), remove (copy), grant (copy)
            local Data = p23.Data

            if type(p24.Recipe) ~= "number" then
                p24.Recipe = 1
            end

            if type(p24.Cooked) ~= "table" then
                p24.Cooked = {}
            end

            local v20 = ThanksgivingConfig.Recipes[p24.Recipe]
            local t11 = {}
            local Name, v21

            v21 = 0

            if v20 then
                local v22 = true

                for _, v23 in ipairs(v20.Fish) do
                    local v24 = v23[1]
                    local v25 = v23[2]
                    local v27 = tonumber(p24.Cooked[v24]) or 0

                    if v27 < v25 then
                        for _, v28 in ipairs((pick(p22, Data, v24, v25 - v27))) do
                            remove(Data, v28, t11)
                            v27 += 1
                            v21 += 1
                        end

                        p24.Cooked[v24] = v27
                    end

                    if v27 < v25 then
                        v22 = false
                    end
                end

                if v22 then
                    Name = v20.Name
                    p24.Recipe += 1
                    p24.Cooked = {}
                else
                    Name = nil
                end
            end

            local v29 = p24.Recipe > #ThanksgivingConfig.Recipes

            if v21 == 0 and not Name and not v29 then
                p25("Refused", "Nothing", p24.Recipe)
            else
                if Name then
                    p23:Replicate({
                        Thanksgiving = {
                            Cooked = "__nil"
                        }
                    })
                end

                t11.Thanksgiving = p24
                p23:Replicate(t11)
                p25("Cooked", v21, Name, v29 and grant(p22, p23, p24, "FeastClaimed", ThanksgivingConfig.FeastReward), p24.Recipe)
            end
        end

        Thanksgiving:Connect(function(p26, p27, p28) -- line: 200
            -- upvalues: p1 (copy), Thanksgiving (copy), self (copy), inRange (copy), give (copy), cook (copy)
            local v30 = p28

            if p27 ~= "Give" and p27 ~= "Cook" then
                return
            end

            if type(p28) ~= "number" then
                v30 = 0
            end

            local function reply(p29, ...) -- line: 207
                -- upvalues: v30 (ref), p26 (copy), Thanksgiving (copy)
                local v31 = v30

                Thanksgiving:Fire(true, p26, p29, v31, ...)
            end

            local elapsed = os.clock()

            if self[p26] and elapsed - self[p26] < 1 then
                reply("Refused", "Busy")
            else
                self[p26] = elapsed

                local Profile = p1.Server.ProfileStore:GetProfile(p26)

                if Profile then
                    local Data = Profile.Data

                    if type(Data.Thanksgiving) ~= "table" then
                        Data.Thanksgiving = {
                            Claimed = false,
                            Recipe = 1,
                            FeastClaimed = false,
                            Given = {},
                            Cooked = {}
                        }
                    end

                    local Thanksgiving2 = Data.Thanksgiving

                    if type(Thanksgiving2.Given) ~= "table" then
                        Thanksgiving2.Given = {}
                    end

                    local v32 = p27 == "Give"
                    local Claimed, FeastClaimed

                    if v32 then
                        Claimed = Thanksgiving2.Claimed
                    else
                        if not Thanksgiving2.Claimed then
                            reply("Refused", "Locked")

                            return
                        end

                        FeastClaimed = Thanksgiving2.FeastClaimed
                    end

                    if v32 and not Claimed or not v32 and not FeastClaimed then
                        if inRange(p26, Profile) then
                            if p27 == "Give" then
                                give(p26, Profile, Thanksgiving2, reply)
                            else
                                cook(p26, Profile, Thanksgiving2, reply)
                            end
                        else
                            reply("Refused", "Far")
                        end
                    else
                        reply("Refused", "Done")
                    end
                end
            end
        end)
    end
}
