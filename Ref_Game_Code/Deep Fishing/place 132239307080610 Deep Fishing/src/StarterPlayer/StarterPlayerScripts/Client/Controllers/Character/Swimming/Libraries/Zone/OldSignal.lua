-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local HttpService = game:GetService("HttpService")
local Heartbeat = game:GetService("RunService").Heartbeat
local t1 = {}

t1.__index = t1
t1.ClassName = "Signal"
t1.totalConnections = 0

function t1.new(p1) -- line: 12
    -- upvalues: t1 (copy)
    local self = setmetatable({}, t1)

    if p1 then
        self.connectionsChanged = t1.new()
    end

    self.connections = {}
    self.totalConnections = 0
    self.waiting = {}
    self.totalWaiting = 0

    return self
end

function t1:Fire(...) -- line: 30
    for _, v2 in pairs(self.connections) do
        task.spawn(v2.Handler, ...)
    end

    if self.totalWaiting > 0 then
        local v3 = table.pack(...)

        for v4, _ in pairs(self.waiting) do
            self.waiting[v4] = v3
        end
    end
end

t1.fire = t1.Fire

function t1:Connect(p4) -- line: 44
    -- upvalues: HttpService (copy)
    if type(p4) ~= "function" then
        error(("connect(%s)"):format((typeof(p4))), 2)
    end

    local v5 = HttpService:GenerateGUID(false)
    local t3 = {
        Connected = true,
        ConnectionId = v5,
        Handler = p4
    }

    self.connections[v5] = t3

    function t3.Disconnect(_) -- line: 57
        -- upvalues: self (copy), v5 (copy), t3 (copy)
        self.connections[v5] = nil
        t3.Connected = false
        self.totalConnections -= 1

        if self.connectionsChanged then
            self.connectionsChanged:Fire(-1)
        end
    end

    t3.Destroy = t3.Disconnect
    t3.destroy = t3.Disconnect
    t3.disconnect = t3.Disconnect
    self.totalConnections += 1

    if self.connectionsChanged then
        self.connectionsChanged:Fire(1)
    end

    return t3
end

t1.connect = t1.Connect

function t1:Wait() -- line: 77
    -- upvalues: HttpService (copy), Heartbeat (copy)
    local v6 = HttpService:GenerateGUID(false)

    self.waiting[v6] = true
    self.totalWaiting += 1

    repeat
        Heartbeat:Wait()
    until self.waiting[v6] ~= true

    self.totalWaiting -= 1

    local v7 = self.waiting[v6]

    self.waiting[v6] = nil

    return unpack(v7)
end

t1.wait = t1.Wait

function t1:Destroy() -- line: 89
    if self.bindableEvent then
        self.bindableEvent:Destroy()
        self.bindableEvent = nil
    end

    if self.connectionsChanged then
        self.connectionsChanged:Fire(-self.totalConnections)
        self.connectionsChanged:Destroy()
        self.connectionsChanged = nil
    end

    self.totalConnections = 0

    for v8, _ in pairs(self.connections) do
        self.connections[v8] = nil
    end
end

t1.destroy = t1.Destroy
t1.Disconnect = t1.Destroy
t1.disconnect = t1.Destroy

return t1
