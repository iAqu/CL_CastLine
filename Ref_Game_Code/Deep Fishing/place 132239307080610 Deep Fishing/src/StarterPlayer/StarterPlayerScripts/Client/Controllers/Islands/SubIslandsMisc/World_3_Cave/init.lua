-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local t1 = {
    World = "World_3_Cave",
    Parent = "World 3",
    Entrance = "CaveEntrance",
    Title = "FROZEN CAVE"
}
local v2 = require(script.Parent:WaitForChild("SlotHall")).new({
    Config = "CaveConfig",
    Event = "Cave",
    Room = "FishHall",
    RodModel = "FrostbiteRodDisplay",
    Frame = "Arch",
    Owner = t1,
    Colour = Color3.fromRGB(150, 225, 255),
    RevealColour = Color3.fromRGB(190, 235, 255),
    HologramColour = Color3.fromRGB(255, 185, 60)
})
local Hazards = require(script:WaitForChild("Hazards"))

setmetatable(Hazards, {
    __index = t1
})

function t1.Template(p1) -- line: 40
    -- upvalues: t1 (copy)
    return p1.Modules.World.WorldFolder.ForKey(t1.World)
end

function t1.Bounds(p2) -- line: 46
    if p2.Box then
        return p2.Box
    end

    local v3 = p2:Template()

    if not v3 then
        return nil
    end

    local v4 = Vector3.new(1e999, 1e999, 1e999)
    local v5 = -Vector3.new(1e999, 1e999, 1e999)

    for _, descendant in ipairs(v3:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local CFrame = descendant.CFrame
            local v6 = descendant.Size / 2
            local v16 = Vector3.new(math.abs(CFrame.RightVector.X) * v6.X + math.abs(CFrame.UpVector.X) * v6.Y + math.abs(CFrame.LookVector.X) * v6.Z, math.abs(CFrame.RightVector.Y) * v6.X + math.abs(CFrame.UpVector.Y) * v6.Y + math.abs(CFrame.LookVector.Y) * v6.Z, math.abs(CFrame.RightVector.Z) * v6.X + math.abs(CFrame.UpVector.Z) * v6.Y + math.abs(CFrame.LookVector.Z) * v6.Z)

            v4 = v4:Min(CFrame.Position - v16)
            v5 = v5:Max(CFrame.Position + v16)
        end
    end

    if v4.X > v5.X then
        return nil
    end

    p2.Box = {
        Min = v4,
        Max = v5
    }

    return p2.Box
end

function t1.Contains(p3, p4) -- line: 75
    local v17 = p3:Bounds()

    if not v17 then
        return false
    end

    if p4.X >= v17.Min.X and p4.X <= v17.Max.X and p4.Y >= v17.Min.Y and p4.Y <= v17.Max.Y and p4.Z >= v17.Min.Z then
        return p4.Z <= v17.Max.Z
    end

    return false
end

function t1.Progress(p5) -- line: 85
    local v18 = p5.PlayerData:Get()
    local v19, v20

    if v18 then
        if type(v18.Cave) == "table" then
            local Cave = v18.Cave

            if Cave then
                v19 = Cave
                v20 = true
            else
                v20 = false
            end
        else
            v20 = false
        end
    else
        v20 = false
    end

    if not v20 then
        v19 = {}
    end

    return v19
end

function t1.ExitFrame(_) -- line: 93
    -- upvalues: Players (copy)
    local HUD = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local ExitButton = Header and Header:FindFirstChild("ExitButton")

    if ExitButton and ExitButton:IsA("Frame") then
        return ExitButton
    end

    warn("cave_exit_button_missing: HUD.Header.ExitButton")

    return nil
end

function t1.ShowExit(p7) -- line: 104
    -- upvalues: TweenService (copy), v1 (copy), t1 (copy)
    p7:HideExit()

    local v21 = p7:ExitFrame()
    local v22, v23

    if v21 then
        v22 = v21:FindFirstChild("Exit")

        if v22 and v22:IsA("GuiButton") then
            local Title = v21:FindFirstChild("Title")

            if Title and Title:IsA("TextLabel") then
                Title.Text = t1.Title
            end

            v23 = false
        else
            v23 = true
        end
    else
        v22 = v21
        v23 = true
    end

    if v23 then
        return
    end

    v21.Visible = true
    p7.ExitConnection = v22.Activated:Connect(function() -- line: 116
        -- upvalues: p7 (copy)
        p7:Leave()
    end)

    local UIScale = v21:FindFirstChildOfClass("UIScale")

    if UIScale then
        UIScale.Scale = 0
        TweenService:Create(UIScale, v1, {
            Scale = 1
        }):Play()
    end
end

function t1.HideExit(p8) -- line: 127
    -- upvalues: Players (copy)
    if p8.ExitConnection then
        p8.ExitConnection:Disconnect()
        p8.ExitConnection = nil
    end

    local v24 = Players.LocalPlayer:FindFirstChild("PlayerGui") and Players.LocalPlayer.PlayerGui:FindFirstChild("HUD")

    v24 = v24 and v24:FindFirstChild("Header") and v24.Header:FindFirstChild("ExitButton")

    if v24 then
        v24.Visible = false
    end
end

function t1.Travel(p9, p10) -- line: 141
    if p9.Busy then
        return
    end

    p9:HookRefusal()
    p9.Busy = true
    p9:HideExit()
    p9.Controllers.Cutscene:Play(p10)
    p9.Events.Client("Teleport"):Fire(true, p10)
end

function t1.HookRefusal(p11) -- line: 154
    -- upvalues: t1 (copy)
    if p11.RefusalHooked then
        return
    end

    p11.RefusalHooked = true
    p11.Events.Client("Teleport"):Connect(function(p12) -- line: 159
        -- upvalues: p11 (copy), t1 (copy)
        if type(p12) ~= "table" or p12.Success or p12.World ~= t1.World then
            return
        end

        p11.Controllers.Cutscene:Travel(t1.Parent)
        p11.Busy = false
    end)
end

function t1.Leave(p13) -- line: 169
    -- upvalues: t1 (copy)
    p13:Travel(t1.Parent)
end

function t1.BindEntrance(p14) -- line: 173
    -- upvalues: Players (copy), t1 (copy)
    local v25 = p14.WorldModel:FindFirstChild(t1.Entrance, true)

    if not (v25 and v25:IsA("BasePart")) then
        return
    end

    table.insert(p14.Connections, v25.Touched:Connect(function(p15) -- line: 178
        -- upvalues: p14 (copy), Players (copy), t1 (copy)
        local Character = Players.LocalPlayer.Character

        if not p14.Busy and Character and p15:IsDescendantOf(Character) then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid and not (Humanoid.Health <= 0) and p14:Progress().KeyInserted then
                p14:Travel(t1.World)
            end
        end
    end))
end

function t1.Heal(_) -- line: 194
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid and Humanoid.Health > 0 then
        Humanoid.Health = Humanoid.MaxHealth
    end
end

function t1.Start(p17, p18) -- line: 205
    -- upvalues: t1 (copy), v2 (copy), Hazards (copy)
    if p17.Started and p17.WorldModel == p18 then
        return
    end

    p17:Stop()
    p17.Started = true
    p17.WorldModel = p18
    p17.Connections = {}

    if p18.Name ~= t1.World then
        p17:Heal()
        p17:BindEntrance()

        return
    end

    v2:Bind(p18)
    Hazards:Bind(p18)
    p17:ShowExit()
end

function t1.Stop(p19) -- line: 225
    -- upvalues: t1 (copy), v2 (copy), Hazards (copy)
    if p19.Started then
        p19.Started = false

        if p19.WorldModel and p19.WorldModel.Name == t1.World then
            p19:Heal()
        end

        for _, v27 in ipairs(p19.Connections or {}) do
            v27:Disconnect()
        end

        p19.Connections = {}
        p19:HideExit()
        v2:Unbind()
        Hazards:Unbind()
        p19.Busy = false
    end
end

return t1
