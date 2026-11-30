-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {
    "Boosts",
    "Right"
}
local t2 = {
    ThrowingButtons = true,
    AutoButons = true,
    PartyPC = true,
    FishingProds = true
}
local t4 = {
    BucketFishBar = true,
    RaidBar = true
}

return {
    Apply = function(p1, p2) -- Apply | line: 43
        -- upvalues: t2 (copy), t4 (copy)
        for _, v1 in ipairs(p1.Frames or {}) do
            if v1.Parent then
                v1.Visible = p2
            end
        end

        if p1.Header then
            local Container = p1.Header:FindFirstChild("Container")
            local Infos = Container and Container:FindFirstChild("Infos")

            local function setFishingLayout(p3) -- line: 62
                -- upvalues: Infos (copy)
                if not Infos then
                    return
                end

                for _, child in ipairs(Infos:GetChildren()) do
                    if child:IsA("GuiObject") then
                        if child.Name == "Fishing" then
                            child.Visible = p3
                        elseif child.Name == "NextEvent" then
                            child.Visible = not p3
                        end
                    end
                end
            end

            if p2 then
                for v2, v3 in pairs(p1.HeaderSnapshot or {}) do
                    if v2.Parent then
                        v2.Visible = v3
                    end
                end

                p1.HeaderSnapshot = nil
                setFishingLayout(false)
            elseif not p1.HeaderSnapshot then
                local t5 = {}
                local Children = p1.Header:GetChildren()

                if Container then
                    table.move(Container:GetChildren(), 1, #Container:GetChildren(), #Children + 1, Children)
                end

                for _, v4 in ipairs(Children) do
                    if v4:IsA("GuiObject") and v4 ~= Container and v4 ~= Infos and not t4[v4.Name] then
                        t5[v4] = v4.Visible
                        v4.Visible = false
                    end
                end

                p1.HeaderSnapshot = t5
                setFishingLayout(true)
            end
        end

        if p1.Left then
            if p2 then
                for v5, v6 in pairs(p1.LeftSnapshot or {}) do
                    if v5.Parent then
                        v5.Visible = v6
                    end
                end

                p1.LeftSnapshot = nil
            elseif not p1.LeftSnapshot then
                local t6 = {}

                for _, child in ipairs(p1.Left:GetChildren()) do
                    if child:IsA("GuiObject") and not t2[child.Name] then
                        t6[child] = child.Visible
                        child.Visible = false
                    end
                end

                p1.LeftSnapshot = t6
            end
        end

        local Backpack = p1.Controllers.Backpack

        if Backpack and Backpack.Gui then
            Backpack:SetHold("Throw", not p2)
        end

        local GiantBucket = p1.Controllers.Map.GiantBucket

        if GiantBucket then
            GiantBucket:SetThrowHold(not p2)
        end

        local v7 = p1.UI and p1.UI:Get("Footer")

        if v7 and v7.SetThrowing then
            v7:SetThrowing(not p2)
        end

        local v8 = p1.UI and p1.UI:Get("Header")

        if v8 then
            if v8.SetEventNotifyHidden then
                v8:SetEventNotifyHidden(not p2)
            end

            if v8.SetMenuHidden then
                v8:SetMenuHidden(not p2)
            end
        end
    end,
    Hide = function(p4) -- Hide | line: 165
        if p4.Hidden then
            return
        end

        p4.Hidden = true
        p4.WedgedSince = nil
        p4:Apply(false)
    end,
    Show = function(p5) -- Show | line: 176
        p5.Hidden = false
        p5.WedgedSince = nil
        p5:Apply(true)
    end,
    Audit = function(p6) -- Audit | line: 185
        if p6.Hidden then
            local Cinematic = p6.Cinematic

            if not Cinematic.Active then
                p6:Show()

                return
            end

            local ActiveBait = Cinematic.ActiveBait
            local Charging = Cinematic.Sub.RodAnimations.Charging

            if not Charging then
                Charging = Cinematic.AwaitingServer

                if not Charging then
                    Charging = Cinematic.LandedPending

                    if not Charging then
                        Charging = ActiveBait ~= nil and ActiveBait.Parent ~= nil
                    end
                end
            end

            if Charging then
                p6.WedgedSince = nil
            else
                p6.WedgedSince = p6.WedgedSince or os.clock()

                if os.clock() - p6.WedgedSince >= 3 then
                    p6.WedgedSince = nil
                    warn(string.format("ThrowCinematic: throw wedged with the HUD hidden after %ds -- force-ending it.", 3))
                    Cinematic:EndImmediate()
                end
            end
        end
    end,
    Init = function(p7) -- Init | line: 217
        -- upvalues: Players (copy), RunService (copy), t1 (copy)
        local HUD = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD")

        p7.Frames = {}

        for _, v9 in ipairs(t1) do
            local v10 = HUD:WaitForChild(v9, 10)

            if v10 then
                table.insert(p7.Frames, v10)
            else
                warn(string.format("ThrowCinematic: HUD.%s not found -- it will not hide during a throw.", v9))
            end
        end

        p7.Header = HUD:WaitForChild("Header", 10)

        if not p7.Header then
            warn("ThrowCinematic: HUD.Header not found -- it will not hide during a throw.")
        end

        p7.HeaderSnapshot = nil
        p7.Left = HUD:WaitForChild("Left", 10)

        if not p7.Left then
            warn("ThrowCinematic: HUD.Left not found -- it will not hide during a throw.")
        end

        p7.LeftSnapshot = nil
        p7.Hidden = false
        p7.WedgedSince = nil

        local n1 = 0

        RunService.Heartbeat:Connect(function(p8) -- line: 245
            -- upvalues: p7 (copy), n1 (ref)
            n1 += p8

            if not (n1 < 0.5) then
                n1 = 0
                p7:Audit()
            end
        end)
    end
}
