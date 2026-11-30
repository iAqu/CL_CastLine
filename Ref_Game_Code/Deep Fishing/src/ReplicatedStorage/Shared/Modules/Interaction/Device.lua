-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local PreferredInput = UserInputService.PreferredInput
local t1 = {}
local t2 = {}
local t3 = {
    [Enum.PreferredInput.Touch] = "Mobile",
    [Enum.PreferredInput.KeyboardAndMouse] = "PC",
    [Enum.PreferredInput.Gamepad] = "Console",
    [Enum.PreferredInput.MicroGamepad] = "Console"
}

function generateGUID(p1) -- line: 16
    -- upvalues: HttpService (copy)
    local v1 = HttpService:GenerateGUID(false)

    if not p1 then
        v1 = table.concat(v1:split("-"), "", 1, 2)
    end

    return v1
end

function t2.Listen(_, p3) -- line: 24
    -- upvalues: t1 (copy), t2 (copy)
    local t4 = {
        Callback = p3,
        GUID = generateGUID(),
        Disconnect = t2.Disconnect
    }

    table.insert(t1, t4)
    p3(t2:Get())

    return t4
end

function t2.Disconnect(p4) -- line: 37
    -- upvalues: t1 (copy)
    for i = #t1, 1, -1 do
        if t1[i].GUID == p4.GUID then
            table.remove(t1, i)
        end
    end
end

function t2.Get(_) -- line: 46
    -- upvalues: PreferredInput (ref), t3 (copy)
    return t3[PreferredInput] or "PC"
end

local function fire() -- line: 50
    -- upvalues: UserInputService (copy), PreferredInput (ref), t1 (copy), t2 (copy)
    PreferredInput = UserInputService.PreferredInput

    for _, v2 in t1 do
        v2.Callback(t2:Get())
    end
end

UserInputService.LastInputTypeChanged:Connect(function(_, _) -- line: 58
    -- upvalues: fire (copy)
    fire()
end)
UserInputService.GamepadConnected:Connect(function() -- line: 65
    -- upvalues: fire (copy)
    task.defer(fire)
end)
UserInputService.GamepadDisconnected:Connect(function() -- line: 69
    -- upvalues: fire (copy)
    task.defer(fire)
end)

return t2
