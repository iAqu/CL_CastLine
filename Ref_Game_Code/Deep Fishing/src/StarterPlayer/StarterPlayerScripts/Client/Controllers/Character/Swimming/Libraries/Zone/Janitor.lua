-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Heartbeat = game:GetService("RunService").Heartbeat
local v1 = newproxy(true)

getmetatable(v1).__tostring = function() -- line: 11
    return "IndicesReference"
end

local v2 = newproxy(true)

getmetatable(v2).__tostring = function() -- line: 16
    return "LinkToInstanceIndex"
end

local t1 = {
    ClassName = "Janitor",
    __index = {
        CurrentlyCleaning = true,
        [v1] = nil
    }
}
local t3 = {
    ["function"] = true,
    RBXScriptConnection = "Disconnect"
}

function t1.new() -- line: 40
    -- upvalues: v1 (copy), t1 (copy)
    return (setmetatable({
        CurrentlyCleaning = false,
        [v1] = nil
    }, t1))
end

function t1.Is(p1) -- line: 52
    -- upvalues: t1 (copy)
    if type(p1) == "table" then
        return getmetatable(p1) == t1
    end

    return false
end

t1.is = t1.Is

function t1.__index.Add(p2, p3, p4, p5) -- line: 65
    -- upvalues: v1 (copy), t3 (copy)
    local v3 = if p5 == nil then newproxy(false) else p5

    if v3 then
        p2:Remove(v3)

        local v4 = p2[v1]

        if not v4 then
            v4 = {}
            p2[v1] = v4
        end

        v4[v3] = p3
    end

    p4 = p4 or t3[typeof(p3)] or "Destroy"

    if type(p3) ~= "function" and not p3[p4] then
        warn(string.format("Object %s doesn't have method %s, are you sure you want to add it? Traceback: %s", tostring(p3), tostring(p4), debug.traceback(nil, 2)))
    end

    p2[p3] = p4

    return p3, v3
end

t1.__index.Give = t1.__index.Add

function t1.__index.AddObject(p6, p7) -- line: 131
    local v6 = newproxy(false)

    return p6:Add(p7, false, v6), v6
end

t1.__index.GiveObject = t1.__index.AddObject

function t1.__index.Remove(p8, p9) -- line: 155
    -- upvalues: v1 (copy)
    local v7 = p8[v1]

    if v7 then
        local v8 = v7[p9]

        if v8 then
            local v9 = p8[v8]

            if v9 then
                if v9 == true then
                    v8()
                else
                    local v10 = v8[v9]

                    if v10 then
                        v10(v8)
                    end
                end

                p8[v8] = nil
            end

            v7[p9] = nil
        end
    end

    return p8
end

function t1.__index.Get(p10, p11) -- line: 189
    -- upvalues: v1 (copy)
    local v11 = p10[v1]

    if v11 then
        return v11[p11]
    end
end

function t1.__index.Cleanup(p12) -- line: 200
    -- upvalues: v1 (copy)
    if p12.CurrentlyCleaning then
        return
    end

    p12.CurrentlyCleaning = nil

    for v12, v13 in next, p12 do
        if v12 ~= v1 then
            local v14 = type(v12)

            if v14 ~= "string" and v14 ~= "number" then
                if v13 == true then
                    v12()
                else
                    local v15 = v12[v13]

                    if v15 then
                        v15(v12)
                    end
                end
            end

            p12[v12] = nil
        end
    end

    local v16 = p12[v1]

    if v16 then
        for v17 in next, v16 do
            v16[v17] = nil
        end

        p12[v1] = {}
    end

    p12.CurrentlyCleaning = false
end

t1.__index.Clean = t1.__index.Cleanup

function t1.__index.Destroy(p13) -- line: 246
    p13:Cleanup()
end

t1.__call = t1.__index.Cleanup

local t5 = {
    Connected = true
}

t5.__index = t5

function t5.Disconnect(p14) -- line: 260
    if p14.Connected then
        p14.Connected = false
        p14.Connection:Disconnect()
    end
end

function t5.__tostring(p15) -- line: 267
    return "Disconnect<" .. tostring(p15.Connected) .. ">"
end

function t1.__index.LinkToInstance(p16, p17, p18) -- line: 277
    -- upvalues: Heartbeat (copy), v2 (copy), t5 (copy)
    local connection
    local v18 = p18 and newproxy(false) or v2
    local v19 = p17.Parent == nil
    local self = setmetatable({}, t5)

    local function ChangedFunction(_, p20) -- line: 283
        -- upvalues: p16 (copy), connection (ref), v19 (ref), self (copy), Heartbeat (copy)
        if self.Connected then
            v19 = p20 == nil

            if v19 then
                coroutine.wrap(function() -- line: 289
                    -- upvalues: p16 (copy), connection (ref), v19 (ref), self (copy), Heartbeat (copy)
                    Heartbeat:Wait()

                    if self.Connected then
                        if connection.Connected then
                            while v19 and connection.Connected and self.Connected do
                                Heartbeat:Wait()
                            end

                            if self.Connected and v19 then
                                p16:Cleanup()
                            end
                        else
                            p16:Cleanup()
                        end
                    end
                end)()
            end
        end
    end

    connection = p17.AncestryChanged:Connect(ChangedFunction)
    self.Connection = connection

    if v19 then
        local Parent = p17.Parent

        if self.Connected then
            v19 = Parent == nil

            if v19 then
                coroutine.wrap(function() -- line: 289
                    -- upvalues: p16 (copy), connection (ref), v19 (ref), self (copy), Heartbeat (copy)
                    Heartbeat:Wait()

                    if self.Connected then
                        if connection.Connected then
                            while v19 and connection.Connected and self.Connected do
                                Heartbeat:Wait()
                            end

                            if self.Connected and v19 then
                                p16:Cleanup()
                            end
                        else
                            p16:Cleanup()
                        end
                    end
                end)()
            end
        end
    end

    return p16:Add(self, "Disconnect", v18)
end

function t1.__index.LinkToInstances(p21, ...) -- line: 325
    -- upvalues: t1 (copy)
    local v21 = t1.new()

    for _, v22 in ipairs({ ... }) do
        v21:Add(p21:LinkToInstance(v22, true), "Disconnect")
    end

    return v21
end

for v23, v24 in next, t1.__index do
    local v26 = string.sub(string.lower(v23), 1, 1) .. string.sub(v23, 2)

    t1.__index[v26] = v24
end

return t1
