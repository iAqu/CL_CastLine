-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local t1 = {
    "BadgesNotificationsActive",
    "PointsNotificationsActive",
    "TopbarEnabled"
}
local t2 = {
    [Enum.CoreGuiType.Backpack] = true
}
local t3 = {
    Cmdr = true,
    PendingPurchase = true,
    TeleportCover = true,
    Transition = true,
    UserGuide = true
}
local t4 = {}
local t5 = {}
local t6 = {}
local t7 = {}
local t8 = {}
local t9 = {}

local function isKept(p1, p2) -- line: 33
    for _, v1 in ipairs(p2) do
        if p1 == v1 then
            return true
        end
    end

    return false
end

function t4.Push(p3, p4) -- line: 43
    -- upvalues: Players (copy), RunService (copy), StarterGui (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (ref), t7 (ref), t8 (ref), t9 (ref)
    if t5[p3] then
        return
    end

    local v2 = next(t5) == nil

    t5[p3] = true

    for _, v3 in ipairs(p4 or {}) do
        t4.Keep(v3)
    end

    if not v2 then
        return
    end

    for _, v4 in ipairs(Enum.CoreGuiType:GetEnumItems()) do
        if v4 ~= Enum.CoreGuiType.All then
            t7[v4] = not t2[v4] and StarterGui:GetCoreGuiEnabled(v4)
        end
    end

    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

    for _, v5 in ipairs(t1) do
        local GetCore = StarterGui.GetCore
        local ok, result = pcall(GetCore, StarterGui, v5)

        if ok then
            t8[v5] = result

            local SetCore = StarterGui.SetCore

            pcall(SetCore, StarterGui, v5, false)
        end
    end

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

    local function sweep() -- line: 75
        -- upvalues: PlayerGui (copy), t3 (copy), t6 (ref), t9 (ref)
        for _, child in ipairs(PlayerGui:GetChildren()) do
            if child:IsA("LayerCollector") and child.Enabled and not t3[child.Name] then
                local t12 = t6
                local v6 = false
                local v7

                for _, v8 in ipairs(t12) do
                    if child == v8 then
                        v7 = true
                        v6 = true
                        break
                    end
                end

                if not v6 then
                    v7 = false
                end

                if not v7 then
                    t9[child] = true
                    child.Enabled = false
                end
            end
        end
    end

    sweep()
    RunService:BindToRenderStep("LoadingScreenHideAll", Enum.RenderPriority.First.Value, sweep)
end

function t4.IsPushed() -- line: 88
    -- upvalues: t5 (copy)
    return next(t5) ~= nil
end

function t4.Keep(p5) -- line: 92
    -- upvalues: t6 (ref), t9 (ref)
    local t14 = t6
    local v9 = false
    local v10

    for _, v11 in ipairs(t14) do
        if p5 == v11 then
            v10 = true
            v9 = true
            break
        end
    end

    if not v9 then
        v10 = false
    end

    if not v10 then
        table.insert(t6, p5)
    end

    if t9[p5] then
        t9[p5] = nil
        p5.Enabled = true
    end
end

function t4.Pop(p6) -- line: 102
    -- upvalues: RunService (copy), StarterGui (copy), t5 (copy), t6 (ref), t7 (ref), t8 (ref), t9 (ref)
    if t5[p6] then
        t5[p6] = nil

        if next(t5) == nil then
            t6 = {}
            RunService:UnbindFromRenderStep("LoadingScreenHideAll")

            for v12, v13 in pairs(t7) do
                StarterGui:SetCoreGuiEnabled(v12, v13)
            end

            t7 = {}

            for v14, v15 in pairs(t8) do
                local SetCore = StarterGui.SetCore

                pcall(SetCore, StarterGui, v14, v15)
            end

            t8 = {}

            for v16 in pairs(t9) do
                if v16.Parent then
                    v16.Enabled = true
                end
            end

            t9 = {}
        end
    end
end

return t4
