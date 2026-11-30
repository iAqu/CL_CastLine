-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Device = require(script.Parent.Parent.Parent.Modules.Interaction.Device)
local t1 = {}
local self = setmetatable({}, {
    __mode = "k"
})

function t1.ScreenPixels(p1) -- line: 39
    local CurrentCamera = workspace.CurrentCamera
    local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0

    if Y <= 1 then
        return p1
    end

    return p1 * Y / 1080
end

function t1.BillboardFactor() -- line: 52
    -- upvalues: Device (copy)
    local CurrentCamera = workspace.CurrentCamera
    local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0
    local v2 = 1

    if Y > 1 then
        local v3 = Y / 1080

        v2 = math.clamp(v3, 0.6, 1.6) / v3
    end

    if Device:Get() == "Mobile" then
        v2 *= 0.7
    end

    return v2
end

local function referenceSide(p2) -- line: 70
    -- upvalues: t1 (copy)
    local AbsoluteSize = p2.AbsoluteSize
    local v4 = math.min(AbsoluteSize.X, AbsoluteSize.Y)

    if v4 < 1 then
        v4 = math.max(AbsoluteSize.X, AbsoluteSize.Y)
    end

    if v4 < 1 then
        return nil
    end

    local n1 = 1
    local v5 = p2

    while v5 do
        local UIScale = v5:FindFirstChildOfClass("UIScale")

        if UIScale then
            n1 *= UIScale.Scale
        end

        if v5:IsA("LayerCollector") then
            break
        end

        v5 = v5.Parent
    end

    if n1 < 0.05 then
        return nil
    end

    local v6 = v4 / n1
    local LayerCollector = p2:FindFirstAncestorWhichIsA("LayerCollector")

    if not (LayerCollector and LayerCollector:IsA("BillboardGui")) then
        local ScreenGui = if LayerCollector then LayerCollector:IsA("ScreenGui") else nil

        if not LayerCollector or not ScreenGui then
            return v6
        end

        return v6 * 1080 / t1.ScreenPixels(1080)
    end

    local Y2 = LayerCollector.AbsoluteSize.Y
    local v7 = LayerCollector.Size.Y.Scale * 30.847996945629678 + LayerCollector.Size.Y.Offset

    return if not (Y2 < 1) and not (v7 < 1) then v6 * v7 / Y2 else nil
end

local function onBillboard(p3) -- line: 120
    local LayerCollector = p3:FindFirstAncestorWhichIsA("LayerCollector")

    return LayerCollector ~= nil and (LayerCollector:IsA("BillboardGui"))
end

local function designFraction(p4, p5) -- line: 126
    -- upvalues: referenceSide (copy)
    local v8 = referenceSide(p4)

    return v8 and p5 / v8
end

function t1.Fraction(p6, p7) -- line: 132
    -- upvalues: t1 (copy), referenceSide (copy)
    local v9 = referenceSide(p6)
    local v10 = v9 and p7 / v9

    if v10 then
        local LayerCollector = p6:FindFirstAncestorWhichIsA("LayerCollector")

        if LayerCollector ~= nil and LayerCollector:IsA("BillboardGui") then
            return v10 * t1.BillboardFactor()
        end
    end

    return v10
end

function t1.Pixels(p8, p9) -- line: 141
    -- upvalues: t1 (copy)
    if p8.StrokeSizingMode ~= Enum.StrokeSizingMode.ScaledSize then
        return t1.ScreenPixels(p9)
    end

    local Parent = p8.Parent
    local v11, v12

    if Parent and Parent:IsA("GuiObject") then
        local v13 = t1.Fraction(Parent, p9)

        if v13 then
            v11 = v13
            v12 = true
        else
            v12 = false
        end
    else
        v12 = false
    end

    if not v12 then
        v11 = 0
    end

    return v11
end

local function settle(p10) -- line: 151
    -- upvalues: t1 (copy), self (copy), referenceSide (copy)
    local v14 = self[p10]

    if v14 then
        local Parent = p10.Parent
        local v15

        if Parent and Parent:IsA("GuiObject") then
            local Pixels = v14.Pixels
            local v16 = referenceSide(Parent)

            v15 = v16 and Pixels / v16
        end

        if not v15 then
            return false
        end

        self[p10] = nil
        p10.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize

        local LayerCollector = Parent:FindFirstAncestorWhichIsA("LayerCollector")

        if LayerCollector ~= nil and LayerCollector:IsA("BillboardGui") then
            p10:SetAttribute("StrokeDesignThickness", v15)
            v15 *= t1.BillboardFactor()
        end

        p10.Thickness = v15
    end

    return true
end

function t1.Apply(p11, p12) -- line: 176
    -- upvalues: t1 (copy), self (copy), settle (copy)
    local v17 = self[p11]

    if v17 then
        v17.Pixels = p12
    else
        v17 = {
            Watching = false,
            Pixels = p12
        }
        self[p11] = v17
    end

    if settle(p11) then
        return
    end

    p11.StrokeSizingMode = Enum.StrokeSizingMode.FixedSize
    p11.Thickness = t1.ScreenPixels(p12)

    if v17.Watching then
        return
    end

    v17.Watching = true

    local connection, connection2

    local function stop() -- line: 203
        -- upvalues: connection (ref), connection2 (ref)
        if connection then
            connection:Disconnect()
        end

        if connection2 then
            connection2:Disconnect()
        end
    end

    local function watchHost() -- line: 212
        -- upvalues: p11 (copy), connection (ref), connection2 (ref), settle (copy)
        if connection2 then
            connection2:Disconnect()
            connection2 = nil
        end

        local Parent = p11.Parent

        if Parent and Parent:IsA("GuiObject") then
            connection2 = Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 220
                -- upvalues: p11 (copy), connection (ref), connection2 (ref), settle (copy)
                if settle(p11) then
                    if connection then
                        connection:Disconnect()
                    end

                    if connection2 then
                        connection2:Disconnect()
                    end
                end
            end)
        end
    end

    connection = p11.AncestryChanged:Connect(function() -- line: 228
        -- upvalues: p11 (copy), connection (ref), connection2 (ref), watchHost (copy), settle (copy)
        if settle(p11) then
            if connection then
                connection:Disconnect()
            end

            if connection2 then
                connection2:Disconnect()
            end
        else
            watchHost()
        end
    end)
    p11.Destroying:Once(stop)
    watchHost()
    task.defer(function() -- line: 239
        -- upvalues: p11 (copy), connection (ref), connection2 (ref), settle (copy)
        if settle(p11) then
            if connection then
                connection:Disconnect()
            end

            if connection2 then
                connection2:Disconnect()
            end
        end
    end)
end

return t1
