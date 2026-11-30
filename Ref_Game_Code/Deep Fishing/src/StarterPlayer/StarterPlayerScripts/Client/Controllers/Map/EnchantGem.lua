-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

return {
    Step = function(p1) -- Step | line: 38
        local Gem = p1.Gem

        if not Gem or not Gem.Parent or not p1.Rest then
            p1:Detach()

            return
        end

        local elapsed = os.clock()
        local v2 = math.sin(elapsed * 3.141592653589793 * 2 / 11.3) * 0.25 + 0.75
        local v4 = math.sin(elapsed * 3.141592653589793 * 2 / 3.6)
        local v5 = elapsed * 3.141592653589793 * 2 / 5.9
        local v6 = math.sin(v5) * 0.061086523819801536
        local v8 = math.cos(v5 * 0.7) * 0.061086523819801536

        Gem:PivotTo(p1.Rest * CFrame.new(0, v4 * 0.45 * v2, 0) * CFrame.Angles(0, 0.3490658503988659 * elapsed, 0) * CFrame.Angles(v6, 0, v8))

        local Light = p1.Light

        if Light and p1.Glow then
            Light.Brightness = p1.Glow * (v4 * 0.28 + 1)
        end
    end,
    SetActive = function(p2, p3) -- SetActive | line: 69
        -- upvalues: RunService (copy)
        if p3 ~= (p2.Connection ~= nil) then
            if p3 then
                p2.Connection = RunService.Heartbeat:Connect(function() -- line: 87
                    -- upvalues: p2 (copy)
                    p2:Step()
                end)
            else
                p2.Connection:Disconnect()
                p2.Connection = nil
            end
        end
    end,
    Detach = function(p4) -- Detach | line: 92
        p4:SetActive(false)

        local Gem = p4.Gem

        if Gem and Gem.Parent and p4.Rest then
            Gem:PivotTo(p4.Rest)
        end

        if p4.Light and p4.Glow then
            p4.Light.Brightness = p4.Glow
        end

        p4.Gem = nil
        p4.Light = nil
    end,
    Attach = function(p5, p6) -- Attach | line: 109
        local Map = p6:FindFirstChild("Map")
        local Enchant = Map and Map:FindFirstChild("Enchant")
        local Gem = Enchant and Enchant:FindFirstChild("Gem")

        if not Gem or not Gem:IsA("Model") or not Gem.PrimaryPart then
            p5:Detach()

            return
        end

        if Gem ~= p5.RestSource then
            p5.Rest = Gem:GetPivot()
            p5.RestSource = Gem
        end

        local v9 = Gem:FindFirstChildWhichIsA("PointLight", true)

        if v9 and v9 ~= p5.GlowSource then
            p5.Glow = v9.Brightness
            p5.GlowSource = v9
        end

        p5.Gem = Gem
        p5.Light = v9
        p5:Step()
        p5:SetActive(true)
    end,
    Init = function(p7) -- Init | line: 142
        p7.Controllers.Map:OnWorldReady(function(p8) -- line: 143
            -- upvalues: p7 (copy)
            p7:Attach(p8)
        end)
    end
}
