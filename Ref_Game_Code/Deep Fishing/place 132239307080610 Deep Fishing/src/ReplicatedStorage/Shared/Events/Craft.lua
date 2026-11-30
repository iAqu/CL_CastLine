-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function stackAmount(p1) -- line: 6
    if type(p1.Data) ~= "table" then
        return 1
    end

    return tonumber(p1.Data.Amount) or 1
end

local function jobsOf(p2) -- line: 10
    if type(p2.CraftJobs) ~= "table" then
        p2.CraftJobs = {}
    end

    return p2.CraftJobs
end

local function migrate(p3) -- line: 17
    local Data = p3.Data
    local CraftJob = Data.CraftJob

    if type(Data.CraftJobs) ~= "table" then
        Data.CraftJobs = {}
    end

    local CraftJobs2 = Data.CraftJobs

    if type(CraftJob) ~= "table" then
        return
    end

    Data.CraftJob = false

    local t2 = {
        CraftJob = false
    }

    if type(CraftJob.Id) == "string" and not CraftJobs2[CraftJob.Id] then
        CraftJobs2[CraftJob.Id] = CraftJob
        t2.CraftJobs = {
            [CraftJob.Id] = CraftJob
        }
    end

    p3:Replicate(t2)
end

function t1.Server(p4) -- line: 33
    -- upvalues: t1 (copy), migrate (copy)
    local CraftingConfig = p4.Config.CraftingConfig
    local Crafting = p4.Modules.Items.Crafting
    local self = setmetatable({}, {
        __mode = "k"
    })

    local function deny(p5, p6) -- line: 38
        -- upvalues: p4 (copy)
        p4.Events.Server("Craft"):Fire(true, p5, "Denied", p6)
    end

    local function grant(p7, p8, p9, p10) -- line: 42
        -- upvalues: p4 (copy), CraftingConfig (copy)
        local function v2() -- line: 43
            -- upvalues: p7 (copy), p9 (copy), p10 (copy), p4 (copy)
            p4.Server.Controllers.Economy.Reward:Grand(p7, {
                Type = p9.Output.Type,
                Name = p9.Output.Name,
                Amount = p10
            })
        end

        local ok, result = pcall(v2)

        if ok then
            if CraftingConfig.IsUnique(p9) then
                p4.Server.Controllers.Fishing.FishingObject:SettleFragments(p7, p8)
            end

            p4.Events.Server("Craft"):Fire(true, p7, "Crafted", {
                Id = p9.Id,
                Count = p10
            })

            return true
        end

        warn(string.format("craft_grant_failed: %s %s x%d: %s", tostring(p7.UserId), p9.Id, p10, (tostring(result))))

        return false
    end

    local function finish(p11, p12, p13) -- line: 61
        -- upvalues: CraftingConfig (copy), grant (copy)
        local v3 = CraftingConfig.Get(p13.Id)

        if v3 then
            local Data = p12.Data

            if type(Data.CraftJobs) ~= "table" then
                Data.CraftJobs = {}
            end

            local CraftJobs2 = Data.CraftJobs

            CraftJobs2[p13.Id] = nil
            p12:Replicate({
                CraftJobs = {
                    [p13.Id] = "__nil"
                }
            })

            if not grant(p11, p12, v3, tonumber(p13.Count) or 1) then
                CraftJobs2[p13.Id] = p13
                p12:Replicate({
                    CraftJobs = {
                        [p13.Id] = p13
                    }
                })
            end
        else
            warn(string.format("craft_job_unknown_recipe: %s %s", tostring(p11.UserId), (tostring(p13.Id))))
        end
    end

    local function isReady(p14) -- line: 76
        return os.time() >= (tonumber(p14.ReadyAt) or 1e999)
    end

    local function inReach(p15, p16) -- line: 80
        -- upvalues: p4 (copy)
        local Character = p15.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
            return false
        end

        local v6 = p4.Config.WorldsConfig.KeyFromUIName(p16.Data.World or "")
        local v7 = v6 and p4.Modules.World.WorldFolder.ForKey(v6)
        local Interactable = v7 and v7:FindFirstChild("Interactable")
        local Workbench = Interactable and Interactable:FindFirstChild("Workbench")

        if not (Workbench and Workbench:IsA("Model")) then
            return false
        end

        return (HumanoidRootPart.Position - Workbench:GetPivot().Position).Magnitude <= 20
    end

    local function unlock(p17, p18) -- line: 96
        -- upvalues: inReach (copy)
        if p18.Data.WorkbenchUnlocked == false and inReach(p17, p18) then
            p18.Data.WorkbenchUnlocked = true
            p18:Replicate({
                WorkbenchUnlocked = true
            })
        end
    end

    local function start(p19, p20, p21, p22) -- line: 104
        -- upvalues: p4 (copy), CraftingConfig (copy), Crafting (copy), grant (copy)
        local Data = p20.Data
        local v8 = CraftingConfig.IsUnique(p21)

        if Crafting.Owned(Data, p21) then
            p4.Events.Server("Craft"):Fire(true, p19, "Denied", "Owned")
        else
            if type(Data.CraftJobs) ~= "table" then
                Data.CraftJobs = {}
            end

            if Data.CraftJobs[p21.Id] then
                p4.Events.Server("Craft"):Fire(true, p19, "Denied", "Busy")
            else
                local v9 = Crafting.Pool(p4, p19, Data)
                local v10 = p22 <= Crafting.MaxCrafts(v9, Data, p21, CraftingConfig.MaxBatch) and Crafting.Pick(p4, p19, v9, p21, p22)

                if v10 then
                    local t5 = {}

                    for _, v11 in ipairs(v10.Fish) do
                        Data.Inventory[v11] = nil
                        t5[v11] = "__nil"
                    end

                    for v12, v13 in pairs(v10.Stacks) do
                        local v14 = Data.Inventory[v12]
                        local v15 = type(v14.Data) == "table" and tonumber(v14.Data.Amount) or 1

                        if v15 <= v13 then
                            Data.Inventory[v12] = nil
                            t5[v12] = "__nil"
                        else
                            v14.Data.Amount = v15 - v13
                            t5[v12] = v14
                        end
                    end

                    local t6 = {
                        Inventory = t5
                    }

                    if v8 then
                        if type(Data.FoundKeys) ~= "table" then
                            Data.FoundKeys = {}
                        end

                        Data.FoundKeys[p21.Output.Name] = true
                        t6.FoundKeys = {
                            [p21.Output.Name] = true
                        }
                    end

                    local v16 = CraftingConfig.Duration(p21, p22)
                    local t7

                    if v16 > 0 then
                        local v17 = os.time()

                        t7 = {
                            Id = p21.Id,
                            Count = p22,
                            StartedAt = v17,
                            ReadyAt = v17 + v16
                        }

                        if type(Data.CraftJobs) ~= "table" then
                            Data.CraftJobs = {}
                        end

                        Data.CraftJobs[p21.Id] = t7
                        t6.CraftJobs = {
                            [p21.Id] = t7
                        }
                    end

                    p20:Replicate(t6)

                    if t7 then
                        p4.Events.Server("Craft"):Fire(true, p19, "Started", {
                            Id = t7.Id,
                            Count = t7.Count,
                            ReadyAt = t7.ReadyAt
                        })
                    else
                        grant(p19, p20, p21, p22)
                    end
                else
                    p4.Events.Server("Craft"):Fire(true, p19, "Denied", "Missing")
                end
            end
        end
    end

    p4.Events.Server("Craft"):Connect(function(p23, p24, p25, p26) -- line: 164
        -- upvalues: p4 (copy), CraftingConfig (copy), self (copy), finish (copy), unlock (copy), start (copy), migrate (copy)
        if p24 ~= "Craft" and p24 ~= "Collect" and p24 ~= "Unlock" then
            return
        end

        local v18

        if p24 == "Craft" then
            local v19 = CraftingConfig.Get(p25)

            if not v19 or type(p26) ~= "number" or p26 ~= math.floor(p26) then
                return
            end

            if p26 < 1 or (if CraftingConfig.IsUnique(v19) then 1 else CraftingConfig.MaxBatch) < p26 then
                return
            else
                v18 = v19
            end
        else
            if p25 ~= nil and not CraftingConfig.Get(p25) then
                return
            end

            v18 = nil
        end

        local elapsed = os.clock()

        if elapsed - (self[p23] or 0) < 0.4 then
            return
        end

        self[p23] = elapsed

        local Profile = p4.Server.ProfileStore:GetProfile(p23)

        if Profile then
            if p24 == "Unlock" then
                unlock(p23, Profile)
            elseif Profile.Data.WorkbenchUnlocked == false then
                p4.Events.Server("Craft"):Fire(true, p23, "Denied", "Locked")
            else
                migrate(Profile)

                if p24 == "Collect" then
                    local Data = Profile.Data

                    if type(Data.CraftJobs) ~= "table" then
                        Data.CraftJobs = {}
                    end

                    local CraftJobs2 = Data.CraftJobs

                    if p25 ~= nil then
                        local v23 = CraftJobs2[p25]

                        if v23 and os.time() >= (tonumber(v23.ReadyAt) or 1e999) then
                            finish(p23, Profile, v23)
                        else
                            p4.Events.Server("Craft"):Fire(true, p23, "Denied", "NotReady")
                        end
                    else
                        local t9 = {}

                        for _, v20 in pairs(CraftJobs2) do
                            if os.time() >= (tonumber(v20.ReadyAt) or 1e999) then
                                table.insert(t9, v20)
                            end
                        end

                        if #t9 == 0 then
                            p4.Events.Server("Craft"):Fire(true, p23, "Denied", "NotReady")
                        else
                            for _, v22 in ipairs(t9) do
                                finish(p23, Profile, v22)
                            end
                        end
                    end
                else
                    start(p23, Profile, v18, p26)
                end
            end
        end
    end)

    function t1.CanSkip(_, p28, p29) -- line: 228
        -- upvalues: CraftingConfig (copy), migrate (copy)
        local Data, v25

        if p28 then
            if type(p28.Data) == "table" and CraftingConfig.Get(p29) then
                migrate(p28)
                Data = p28.Data

                if type(Data.CraftJobs) ~= "table" then
                    Data.CraftJobs = {}
                end

                v25 = false
            else
                v25 = true
            end
        else
            v25 = true
        end

        if v25 then
            return false
        end

        local v26 = Data.CraftJobs[p29]

        return v26 ~= nil and (tonumber(v26.ReadyAt) or 0) - os.time() > CraftingConfig.SkipMinLeft
    end

    local function skipTarget(p30, p31) -- line: 237
        local Data = p30.Data

        if type(Data.CraftJobs) ~= "table" then
            Data.CraftJobs = {}
        end

        local CraftJobs2 = Data.CraftJobs

        if type(p31) == "string" and CraftJobs2[p31] then
            local v27 = CraftJobs2[p31]

            if not (os.time() >= (tonumber(v27.ReadyAt) or 1e999)) then
                return CraftJobs2[p31]
            end
        end

        local v29

        for _, v30 in pairs(CraftJobs2) do
            if not (os.time() >= (tonumber(v30.ReadyAt) or 1e999)) and (not v29 or (tonumber(v30.ReadyAt) or 0) > (tonumber(v29.ReadyAt) or 0)) then
                v29 = v30
            end
        end

        return v29
    end

    function t1.Skip(p32, p33, p34) -- line: 251
        -- upvalues: finish (copy), skipTarget (copy), migrate (copy)
        local function v33() -- line: 252
            -- upvalues: p32 (copy), p33 (copy), p34 (copy), finish (copy), skipTarget (copy), migrate (copy)
            local v34 = if p33 then type(p33.Data) == "table" else nil

            if not p33 or not v34 then
                warn("craft_skip_no_profile")
            else
                migrate(p33)

                local v35 = skipTarget(p33, p34)

                if v35 then
                    v35.ReadyAt = os.time()

                    if not (p32 and p32.Parent) then
                        p33:Replicate({
                            CraftJobs = {
                                [v35.Id] = v35
                            }
                        })
                    else
                        finish(p32, p33, v35)
                    end
                else
                    warn(string.format("craft_skip_nothing_to_skip: %s", (tostring(p32 and p32.UserId))))
                end
            end
        end

        local ok, result = pcall(v33)

        if ok then
            return
        end

        warn(string.format("craft_skip_failed: %s %s", tostring(p32 and p32.UserId), (tostring(result))))
    end
end

function t1.Client(p35) -- line: 276
    p35.Events.Client("Craft"):Connect(function(p36, p37) -- line: 277
        -- upvalues: p35 (copy)
        local Map = p35.Controllers.Map
        local v38 = Map and rawget(Map, "Workbench")

        if v38 then
            if p36 == "Started" then
                v38:OnStarted(p37)
            elseif p36 == "Crafted" then
                v38:OnCrafted(p37)
            elseif p36 == "Denied" then
                v38:OnDenied(p37)
            end
        end
    end)
end

return t1
