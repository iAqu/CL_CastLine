-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    ParticleEmitter = true,
    Trail = true,
    Beam = true,
    Fire = true,
    Smoke = true,
    Sparkles = true
}
local Players = game:GetService("Players")
local t2 = {
    World = false,
    Hidden = false,
    Watching = false,
    Sign = false,
    SignText = false,
    PaintSign = function(p1, p2) -- PaintSign | line: 28
        -- upvalues: Players (copy)
        local v1 = p2:FindFirstChild("Interactable") and p2.Interactable:FindFirstChild("PondWater")
        local v2 = v1 and v1:FindFirstChild("OfflineText", true)

        if not (v2 and v2:IsA("TextLabel")) then
            return
        end

        if p1.Sign ~= v2 then
            p1.Sign = v2
            p1.SignText = v2.Text
        end

        if p1:AtHome() then
            v2.Text = p1.SignText
        else
            local PlayerByUserId = Players:GetPlayerByUserId(p1:CurrentPond() or 0)

            if PlayerByUserId then
                v2.Text = PlayerByUserId.DisplayName .. "'s Pond"
            else
                v2.Text = p1.SignText
            end
        end
    end,
    Targets = function(_, p4) -- Targets | line: 46
        local t3 = {}
        local Interactable = p4:FindFirstChild("Interactable")

        if Interactable then
            for _, v3 in ipairs({ "Stud Sign" }) do
                local v4 = Interactable:FindFirstChild(v3)

                if v4 then
                    table.insert(t3, v4)
                end
            end

            local PondShop = Interactable:FindFirstChild("PondShop")
            local Reference = PondShop and PondShop:FindFirstChild("Reference")

            if Reference and Reference:IsA("ObjectValue") and Reference.Value then
                table.insert(t3, Reference.Value)
            end
        end

        return t3
    end,
    HideOne = function(_, p6, p7) -- HideOne | line: 68
        -- upvalues: t1 (copy)
        if p6[p7] ~= nil then
            return
        end

        if p7:IsA("BasePart") then
            p6[p7] = {
                LocalTransparencyModifier = p7.LocalTransparencyModifier,
                CanCollide = p7.CanCollide,
                CanTouch = p7.CanTouch,
                CanQuery = p7.CanQuery
            }
            p7.LocalTransparencyModifier = 1
            p7.CanCollide = false
            p7.CanTouch = false
            p7.CanQuery = false
        elseif p7:IsA("Decal") or p7:IsA("Texture") then
            p6[p7] = {
                Transparency = p7.Transparency
            }
            p7.Transparency = 1
        elseif not p7:IsA("LayerCollector") and not p7:IsA("Light") and not p7:IsA("Highlight") and not t1[p7.ClassName] then
            if p7:IsA("ProximityPrompt") then
                p6[p7] = {
                    Enabled = p7.Enabled
                }
                p7.Enabled = false
            end
        else
            p6[p7] = {
                Enabled = p7.Enabled
            }
            p7.Enabled = false

            if p7:IsA("ParticleEmitter") then
                p7:Clear()
            end
        end
    end
}

function t2.Hide(p8, p9) -- line: 100
    if p8.Hidden then
        return
    end

    local t4 = {}

    p8.Hidden = t4

    for _, v5 in ipairs(p8:Targets(p9)) do
        p8:HideOne(t4, v5)

        for _, descendant in ipairs(v5:GetDescendants()) do
            p8:HideOne(t4, descendant)
        end
    end

    local v6 = p9:FindFirstChild("Interactable") and p9.Interactable:FindFirstChild("PondShop")

    if v6 and v6:IsA("BasePart") and t4[v6] == nil then
        t4[v6] = {
            CanTouch = v6.CanTouch
        }
        v6.CanTouch = false
    end

    local PondShop = p8.UI:Get("PondShop")

    if PondShop and PondShop:IsOpened() then
        PondShop:Close()
    end
end

function t2.Show(p10) -- line: 124
    local Hidden = p10.Hidden

    if Hidden then
        p10.Hidden = false

        for v7, v8 in pairs(Hidden) do
            if v7.Parent then
                for v9, v10 in pairs(v8) do
                    v7[v9] = v10
                end
            end
        end
    end
end

function t2.Apply(p11) -- line: 139
    if p11.World then
        if p11:AtHome() then
            p11:Show()
        else
            p11:Hide(p11.World)
        end

        p11:PaintSign(p11.World)
    end
end

function t2.Start(p12, p13) -- line: 151
    p12:Stop()
    p12.World = p13

    if not p12.Watching then
        p12.Watching = true
        p12:OnPondsChanged(function() -- line: 156
            -- upvalues: p12 (copy)
            p12:Apply()
        end)
    end

    p12:Apply()
end

function t2.Stop(p14) -- line: 163
    p14:Show()

    if p14.Sign and p14.Sign.Parent then
        p14.Sign.Text = p14.SignText
    end

    p14.Sign = false
    p14.World = false
end

return t2
