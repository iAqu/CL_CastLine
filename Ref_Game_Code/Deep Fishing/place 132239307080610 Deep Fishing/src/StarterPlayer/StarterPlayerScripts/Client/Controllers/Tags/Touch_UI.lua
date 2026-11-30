-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    Tag = script.Name
}

function t1.IsInPart(_, p2, p3) -- line: 7
    local TouchingParts = p3:GetTouchingParts()

    for _, v1 in ipairs(TouchingParts) do
        if p2 == v1 then
            return true
        end
    end

    return false
end

function t1.OpenIfInside(p4) -- line: 17
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v2 = Character and Character.PrimaryPart

    if v2 and not (#p4.UI.Manager.Opened.Frames > 0) then
        for v3 in pairs(p4.Parts) do
            if v3.Parent and not v3:GetAttribute("TouchDisabled") and p4:IsInPart(v2, v3) then
                local v4 = p4.UI:Get(v3.Name)

                if v4 and not v4:IsOpened() then
                    v4:Open()

                    return
                end
            end
        end
    end
end

function t1.OnAdded(p5, p6) -- line: 37
    -- upvalues: Players (copy)
    local Name = p6.Name

    p5.Parts[p6] = true
    p6.Touched:Connect(function(p7) -- line: 41
        -- upvalues: p5 (copy), p6 (copy), Name (copy), Players (copy)
        if not p6:GetAttribute("TouchDisabled") then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7.Parent)

            if PlayerFromCharacter == Players.LocalPlayer then
                local v5 = PlayerFromCharacter.Character and PlayerFromCharacter.Character.PrimaryPart

                if v5 and p5:IsInPart(v5, p6) then
                    local v6 = p5.UI:Get(Name)

                    if v6 and not v6:IsOpened() and not p5.Debounce then
                        v6:Open()
                    end
                end
            end
        end
    end)
    p6.TouchEnded:Connect(function(p8) -- line: 62
        -- upvalues: p5 (copy), p6 (copy), Name (copy), Players (copy)
        if not p6:GetAttribute("KeepOpenOnLeave") then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.Parent)

            if PlayerFromCharacter == Players.LocalPlayer then
                local v7 = PlayerFromCharacter.Character and PlayerFromCharacter.Character.PrimaryPart

                if v7 and not p5:IsInPart(v7, p6) then
                    local v8 = p5.UI:Get(Name)

                    if v8 and v8:IsOpened() then
                        v8:Close()
                    end
                end
            end
        end
    end)
end

function t1.OnRemoved(p9, p10) -- line: 84
    p9.Parts[p10] = nil
end

function t1.Init(p11) -- line: 88
    p11.Debounce = false
    p11.Parts = {}
    p11.UI.OnFrameOpened.Event:Connect(function(p12) -- line: 92
        -- upvalues: p11 (copy)
        if p12 == nil and not p11.Debounce then
            p11.Debounce = true
            task.delay(1.5, function() -- line: 95
                -- upvalues: p11 (copy)
                p11.Debounce = false
                p11:OpenIfInside()
            end)
        end
    end)
end

return t1
