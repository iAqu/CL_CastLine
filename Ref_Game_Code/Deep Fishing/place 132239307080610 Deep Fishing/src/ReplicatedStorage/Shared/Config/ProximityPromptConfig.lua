-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local t1 = {
    CardPixels = {
        PC = {
            Default = 82,
            Emphasis = 132
        },
        Console = {
            Default = 95,
            Emphasis = 152
        },
        Tablet = {
            Default = 105,
            Emphasis = 168
        },
        Mobile = {
            Default = 135,
            Emphasis = 190
        }
    },
    SizeClass = {
        NPC_Sell = "Emphasis"
    },
    ReferenceViewportHeight = 1080,
    ReferenceDepth = 11.4,
    GrowLimit = 1.3,
    ShrinkLimit = 0.55,
    MinCardPixels = 44,
    MaxCardPixels = 260,
    TabletMinDimension = 600
}

function t1.Category(p1) -- line: 73
    -- upvalues: GuiService (copy), UserInputService (copy), t1 (copy)
    if GuiService:IsTenFootInterface() then
        return "Console"
    end

    if not UserInputService.TouchEnabled then
        return "PC"
    end

    p1 = p1 or t1.Viewport()

    if (if p1 then math.min(p1.X, p1.Y) else 0) >= t1.TabletMinDimension then
        return "Tablet"
    end

    return "Mobile"
end

function t1.Viewport() -- line: 89
    local CurrentCamera = workspace.CurrentCamera

    return CurrentCamera and CurrentCamera.ViewportSize
end

function t1.ClassFor(p2) -- line: 94
    -- upvalues: t1 (copy)
    for v3, v4 in pairs(t1.SizeClass) do
        if p2:FindFirstAncestor(v3) then
            return v4
        end
    end

    return "Default"
end

function t1.CardHeight(p3, p4) -- line: 104
    -- upvalues: t1 (copy)
    p4 = p4 or t1.Viewport()

    local v6 = t1.CardPixels[t1.Category(p4)] or t1.CardPixels.PC

    return (math.clamp((v6[p3] or v6.Default) * ((if p4 then p4.Y else t1.ReferenceViewportHeight) / t1.ReferenceViewportHeight), t1.MinCardPixels, t1.MaxCardPixels))
end

function t1.CardBounds(p5, p6) -- line: 117
    -- upvalues: t1 (copy)
    local v8 = t1.CardHeight(p5, p6)
    local v10 = math.max(v8 * t1.ShrinkLimit, t1.MinCardPixels)

    return v8, v10, (math.max(math.min(v8 * t1.GrowLimit, t1.MaxCardPixels), v10))
end

return t1
