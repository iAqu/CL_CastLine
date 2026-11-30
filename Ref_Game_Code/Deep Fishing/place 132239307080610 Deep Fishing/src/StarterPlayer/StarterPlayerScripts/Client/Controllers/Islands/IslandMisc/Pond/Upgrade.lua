-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)
local t1 = {
    World = false,
    Part = false,
    Gui = false,
    Button = false,
    Price = false,
    Amount = false,
    Connection = false,
    Proximity = false,
    Watching = false,
    CanBuy = false,
    LevelSeen = false,
    NextRung = function(p1) -- NextRung | line: 35
        local v1 = p1.PlayerData:Get()
        local v2 = v1 and v1.Pond

        if type(v2) ~= "table" then
            return nil, nil
        end

        local PondConfig = p1.Config.PondConfig
        local v3 = v2.Level or 1

        return PondConfig.CapacityPrices[v3], PondConfig.CapacityLevels[v3 + 1]
    end,
    CheckLevel = function(p2) -- CheckLevel | line: 48
        -- upvalues: TweenService (copy), Splash (copy)
        local v4 = p2.PlayerData:Get()
        local v5 = v4 and v4.Pond
        local v6 = if type(v5) == "table" then v5.Level or 1 else nil
        local LevelSeen = p2.LevelSeen

        p2.LevelSeen = v6 or LevelSeen

        local PE09 = p2.Config.PolishConfig.PE09

        if not (PE09.Enabled and v6 and LevelSeen and LevelSeen < v6 and p2:AtHome()) then
            return
        end

        p2.Utils.Messaging.Notification({
            Style = "Success",
            Text = string.format(PE09.UpgradeFormat, p2.Modules.Pond.Sim:CapacityOf(v5)),
            Duration = PE09.ToastDuration
        })

        local Part = p2.Part

        if Part and Part.Parent and Splash.Folder then
            Splash.Sparkles(Part.Position, PE09.UpgradeColor, PE09.BurstSize, PE09.BurstCount)
        end

        local Amount = p2.Amount

        if Amount and Amount.Parent then
            local UpgradePop = Amount:FindFirstChild("UpgradePop")

            if not UpgradePop or not UpgradePop:IsA("UIScale") then
                UpgradePop = Instance.new("UIScale")
                UpgradePop.Name = "UpgradePop"
                UpgradePop.Parent = Amount
            end

            UpgradePop.Scale = PE09.PopFrom
            TweenService:Create(UpgradePop, TweenInfo.new(PE09.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
        end
    end,
    IsGamepad = function(p3) -- IsGamepad | line: 80
        local Gamepad = p3.Controllers.Input.Gamepad

        return Gamepad ~= nil and (Gamepad:IsGamepad())
    end,
    Refresh = function(p4) -- Refresh | line: 85
        local v7 = p4:AtHome()

        if p4.Gui and p4.Gui.Parent then
            local Gui = p4.Gui

            if p4.Part == false then
                Gui.Enabled = false
            else
                Gui.Enabled = v7
            end
        end

        local v8, v9 = p4:NextRung()

        if v8 ~= nil then
            p4.CanBuy = v9 ~= nil
        else
            p4.CanBuy = false
        end

        if p4.Proximity and p4.Proximity.Instance then
            p4.Modules.Interaction.Proximity.SetEnabled(p4.Proximity.Instance, v7 and p4.CanBuy and p4:IsGamepad())
        end

        if p4.Amount and p4.Amount.Parent then
            local v10 = p4.PlayerData:Get()
            local v11 = v10 and v10.Pond

            if type(v11) == "table" then
                local v12 = p4.Modules.Pond.Sim:CapacityOf(v11)

                if p4.CanBuy then
                    p4.Amount.Text = string.format("%d -> %d", v12, v9)

                    if p4.Price then
                        p4.Price.Text = "$" .. p4.Vendors.MoneyLib.DealWithPoints(v8)
                    end

                    if p4.Button then
                        p4.Button.Visible = true
                    end
                else
                    p4.Amount.Text = string.format("%d (MAX)", v12)

                    if p4.Button then
                        p4.Button.Visible = false
                    end
                end
            end
        end
    end,
    Buy = function(p5) -- Buy | line: 124
        if not p5:AtHome() then
            return
        end

        local v13 = p5.PlayerData:Get()
        local v14 = p5:NextRung()
        local Cash = v13 and v13.Cash or 0

        if not (v14 and Cash < v14) then
            p5.Events.Client("Pond"):Fire(true, "Upgrade")
        else
            p5.Utils.Messaging.Notification({
                Text = "Not enough money",
                Style = "Error",
                Duration = 3,
                Sound = "Error"
            })
            p5.Services.Monetization:OfferShortfall(nil, v14 - Cash)
        end
    end
}

function t1.BindGui(p6, p7) -- line: 148
    if p6.Connection then
        p6.Connection:Disconnect()
        p6.Connection = false
    end

    p6.Gui = p7
    p6.Button = p7:FindFirstChild("Upgrade") or false
    p6.Price = p6.Button and p6.Button:FindFirstChild("Price") or false
    p6.Amount = p7:FindFirstChild("Amount") or false
    p7.Adornee = p6.Part or nil

    if p6.Button then
        p6.Connection = p6.Button.Activated:Connect(function() -- line: 161
            -- upvalues: p6 (copy)
            p6:Buy()
        end)
    end

    p6:Refresh()
end

function t1.FindGui(_) -- line: 168
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local SurfaceGUI = PlayerGui and PlayerGui:FindFirstChild("SurfaceGUI")
    local PondUpgrade = SurfaceGUI and SurfaceGUI:FindFirstChild("PondUpgrade")

    return if PondUpgrade and PondUpgrade:IsA("SurfaceGui") then PondUpgrade else nil
end

function t1.Watch(p9) -- line: 175
    -- upvalues: Players (copy)
    if p9.Watching then
        return
    end

    p9.Watching = true
    p9.PlayerData:OnUpdate("Pond", function() -- line: 180
        -- upvalues: p9 (copy)
        p9:Refresh()
        p9:CheckLevel()
    end)
    p9:OnPondsChanged(function() -- line: 185
        -- upvalues: p9 (copy)
        p9:Refresh()
    end)

    local Gamepad = p9.Controllers.Input.Gamepad

    if Gamepad and Gamepad.Changed then
        Gamepad.Changed.Event:Connect(function() -- line: 190
            -- upvalues: p9 (copy)
            p9:Refresh()
        end)
    end

    Players.LocalPlayer:WaitForChild("PlayerGui").DescendantAdded:Connect(function(p10) -- line: 195
        -- upvalues: p9 (copy)
        if p10.Name == "PondUpgrade" and p10:IsA("SurfaceGui") and p9.World then
            task.defer(function() -- line: 198
                -- upvalues: p10 (copy), p9 (copy)
                if p10.Parent and p9.World then
                    p9:BindGui(p10)
                end
            end)
        end
    end)
end

function t1.Start(p11, p12) -- line: 207
    -- upvalues: Players (copy)
    p11:Stop()

    local Interactable = p12:FindFirstChild("Interactable")
    local v15 = Interactable and Interactable:FindFirstChild("Stud Sign")
    local SurfacePart = v15 and v15:FindFirstChild("SurfacePart")

    if not (SurfacePart and SurfacePart:IsA("BasePart")) then
        return
    end

    p11.World = p12
    p11.Part = SurfacePart
    p11:Watch()
    p11.Proximity = p11.Modules.Interaction.Proximity.Create(function() -- line: 219
        -- upvalues: p11 (copy)
        p11:Buy()
    end, {
        ActionText = "Upgrade Pond",
        ObjectText = "",
        MaxActivationDistance = 12,
        Enabled = false,
        Parent = SurfacePart
    }) or false

    local v16 = p11:FindGui()
    local v17

    if v16 then
        v17 = v16
    else
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local v18 = PlayerGui and PlayerGui:WaitForChild("SurfaceGUI", 5)

        v17 = v18 and v18:WaitForChild("PondUpgrade", 5)

        if p11.Part ~= SurfacePart then
            return
        end
    end

    if not (v17 and v17:IsA("SurfaceGui")) then
        warn("[Pond.Upgrade] PlayerGui.SurfaceGUI.PondUpgrade missing -- the Stud Sign has no gui")
        p11:Refresh()
    else
        p11:BindGui(v17)
    end
end

function t1.Stop(p13) -- line: 247
    if p13.Connection then
        p13.Connection:Disconnect()
        p13.Connection = false
    end

    if p13.Proximity then
        p13.Proximity.Clear()
        p13.Proximity = false
    end

    if p13.Gui and p13.Gui.Parent then
        p13.Gui.Adornee = nil
        p13.Gui.Enabled = false
    end

    p13.World = false
    p13.Part = false
    p13.Gui = false
    p13.Button = false
    p13.Price = false
    p13.Amount = false
end

return t1
