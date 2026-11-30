-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")
local t2 = {
    "Left",
    "Right"
}

return {
    Server = function(p1) -- Server | line: 10
        -- upvalues: Players (copy), ServerScriptService (copy), t2 (copy)
        local RemoteThrottle = require(ServerScriptService.Modules.RemoteThrottle)
        local SaveHealth = require(ServerScriptService.Modules.SaveHealth)
        local FishMergeConfig = require(ServerScriptService.Modules.FishMergeConfig)
        local Fish = p1.Content.Item.Fish
        local WorldsConfig = p1.Config.WorldsConfig
        local FishMerge = p1.Events.Server("FishMerge")
        local t3 = {}

        for v1, v2 in pairs(FishMergeConfig.Stations) do
            for _, v3 in ipairs({
                    v2.Left,
                    v2.Right,
                    v2.Result
                }) do
                if not Fish:Get(v3, true) then
                    warn(string.format("fish_merge_unknown_fish: %s needs %s", v1, (tostring(v3))))
                end
            end

            t3[v1] = {
                BusyUntil = 0,
                Recipe = {
                    Left = v2.Left,
                    Right = v2.Right,
                    Result = v2.Result
                },
                Slots = {}
            }
        end

        local function worldOf(p2) -- line: 32
            -- upvalues: p1 (copy), WorldsConfig (copy)
            local Profile = p1.Server.ProfileStore:GetProfile(p2, nil, true)

            if Profile then
                return WorldsConfig.KeyFromUIName(Profile.Data.World or "")
            end

            return nil
        end

        local function anchorPosition(p3, p4) -- line: 40
            -- upvalues: p1 (copy), FishMergeConfig (copy)
            local v4 = p1.Modules.World.WorldFolder.ForKey(p3)
            local Interactable = v4 and v4:FindFirstChild("Interactable")
            local v5 = Interactable and Interactable:FindFirstChild(FishMergeConfig.Model)
            local Anchors = v5 and v5:FindFirstChild("Anchors")
            local v6 = Anchors and Anchors:FindFirstChild(p4)

            return if v6 and v6:IsA("BasePart") then v6.Position else nil
        end

        local function near(p5, p6, p7, p8) -- line: 49
            -- upvalues: anchorPosition (copy)
            local Character = p5.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local v7 = anchorPosition(p6, p7)

            if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and v7) then
                return false
            end

            return (HumanoidRootPart.Position - v7).Magnitude <= p8
        end

        local function sizeOf(p9) -- line: 59
            local Data = p9.Data

            if not (type(Data) == "table" and type(Data.Size) == "number") then
                return 1
            end

            return Data.Size
        end

        local function mutationOf(p10) -- line: 64
            local Data = p10.Data

            return if type(Data) == "table" and type(Data.Mutation) == "string" then Data.Mutation else nil
        end

        local function itemFor(p11, p12, p13) -- line: 69
            -- upvalues: p1 (copy)
            local v12, v13 = p1.Services.Backpack:CanUseItem(p11, p12, {
                ExpectedType = "Fish"
            })

            if not v12 then
                return nil, "Invalid"
            end

            if v13.Name == p13 then
                return v13, nil
            end

            return nil, "Wrong"
        end

        local function publicSlot(p14) -- line: 80
            return if p14 then {
                UserId = p14.Player.UserId,
                Name = p14.Name,
                Size = p14.Size,
                Mutation = p14.Mutation
            } else nil
        end

        local function snapshot(p15) -- line: 87
            -- upvalues: t3 (copy)
            local v14 = t3[p15]
            local t4 = {
                Recipe = v14.Recipe
            }
            local Left = v14.Slots.Left

            t4.Left = if Left then {
                UserId = Left.Player.UserId,
                Name = Left.Name,
                Size = Left.Size,
                Mutation = Left.Mutation
            } else nil

            local Right = v14.Slots.Right

            t4.Right = if Right then {
                UserId = Right.Player.UserId,
                Name = Right.Name,
                Size = Right.Size,
                Mutation = Right.Mutation
            } else nil
            t4.BusyFor = math.max(0, v14.BusyUntil - os.clock())

            return t4
        end

        local function broadcast(p16, p17, p18) -- line: 97
            -- upvalues: p1 (copy), WorldsConfig (copy), FishMerge (copy), Players (copy)
            for _, player in ipairs(Players:GetPlayers()) do
                local Profile = p1.Server.ProfileStore:GetProfile(player, nil, true)

                if (if Profile then WorldsConfig.KeyFromUIName(Profile.Data.World or "") else nil) == p16 then
                    FishMerge:Fire(true, player, p17, p16, p18)
                end
            end
        end

        local function deny(p19, p20, p21) -- line: 105
            -- upvalues: FishMerge (copy)
            if p19.Parent then
                FishMerge:Fire(true, p19, "Denied", p20, p21)
            end
        end

        local function release(p22, p23, p24) -- line: 111
            -- upvalues: FishMerge (copy), t3 (copy), snapshot (copy), broadcast (copy)
            local v16 = t3[p22]
            local v17 = v16.Slots[p23]

            if not v17 then
                return
            end

            v16.Slots[p23] = nil

            if p24 then
                local Player = v17.Player

                if Player.Parent then
                    FishMerge:Fire(true, Player, "Denied", p22, p24)
                end
            end

            broadcast(p22, "State", (snapshot(p22)))
        end

        local function grant(p25, p26) -- line: 124
            -- upvalues: p1 (copy)
            local t5 = {
                Type = "Fish",
                Name = p26,
                Data = {
                    Size = p25.Size,
                    Mutation = p25.Mutation
                }
            }
            local Inventory = p25.Profile.Data.Inventory
            local t6 = {}

            for v18 in pairs(Inventory) do
                t6[v18] = true
            end

            local function v19() -- line: 135
                -- upvalues: p25 (copy), t5 (copy), p1 (copy)
                return p1.Server.Controllers.Economy.Reward:Grand(p25.Player, t5)
            end

            local ok, result = pcall(v19)

            if ok and result and #result > 0 then
                return true
            end

            for v20, v21 in pairs(Inventory) do
                if not t6[v20] and type(v21) == "table" and v21.Name == p26 then
                    warn(string.format("fish_merge_grant_landed_with_error: %s %s (%s)", p25.Player.Name, p26, (tostring(result))))

                    return true
                end
            end

            warn(string.format("fish_merge_grant_failed: %s %s (%s)", p25.Player.Name, p26, (tostring(result))))

            local function v22() -- line: 148
                -- upvalues: p25 (copy), Inventory (copy), p1 (copy)
                Inventory[p25.GUID] = p25.Item
                p25.Profile:Replicate({
                    Inventory = {
                        [p25.GUID] = p25.Item
                    }
                })
                p1.Server.Controllers.Backpack:Reconcile(p25.Player)
            end

            local ok2, result2 = pcall(v22)

            if not ok2 then
                warn(string.format("fish_merge_restore_failed: %s %s (%s)", p25.Player.Name, p25.Item.Name, (tostring(result2))))
            end

            return false
        end

        local function merge(p27) -- line: 159
            -- upvalues: p1 (copy), SaveHealth (copy), FishMergeConfig (copy), Fish (copy), WorldsConfig (copy), FishMerge (copy), t3 (copy), snapshot (copy), broadcast (copy), grant (copy), t2 (copy)
            local v23 = t3[p27]
            local Recipe = v23.Recipe
            local t7 = {}
            local v24 = false

            for _, v25 in ipairs(t2) do
                local v26 = v23.Slots[v25]
                local Player = v26.Player
                local v27 = Player.Parent and p1.Server.ProfileStore:GetProfile(Player)
                local v28

                if v27 then
                    local Profile = p1.Server.ProfileStore:GetProfile(Player, nil, true)

                    if (if Profile then WorldsConfig.KeyFromUIName(Profile.Data.World or "") else nil) == p27 then
                        local GUID = v26.GUID
                        local v29 = Recipe[v25]
                        local v30

                        v30, v28 = p1.Services.Backpack:CanUseItem(Player, GUID, {
                            ExpectedType = "Fish"
                        })

                        if not v30 or v28.Name ~= v29 then
                            v28 = nil
                        end
                    end
                end

                if v28 then
                    t7[v25] = {
                        Player = Player,
                        Profile = v27,
                        GUID = v26.GUID,
                        Item = v28
                    }
                else
                    v23.Slots[v25] = nil

                    if Player.Parent then
                        FishMerge:Fire(true, Player, "Denied", p27, "Gone")
                    end

                    v24 = true
                end
            end

            if v24 then
                broadcast(p27, "State", (snapshot(p27)))
            elseif SaveHealth.IsFailing(t7.Left.Player) or SaveHealth.IsFailing(t7.Right.Player) then
                local Slots, Slots2 = v23.Slots, v23.Slots

                Slots.Left = nil
                Slots2.Right = nil

                local Player = t7.Left.Player

                if Player.Parent then
                    FishMerge:Fire(true, Player, "Denied", p27, "Saving")
                end

                local Player2 = t7.Right.Player

                if Player2.Parent then
                    FishMerge:Fire(true, Player2, "Denied", p27, "Saving")
                end

                broadcast(p27, "State", (snapshot(p27)))
            else
                local Slots, Slots2 = v23.Slots, v23.Slots

                Slots.Left = nil
                Slots2.Right = nil
                v23.BusyUntil = os.clock() + FishMergeConfig.MergeSeconds

                local v31 = Fish:CanMutate(Recipe.Result)

                for _, v32 in ipairs(t2) do
                    local v33 = t7[v32]
                    local Data = v33.Item.Data

                    if type(Data) == "table" then
                        if type(Data.Size) == "number" then
                            v33.Size = Data.Size
                        else
                            v33.Size = 1
                        end
                    else
                        v33.Size = 1
                    end

                    if v31 then
                        local Data = v33.Item.Data

                        if type(Data) == "table" then
                            if type(Data.Mutation) == "string" then
                                v33.Mutation = Data.Mutation
                            else
                                v33.Mutation = nil
                            end
                        else
                            v33.Mutation = nil
                        end
                    else
                        v33.Mutation = nil
                    end

                    v33.Profile.Data.Inventory[v33.GUID] = nil
                end

                for _, v34 in ipairs(t2) do
                    local v35 = t7[v34]

                    local function v36() -- line: 200
                        -- upvalues: v35 (copy), p1 (copy)
                        v35.Profile:Replicate({
                            Inventory = {
                                [v35.GUID] = "__nil"
                            }
                        })
                        p1.Server.Controllers.Backpack:Reconcile(v35.Player)
                    end

                    local ok, result = pcall(v36)

                    if not ok then
                        warn(string.format("fish_merge_remove_sync_failed: %s (%s)", v35.Player.Name, (tostring(result))))
                    end
                end

                local t8 = {
                    Result = Recipe.Result,
                    BusyFor = FishMergeConfig.MergeSeconds
                }

                for _, v37 in ipairs(t2) do
                    local v38 = t7[v37]
                    local v39 = grant(v38, Recipe.Result)

                    if not v39 then
                        local Player = v38.Player

                        if Player.Parent then
                            FishMerge:Fire(true, Player, "Denied", p27, "Failed")
                        end
                    end

                    t8[v37] = {
                        UserId = v38.Player.UserId,
                        Name = v38.Item.Name,
                        Size = v38.Size,
                        Mutation = v38.Mutation,
                        Granted = v39
                    }
                end

                broadcast(p27, "Merged", t8)
                task.spawn(function() -- line: 226
                    -- upvalues: t7 (copy), t2 (copy)
                    for _, v40 in ipairs(t2) do
                        local v41 = t7[v40]

                        local function v42() -- line: 229
                            -- upvalues: v41 (copy)
                            v41.Profile:Save()
                        end

                        local ok, result = pcall(v42)

                        if not ok then
                            warn(string.format("fish_merge_save_failed: %s (%s)", v41.Player.Name, (tostring(result))))
                        end
                    end
                end)
                task.delay(FishMergeConfig.MergeSeconds, function() -- line: 237
                    -- upvalues: p27 (copy), snapshot (copy), broadcast (copy)
                    broadcast(p27, "State", (snapshot(p27)))
                end)
            end
        end

        local function add(p28, p29, p30, p31) -- line: 242
            -- upvalues: p1 (copy), FishMergeConfig (copy), FishMerge (copy), t3 (copy), anchorPosition (copy), snapshot (copy), broadcast (copy), merge (copy)
            local v43 = t3[p29]
            local v44 = if p30 == "Left" then "Right" else "Left"

            if os.clock() < v43.BusyUntil then
                if p28.Parent then
                    FishMerge:Fire(true, p28, "Denied", p29, "Busy")
                end
            elseif v43.Slots[p30] then
                if p28.Parent then
                    FishMerge:Fire(true, p28, "Denied", p29, "Taken")
                end
            else
                local v45 = v43.Slots[v44]

                if v45 and v45.Player == p28 then
                    if p28.Parent then
                        FishMerge:Fire(true, p28, "Denied", p29, "OneFish")
                    end
                else
                    local Range = FishMergeConfig.Range
                    local Character = p28.Character
                    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                    local v46 = anchorPosition(p29, p30)

                    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and v46 and (HumanoidRootPart.Position - v46).Magnitude <= Range then
                        local v47 = v43.Recipe[p30]
                        local v48, v49 = p1.Services.Backpack:CanUseItem(p28, p31, {
                            ExpectedType = "Fish"
                        })
                        local v50

                        if v48 then
                            if v49.Name ~= v47 then
                                v49 = nil
                                v50 = "Wrong"
                            end
                        else
                            v49 = nil
                            v50 = "Invalid"
                        end

                        if v49 then
                            local Slots = v43.Slots
                            local t9 = {
                                Player = p28,
                                GUID = p31,
                                Name = v49.Name
                            }
                            local Data = v49.Data
                            local v51 = type(Data) == "table"
                            local v52 = if v51 then type(Data.Size) == "number" else nil

                            t9.Size = if not v51 or not v52 then 1 else Data.Size

                            local Data2 = v49.Data
                            local v53 = type(Data2) == "table"
                            local v54 = if v53 then type(Data2.Mutation) == "string" else nil

                            t9.Mutation = if not v53 or not v54 then nil else Data2.Mutation
                            Slots[p30] = t9
                            broadcast(p29, "State", (snapshot(p29)))

                            if v43.Slots.Left and v43.Slots.Right then
                                merge(p29)
                            end
                        else
                            local v55 = v50 or "Invalid"

                            if p28.Parent then
                                FishMerge:Fire(true, p28, "Denied", p29, v55)
                            end
                        end
                    elseif p28.Parent then
                        FishMerge:Fire(true, p28, "Denied", p29, "TooFar")
                    end
                end
            end
        end

        FishMerge:Connect(function(p32, p33, p34, p35) -- line: 280
            -- upvalues: p1 (copy), RemoteThrottle (copy), WorldsConfig (copy), FishMerge (copy), t3 (copy), snapshot (copy), broadcast (copy), add (copy)
            if RemoteThrottle.Allow(p32, "FishMerge", 4) and type(p33) == "string" then
                local Profile = p1.Server.ProfileStore:GetProfile(p32, nil, true)
                local v56 = if Profile then WorldsConfig.KeyFromUIName(Profile.Data.World or "") else nil

                if v56 then
                    local v57 = t3[v56]

                    if v57 then
                        if p33 == "Sync" then
                            FishMerge:Fire(true, p32, "State", v56, (snapshot(v56)))
                        elseif p34 == "Left" or p34 == "Right" then
                            if p33 == "Remove" then
                                local v58 = v57.Slots[p34]

                                if v58 and v58.Player == p32 then
                                    local v59 = t3[v56]

                                    if v59.Slots[p34] then
                                        v59.Slots[p34] = nil
                                        broadcast(v56, "State", (snapshot(v56)))
                                    end
                                end
                            elseif p33 == "Add" and type(p35) == "string" then
                                add(p32, v56, p34, p35)
                            end
                        end
                    end
                end
            end
        end)
        Players.PlayerRemoving:Connect(function(p36) -- line: 309
            -- upvalues: t3 (copy), snapshot (copy), broadcast (copy), t2 (copy)
            for v60, v61 in pairs(t3) do
                for _, v62 in ipairs(t2) do
                    local v63 = v61.Slots[v62]

                    if v63 and v63.Player == p36 then
                        local v64 = t3[v60]

                        if v64.Slots[v62] then
                            v64.Slots[v62] = nil
                            broadcast(v60, "State", (snapshot(v60)))
                        end
                    end
                end
            end
        end)

        local function watch() -- line: 320
            -- upvalues: p1 (copy), FishMergeConfig (copy), WorldsConfig (copy), FishMerge (copy), t3 (copy), anchorPosition (copy), snapshot (copy), broadcast (copy), t2 (copy)
            for v65, v66 in pairs(t3) do
                for _, v67 in ipairs(t2) do
                    local v68 = v66.Slots[v67]

                    if v68 then
                        local Player = v68.Player

                        if Player.Parent then
                            local Profile = p1.Server.ProfileStore:GetProfile(Player, nil, true)

                            if (if Profile then WorldsConfig.KeyFromUIName(Profile.Data.World or "") else nil) == v65 then
                                local LeaveRange = FishMergeConfig.LeaveRange
                                local Character = Player.Character
                                local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                                local v69 = anchorPosition(v65, v67)

                                if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and v69 and (HumanoidRootPart.Position - v69).Magnitude <= LeaveRange then
                                    local GUID = v68.GUID
                                    local v70 = v66.Recipe[v67]
                                    local v71, v72 = p1.Services.Backpack:CanUseItem(Player, GUID, {
                                        ExpectedType = "Fish"
                                    })

                                    if not v71 or v72.Name ~= v70 or not v72 then
                                        local v73 = t3[v65]
                                        local v74 = v73.Slots[v67]

                                        if v74 then
                                            v73.Slots[v67] = nil

                                            local Player = v74.Player

                                            if Player.Parent then
                                                FishMerge:Fire(true, Player, "Denied", v65, "Gone")
                                            end

                                            broadcast(v65, "State", (snapshot(v65)))
                                        end
                                    end
                                else
                                    local v75 = t3[v65]
                                    local v76 = v75.Slots[v67]

                                    if v76 then
                                        v75.Slots[v67] = nil

                                        local Player = v76.Player

                                        if Player.Parent then
                                            FishMerge:Fire(true, Player, "Denied", v65, "WalkedAway")
                                        end

                                        broadcast(v65, "State", (snapshot(v65)))
                                    end
                                end
                            else
                                local v77 = t3[v65]

                                if v77.Slots[v67] then
                                    v77.Slots[v67] = nil
                                    broadcast(v65, "State", (snapshot(v65)))
                                end
                            end
                        else
                            local v78 = t3[v65]

                            if v78.Slots[v67] then
                                v78.Slots[v67] = nil
                                broadcast(v65, "State", (snapshot(v65)))
                            end
                        end
                    end
                end
            end
        end

        task.spawn(function() -- line: 339
            -- upvalues: watch (copy)
            while true do
                task.wait(1)

                local ok, result = pcall(watch)

                if not ok then
                    warn(string.format("fish_merge_watch_failed: %s", (tostring(result))))
                end
            end
        end)
    end
}
