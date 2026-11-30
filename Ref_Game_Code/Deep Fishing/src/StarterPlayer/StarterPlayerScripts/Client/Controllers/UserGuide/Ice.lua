-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local t2 = {
    Fish = {
        Before = "Catch your first ",
        Action = "fish",
        Button = "Fish"
    },
    Bait = {
        Before = "Use it as ",
        Action = "bait",
        After = " for a bigger fish",
        Button = "Bait"
    },
    Ring = {
        Before = "Drop it in the ",
        Action = "ring",
        After = ": x2 chance"
    },
    Odds = {
        Before = "The ring raises your chance, but you can lose any time"
    },
    Claim = {
        Action = "Keep Fish",
        After = " to bag it. Level 7 unlocks the next stage",
        Button = "Claim"
    }
}

return {
    Controller = function(p1) -- Controller | line: 24
        local Islands = p1.Controllers.Islands
        local v1 = Islands and rawget(Islands, "IslandMisc")

        if not v1 or v1.ActiveName ~= "IceFishing" then
            return nil
        end

        local IceFishing = v1:ModuleFor("IceFishing")

        return if IceFishing and IceFishing.Active and IceFishing.World then IceFishing else nil
    end,
    Arrived = function(p2, p3) -- Arrived | line: 37
        if p2.ArrivedWorld == p3.World then
            return true
        end

        if p2.WaitWorld ~= p3.World then
            p2.WaitWorld = p3.World
            p2.WaitSince = os.clock()
        end

        if os.clock() - p2.WaitSince < 2 then
            return false
        end

        local MapNotifications = p2.Controllers.Hud.MapNotifications

        MapNotifications = MapNotifications and MapNotifications.Banners and MapNotifications.Banners.Location

        if MapNotifications and MapNotifications.Token ~= nil then
            return false
        end

        p2.ArrivedWorld = p3.World

        return true
    end,
    Active = function(p4, _) -- Active | line: 57
        local v2 = p4:Controller()

        if v2 then
            if v2.Mode ~= "Walking" then
                return v2.Guiding == true
            end

            local v3 = v2.Data and v2.Data.Perks

            if v3 ~= nil and v3.Guide == false then
                return (p4:Arrived(v2))
            end

            return false
        end

        p4.ArrivedWorld = nil
        p4.WaitWorld = nil

        return false
    end,
    LineText = function(p6, p7) -- LineText | line: 71
        local v4 = p7.Before or ""

        if p7.Action then
            v4 ..= p6:Action(p7.Action)
        end

        return v4 .. (p7.After or "")
    end,
    PulseButton = function(p8, p9, p10) -- PulseButton | line: 79
        local v5 = p10 and "IceButton" .. p10

        if p8.PulseKey and p8.PulseKey ~= v5 then
            p8:StopPulse(p8.PulseKey)
        end

        p8.PulseKey = v5

        if not v5 then
            return
        end

        p8:Pulse(v5, function() -- find | line: 88
            -- upvalues: p9 (copy), p10 (copy)
            return p9.Hud and p9.Hud.GuideTargets and p9.Hud.GuideTargets[p10]
        end)

        local Hud = p9.Hud and p9.Hud.GuideTargets and p9.Hud.GuideTargets[p10]
        local v6 = Hud

        if Hud then
            v6 = Hud:FindFirstChild("UserGuidePulse")
            Hud = Hud:FindFirstChildOfClass("UICorner")
        end

        if v6 and Hud and not v6:FindFirstChildOfClass("UICorner") then
            Hud:Clone().Parent = v6
        end
    end,
    PlaceBanner = function(p11, p12) -- PlaceBanner | line: 100
        -- upvalues: Players (copy), TweenService (copy)
        local UserGuide = Players.LocalPlayer.PlayerGui:FindFirstChild("UserGuide")
        local UserGuide2 = UserGuide and UserGuide:FindFirstChild("UserGuide")

        if not UserGuide2 or UserGuide2 == p11.BannerFrame and p11.BannerPlace == p12 then
            return
        end

        if UserGuide2 ~= p11.BannerFrame then
            p11.BannerFrame = UserGuide2
            p11.BannerHome = UserGuide2.Position
            p11.BannerSize = UserGuide2.Size
        end

        p11.BannerPlace = p12

        local BannerHome, BannerSize = p11.BannerHome, p11.BannerSize

        if p12 == "Hud" then
            BannerHome = UDim2.new(BannerHome.X.Scale, BannerHome.X.Offset, 0.26, 0)
        end

        if p12 then
            BannerSize = UDim2.new(0.4, 0, BannerSize.Y.Scale * 1.1, BannerSize.Y.Offset)
        end

        TweenService:Create(UserGuide2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = BannerHome,
            Size = BannerSize
        }):Play()
    end,
    Update = function(p13, _) -- Update | line: 118
        -- upvalues: t2 (copy)
        local v7 = p13:Controller()

        if v7 then
            p13:PlaceBanner(v7.Mode == "Walking" and "Walk" or "Hud")

            if v7.Mode == "Walking" then
                p13:PulseButton(v7, nil)

                local v8 = v7.World:FindFirstChild("Map") and v7.World.Map:FindFirstChild("Center")

                if v8 then
                    p13:PathTo("Ice", v8.Position, true)
                end

                p13:SetBanner("Go to the " .. p13:Action("ice hole"), "IceGo")
            else
                p13:ClearPath("Ice")

                local v9 = v7.GuideStep and t2[v7.GuideStep]

                p13:PulseButton(v7, v9 and v9.Button)

                if v9 then
                    p13:SetBanner(p13:LineText(v9), "Ice" .. v7.GuideStep)
                else
                    p13:HideBanner()
                end
            end
        end
    end,
    Stop = function(p15) -- Stop | line: 143
        p15.PulseKey = nil
        p15:PlaceBanner(nil)
    end,
    Init = function(p16) -- Init | line: 148
        p16.PulseKey = nil
        p16.BannerPlace = nil
    end
}
