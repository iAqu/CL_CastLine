-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    "help",
    "echo",
    "clear",
    "history",
    "math",
    "len",
    "rand",
    "pick",
    "replace",
    "resolve",
    "convertTimestamp",
    "json-array-encode",
    "json-array-decode",
    "run",
    "run-lines",
    "runif",
    "alias",
    "var"
}
local t2 = {
    GroupId = 34744238,
    DevGameId = 10297355960,
    StudioRole = "Owner",
    Roles = {
        Owner = {
            Commands = "*"
        },
        Developer = {
            Commands = {
                "Give",
                "SmartGive",
                "Upgrade",
                "Pass",
                "Mutate",
                "ForceFish",
                "ForceItem",
                "Bounce",
                "Restock",
                "Event",
                "ServerLuck",
                "Message",
                "Admin",
                "Unlock",
                "Stock",
                "var=",
                "bind",
                "unbind",
                "edit",
                "hover"
            }
        }
    },
    RankRoles = {
        [190] = "Developer"
    },
    UserRoles = {
        [214865113] = "Owner",
        [2237059307] = "Owner",
        [271040226] = "Owner",
        [247630320] = "Owner",
        [9078177367] = "Owner"
    },
    DevUserRoles = {},
    Watchers = {
        [214865113] = true,
        [271040226] = true,
        [247630320] = true,
        [2237059307] = true,
        [813898095] = true
    },
    StockOwners = {
        [214865113] = true,
        [271040226] = true
    },
    TesterRanks = {
        [10] = "Tester",
        [110] = "Tester",
        [125] = "Creative",
        [135] = "Admin",
        [190] = "Developer",
        [254] = "Owner",
        [255] = "Owner"
    }
}

for v1, v2 in pairs(t2.Roles) do
    v2.Name = v1
end

local self = setmetatable({}, {
    __mode = "k"
})
local self2 = setmetatable({}, {
    __mode = "k"
})

local function listContains(p1, p2) -- line: 73
    for _, v5 in ipairs(p1) do
        if v5:lower() == p2 then
            return true
        end
    end

    return false
end

local function roleAllows(p3, p4) -- line: 83
    for _, v6 in ipairs(p3) do
        local v7 = v6:lower()

        if v7 == p4 or string.sub(p4, 1, #v7 + 1) == v7 .. "." or string.sub(v7, 1, #p4 + 1) == p4 .. "." then
            return true
        end
    end

    return false
end

local function whitelistedRole(p5) -- line: 97
    -- upvalues: t2 (copy)
    local v10 = t2.UserRoles[p5]

    if v10 then
        return v10
    end

    return if game.GameId == t2.DevGameId then t2.DevUserRoles[p5] else nil
end

function t2.RoleFor(p6, p7) -- line: 110
    -- upvalues: RunService (copy), t2 (copy), self (copy)
    if RunService:IsStudio() then
        return p6.Roles[p6.StudioRole]
    end

    if not p7 then
        return nil
    end

    local v11 = self[p7]

    if v11 ~= nil then
        return v11 or nil
    end

    local UserId = p7.UserId
    local v12 = t2.UserRoles[UserId]

    if not v12 then
        v12 = if game.GameId == t2.DevGameId then t2.DevUserRoles[UserId] else nil
    end

    if not v12 then
        local function v13() -- line: 127
            -- upvalues: p6 (copy), p7 (copy)
            return p7:GetRankInGroup(p6.GroupId)
        end

        local ok, result = pcall(v13)

        if not ok then
            warn(string.format("CMDR: rank lookup failed for %s (%d): %s", p7.Name, p7.UserId, (tostring(result))))

            return nil
        end

        v12 = p6.RankRoles[result]
    end

    local v14 = v12 and p6.Roles[v12] or nil

    self[p7] = v14 or false

    return v14
end

function t2.CanRun(p8, p9, p10) -- line: 145
    -- upvalues: t1 (copy), roleAllows (copy)
    if type(p10) ~= "string" then
        return false
    end

    local v15 = p8:RoleFor(p9)

    if not v15 then
        return false
    end

    if v15.Commands == "*" then
        return true
    end

    local v16 = p10:lower()
    local v17 = false
    local v18

    for _, v19 in ipairs(t1) do
        if v19:lower() == v16 then
            v18 = true
            v17 = true
            break
        end
    end

    if not v17 then
        v18 = false
    end

    return v18 or roleAllows(v15.Commands, v16)
end

function t2.IsBaseCommand(_, p12) -- line: 164
    -- upvalues: t1 (copy)
    if type(p12) ~= "string" then
        return false
    end

    local v20 = p12:lower()

    for _, v21 in ipairs(t1) do
        if v21:lower() == v20 then
            return true
        end
    end

    return false
end

function t2.HasAnyCommand(p13, p14) -- line: 168
    local v22 = p13:RoleFor(p14)

    if v22 == nil then
        return false
    end

    if v22.Commands == "*" then
        return true
    end

    return #v22.Commands > 0
end

function t2.HasRealRole(p15, p16) -- line: 174
    -- upvalues: t2 (copy)
    if not p16 then
        return false
    end

    local UserId = p16.UserId
    local v23 = t2.UserRoles[UserId]

    if not v23 then
        v23 = if game.GameId == t2.DevGameId then t2.DevUserRoles[UserId] else nil
    end

    if v23 then
        return true
    end

    local function v24() -- line: 183
        -- upvalues: p15 (copy), p16 (copy)
        return p16:GetRankInGroup(p15.GroupId)
    end

    local ok, result = pcall(v24)

    return ok and p15.RankRoles[result] ~= nil
end

function t2.IsStockOwner(p17, p18) -- line: 190
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return true
    end

    return p18 ~= nil and p17.StockOwners[p18.UserId] == true
end

function t2.TesterRoleFor(p19, p20) -- line: 202
    -- upvalues: RunService (copy), t2 (copy), self2 (copy)
    if game.PlaceId == 97709709680912 then
        if RunService:IsStudio() then
            return p19.StudioRole
        end

        if p20 then
            return p19.UserRoles[p20.UserId] or "Tester"
        end
    else
        if game.PlaceId == require(script.Parent).PlaceIds.Tester.Place then
            if RunService:IsStudio() then
                return p19.StudioRole
            end

            if not p20 then
                return nil
            end

            local v25 = self2[p20]

            if v25 ~= nil then
                return v25 or nil
            end

            local UserId = p20.UserId
            local v26 = t2.UserRoles[UserId]

            if not v26 then
                v26 = if game.GameId == t2.DevGameId then t2.DevUserRoles[UserId] else nil
            end

            if not v26 then
                local function v27() -- line: 229
                    -- upvalues: p19 (copy), p20 (copy)
                    return p20:GetRankInGroup(p19.GroupId)
                end

                local ok, result = pcall(v27)

                if not ok then
                    return nil
                end

                v26 = p19.TesterRanks[result]
            end

            if not v26 then
                local StarGroupId = require(script.Parent).CreatorHubConfig.StarGroupId

                local function v28() -- line: 240
                    -- upvalues: p20 (copy), StarGroupId (copy)
                    return p20:IsInGroup(StarGroupId)
                end

                local ok, result = pcall(v28)

                if not ok then
                    return nil
                end

                v26 = if result then "Creative" else nil
            end

            self2[p20] = v26 or false

            return v26
        end

        if p20 then
            return p19.UserRoles[p20.UserId]
        end
    end

    return nil
end

function t2.CanWatchTutorial(p21, p22) -- line: 254
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return true
    end

    if p22 then
        return p21.Watchers[p22.UserId] == true
    end

    return false
end

return t2
