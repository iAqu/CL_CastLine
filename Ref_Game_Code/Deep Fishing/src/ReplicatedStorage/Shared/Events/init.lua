-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Warp = require(ReplicatedStorage.Shared.Vendors.Warp)
local SafeRequire = require(ReplicatedStorage.Shared.Utils.Common.SafeRequire)
local t1 = {}
local t2 = {
    Server = {},
    Client = {}
}
local _ = {
    Server = {},
    Client = {}
}

function flipEnv(p1) -- line: 23
    if p1 == "Server" then
        return "Client"
    end

    return "Server"
end

function getEnv() -- line: 27
    -- upvalues: RunService (copy)
    if RunService:IsServer() then
        return "Server"
    end

    return "Client"
end

local function yieldGet(p2, p3) -- line: 31
    -- upvalues: RunService (copy)
    if p3[p2] then
        return p3[p2]
    end

    if RunService:IsServer() then
        warn("event_yield", p2, debug.traceback())
    end

    repeat
        task.wait()
        print("waiting", p2)
    until p3[p2]

    if RunService:IsServer() then
        warn("event_found", p2)
    end

    return p3[p2]
end

function addWarpEvent(p4, _) -- line: 45
    -- upvalues: Warp (copy), t2 (copy)
    local v1 = getEnv()
    local v2 = Warp[v1](p4)

    t2[v1][p4] = v2
end

function t1.Init(p6) -- line: 51
    -- upvalues: ReplicatedStorage (copy), RunService (copy), SafeRequire (copy), t1 (copy)
    getEnv()

    local function OnEventInstanceAdded(p7) -- line: 54
        addWarpEvent(p7.Name, p7:IsA("RemoteEvent"))
    end

    for _, child in pairs(ReplicatedStorage.Events.RemoteFunctions:GetChildren()) do
        addWarpEvent(child.Name, child:IsA("RemoteEvent"))
    end

    ReplicatedStorage.Events.RemoteFunctions.ChildAdded:Connect(OnEventInstanceAdded)

    for _, child in pairs(ReplicatedStorage.Events.RemoteEvents:GetChildren()) do
        addWarpEvent(child.Name, child:IsA("RemoteEvent"))
    end

    ReplicatedStorage.Events.RemoteEvents.ChildAdded:Connect(OnEventInstanceAdded)

    local __index = getmetatable(p6).__index

    for _, child in script:GetChildren() do
        if child:IsA("ModuleScript") then
            local v3 = SafeRequire(child)

            if type(v3) == "table" then
                if RunService:IsServer() and v3.Server then
                    v3.Server(__index)
                elseif RunService:IsClient() and v3.Client then
                    v3.Client(__index)
                end
            end
        end
    end

    return t1
end

t1.Signal = Warp.Signal

function t1.Server(p8) -- line: 100
    -- upvalues: t2 (copy), yieldGet (copy)
    return (yieldGet(p8, t2.Server))
end

function t1.Client(p9) -- line: 104
    -- upvalues: t2 (copy), yieldGet (copy)
    return (yieldGet(p9, t2.Client))
end

return t1
