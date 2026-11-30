-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local t1, v1

return {
    Open = function(p1) -- Open | line: 17
        local IceFishing = p1.Config.WorldsConfig.Get("IceFishing")
        local v2 = p1.PlayerData:Get()

        if not (IceFishing and v2) then
            return false
        end

        return (v2.Level or 1) >= (IceFishing.RequiredLevel or 1)
    end,
    FadeIn = function(_, p3) -- FadeIn | line: 26
        -- upvalues: TweenService (copy)
        local v3 = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local t3 = {}

        for _, descendant in ipairs(p3:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                local Transparency = descendant.Transparency

                descendant.Transparency = 1
                TweenService:Create(descendant, v3, {
                    Transparency = Transparency
                }):Play()
            elseif descendant:IsA("Light") then
                local Brightness = descendant.Brightness

                descendant.Brightness = 0
                TweenService:Create(descendant, v3, {
                    Brightness = Brightness
                }):Play()
            elseif descendant:IsA("Sound") then
                local Volume = descendant.Volume

                descendant.Volume = 0
                TweenService:Create(descendant, v3, {
                    Volume = Volume
                }):Play()
            elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("SurfaceGui")) and descendant.Enabled then
                descendant.Enabled = false
                table.insert(t3, descendant)
            end
        end

        task.delay(0.8, function() -- line: 47
            -- upvalues: t3 (copy)
            for _, v4 in ipairs(t3) do
                v4.Enabled = true
            end
        end)
    end,
    Reveal = function(p4, p5) -- Reveal | line: 54
        -- upvalues: t1 (ref)
        local t4 = t1

        if not t4 then
            return
        end

        t1 = nil

        local function v5() -- line: 60
            -- upvalues: t4 (copy)
            t4.Gate.Parent = t4.Parent
        end

        local ok, result = pcall(v5)

        if ok then
            if p5 then
                p4:FadeIn(t4.Gate)
            end
        else
            warn(string.format("ice_fishing_portal_restore_failed: %s", (tostring(result))))
        end
    end,
    Hide = function(p6, p7) -- Hide | line: 72
        -- upvalues: t1 (ref), v1 (ref)
        if t1 then
            return
        end

        t1 = {
            Gate = p7,
            Parent = p7.Parent
        }
        p7.Parent = nil
        v1 = task.spawn(function() -- line: 78
            -- upvalues: p6 (copy), t1 (ref), v1 (ref)
            while true do
                if t1 then
                    task.wait(1)

                    if not (t1 and p6:Open()) then
                        continue
                    end

                    break
                end

                return
            end

            v1 = nil
            p6:Reveal(true)
        end)
    end,
    CanTravel = function(p8) -- CanTravel | line: 90
        if os.clock() - (p8.TripAt or 0) < 3 then
            return false
        end

        local v6 = p8.PlayerData:Get()

        if v6 and not ((v6.Tutorial or -1) < 100) and p8:Open() then
            local v7 = p8.Controllers.ThrowCinematic.Active or p8.Controllers.Cutscene:IsBusy()

            return not v7
        end

        return false
    end,
    Travel = function(p9) -- Travel | line: 101
        p9.TripAt = os.clock()
        p9.Controllers.Cutscene:Travel("IceFishing")
        p9.Events.Client("Teleport"):Fire(true, "IceFishing")
    end,
    Start = function(p10, p11) -- Start | line: 107
        -- upvalues: Players (copy)
        p10:Stop()

        local Interactable = p11:FindFirstChild("Interactable")
        local IceFishingPortal = Interactable and Interactable:FindFirstChild("IceFishingPortal")

        if not IceFishingPortal then
            return
        end

        if not p10:Open() then
            p10:Hide(IceFishingPortal)
        end

        local Portal = IceFishingPortal:FindFirstChild("Portal")

        if Portal and Portal:IsA("BasePart") then
            p10.Connection = Portal.Touched:Connect(function(p12) -- line: 122
                -- upvalues: p10 (copy), Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character and p12:IsDescendantOf(Character) then
                    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

                    if Humanoid and not (Humanoid.Health <= 0) and p10:CanTravel() then
                        p10:Travel()
                    end
                end
            end)
        else
            warn(string.format("ice_fishing_portal_missing: %s.Interactable.%s.%s", p11.Name, "IceFishingPortal", "Portal"))
        end
    end,
    Stop = function(p13) -- Stop | line: 135
        -- upvalues: v1 (ref)
        if p13.Connection then
            p13.Connection:Disconnect()
            p13.Connection = nil
        end

        if v1 then
            task.cancel(v1)
            v1 = nil
        end

        p13:Reveal(false)
    end
}
