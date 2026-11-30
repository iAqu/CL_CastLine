-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local UserInputService = game:GetService("UserInputService")
local t1 = {}

local function asset(p1) -- line: 10
    return "rbxassetid://" .. p1
end

local t2 = {
    [Enum.KeyCode.ButtonA] = "rbxassetid://" .. 83163788518956,
    [Enum.KeyCode.ButtonB] = "rbxassetid://" .. 108953936159727,
    [Enum.KeyCode.ButtonX] = "rbxassetid://" .. 76970543243670,
    [Enum.KeyCode.ButtonY] = "rbxassetid://" .. 140074452768615,
    [Enum.KeyCode.ButtonL1] = "rbxassetid://" .. 83236877816141,
    [Enum.KeyCode.ButtonR1] = "rbxassetid://" .. 90704658191884,
    [Enum.KeyCode.ButtonL2] = "rbxassetid://" .. 99178990057336,
    [Enum.KeyCode.ButtonR2] = "rbxassetid://" .. 137795539516168,
    [Enum.KeyCode.ButtonL3] = "rbxassetid://" .. 136008535899988,
    [Enum.KeyCode.ButtonR3] = "rbxassetid://" .. 133132039022914
}
local t3 = {
    [Enum.KeyCode.ButtonA] = "rbxassetid://" .. 100939411344199,
    [Enum.KeyCode.ButtonB] = "rbxassetid://" .. 77316364843475,
    [Enum.KeyCode.ButtonX] = "rbxassetid://" .. 86494182660469,
    [Enum.KeyCode.ButtonY] = "rbxassetid://" .. 75146271652268,
    [Enum.KeyCode.ButtonL1] = "rbxassetid://" .. 131592254149453,
    [Enum.KeyCode.ButtonR1] = "rbxassetid://" .. 80802769050623,
    [Enum.KeyCode.ButtonL2] = "rbxassetid://" .. 123474532569494,
    [Enum.KeyCode.ButtonR2] = "rbxassetid://" .. 114412765473580,
    [Enum.KeyCode.ButtonL3] = "rbxassetid://" .. 129569969342166,
    [Enum.KeyCode.ButtonR3] = "rbxassetid://" .. 125880813578247
}
local t4 = {
    [Enum.KeyCode.DPadUp] = "rbxassetid://" .. 82094839525882,
    [Enum.KeyCode.DPadDown] = "rbxassetid://" .. 92944261938683,
    [Enum.KeyCode.DPadLeft] = "rbxassetid://" .. 91120669932637,
    [Enum.KeyCode.DPadRight] = "rbxassetid://" .. 121695709598439
}
local t5 = {
    "playstation",
    "dualshock",
    "dualsense",
    "ps4",
    "ps5"
}

function t1.IsPlayStation() -- line: 52
    -- upvalues: UserInputService (copy), t5 (copy)
    local v1 = string.lower(UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA))

    for _, v2 in ipairs(t5) do
        if string.find(v1, v2, 1, true) then
            return true
        end
    end

    return false
end

function t1.Custom(p2) -- line: 63
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    return (if t1.IsPlayStation() then t3 else t2)[p2] or t4[p2]
end

function t1.IsCustom(p3) -- line: 68
    -- upvalues: t1 (copy)
    return t1.Custom(p3) ~= nil
end

function t1.Get(p4) -- line: 73
    -- upvalues: UserInputService (copy), t1 (copy)
    return t1.Custom(p4) or UserInputService:GetImageForKeyCode(p4)
end

return t1
