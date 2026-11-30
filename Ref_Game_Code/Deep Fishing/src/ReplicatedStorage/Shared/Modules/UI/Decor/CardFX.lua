-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Parent = script.Parent
local Spin = require(Parent.Spin)
local Pulse = require(Parent.Pulse)
local Shine = require(Parent.Shine)

return function(p1) -- line: 8
    -- upvalues: Spin (copy), Pulse (copy), Shine (copy)
    local t1 = {}
    local UIStroke = p1:FindFirstChild("UIStroke")
    local UIGradient = UIStroke and UIStroke:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        table.insert(t1, Spin(UIGradient, 45))
    end

    local CanvasGroup = p1:FindFirstChild("CanvasGroup")
    local Glow = CanvasGroup and CanvasGroup:FindFirstChild("Glow")
    local UIScale = Glow and Glow:FindFirstChildOfClass("UIScale")

    if UIScale then
        table.insert(t1, Pulse(UIScale))
    end

    local Shine2 = CanvasGroup and CanvasGroup:FindFirstChild("Shine")

    if Shine2 and Shine2:IsA("GuiObject") then
        table.insert(t1, Shine(Shine2))
    end

    return function() -- line: 29
        -- upvalues: t1 (copy)
        for _, v1 in ipairs(t1) do
            v1()
        end
    end
end
