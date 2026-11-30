-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1

local function acquireRunnerThreadAndCallEventHandler(p1, ...) -- line: 34
    -- upvalues: v1 (ref)
    local v2 = v1

    v1 = nil
    p1(...)
    v1 = v2
end

local function runEventHandlerInFreeThread(...) -- line: 45
    -- upvalues: acquireRunnerThreadAndCallEventHandler (copy)
    acquireRunnerThreadAndCallEventHandler(...)

    while true do
        acquireRunnerThreadAndCallEventHandler(coroutine.yield())
    end
end

local t1 = {}

t1.__index = t1

function t1.new(p2, p3) -- line: 56
    -- upvalues: t1 (copy)
    return (setmetatable({
        _connected = true,
        _next = false,
        _signal = p2,
        _fn = p3
    }, t1))
end

function t1.Disconnect(p4) -- line: 65
    assert(p4._connected, "Can't disconnect a connection twice.", 2)
    p4._connected = false

    local _signal = p4._signal

    if _signal._handlerListHead == p4 then
        _signal._handlerListHead = p4._next
    else
        local v3 = _signal._handlerListHead

        while v3 and v3._next ~= p4 do
            v3 = v3._next
        end

        if v3 then
            v3._next = p4._next
        end
    end

    if _signal.connectionsChanged then
        _signal.totalConnections -= 1
        _signal.connectionsChanged:Fire(-1)
    end
end

setmetatable(t1, {
    __index = function(_, p6) -- __index | line: 94
        error(("Attempt to get Connection::%s (not a valid member)"):format((tostring(p6))), 2)
    end,
    __newindex = function(_, p8, _) -- __newindex | line: 97
        error(("Attempt to set Connection::%s (not a valid member)"):format((tostring(p8))), 2)
    end
})

local t4 = {}

t4.__index = t4

function t4.new(p10) -- line: 106
    -- upvalues: t4 (copy)
    local v4 = setmetatable({
        _handlerListHead = false
    }, t4)

    if p10 then
        v4.totalConnections = 0
        v4.connectionsChanged = t4.new()
    end

    return v4
end

function t4.Connect(p11, p12) -- line: 117
    -- upvalues: t1 (copy)
    local v5 = t1.new(p11, p12)

    if p11._handlerListHead then
        v5._next = p11._handlerListHead
    end

    p11._handlerListHead = v5

    if p11.connectionsChanged then
        p11.totalConnections += 1
        p11.connectionsChanged:Fire(1)
    end

    return v5
end

function t4.DisconnectAll(p13) -- line: 135
    p13._handlerListHead = false

    if p13.connectionsChanged then
        p13.connectionsChanged:Fire(-p13.totalConnections)
        p13.connectionsChanged:Destroy()
        p13.connectionsChanged = nil
        p13.totalConnections = 0
    end
end

t4.Destroy = t4.DisconnectAll
t4.destroy = t4.DisconnectAll

function t4.Fire(p14, ...) -- line: 152
    -- upvalues: v1 (ref), runEventHandlerInFreeThread (copy)
    local v6 = p14._handlerListHead

    while v6 do
        if v6._connected then
            v1 = v1 or coroutine.create(runEventHandlerInFreeThread)
            task.spawn(v1, v6._fn, ...)
        end

        v6 = v6._next
    end
end

function t4.Wait(p15) -- line: 167
    local thread = coroutine.running()
    local connection

    connection = p15:Connect(function(...) -- line: 170
        -- upvalues: thread (copy), connection (ref)
        connection:Disconnect()
        task.spawn(thread, ...)
    end)

    return coroutine.yield()
end

return t4
