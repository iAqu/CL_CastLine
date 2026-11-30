-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local t1 = {
    World = "World_4_Volcano",
    Parent = "World 4",
    Entrance = "ForgeEntrance",
    Title = "EMBER VOLCANO"
}
local Levers = require(script:WaitForChild("Levers"))

setmetatable(Levers, {
    __index = t1
})

local Hazards = require(script:WaitForChild("Hazards"))

setmetatable(Hazards, {
    __index = t1
})

local v2 = require(script.Parent:WaitForChild("SlotHall")).new({
    Config = "VolcanoConfig",
    Event = "Volcano",
    Room = "Rotunda",
    RodModel = "MagmaRodDisplay",
    Frame = "Arch",
    Owner = t1,
    Colour = Color3.fromRGB(255, 140, 50),
    RevealColour = Color3.fromRGB(255, 190, 90)
})

function t1.Template(p1) -- line: 38
    -- upvalues: t1 (copy)
    return p1.Modules.World.WorldFolder.ForKey(t1.World)
end

function t1.Bounds(p2) -- line: 44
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

function t1.Contains(p3, p4) -- line: 73
    local v17 = p3:Bounds()

    if not v17 then
        return false
    end

    if p4.X >= v17.Min.X and p4.X <= v17.Max.X and p4.Y >= v17.Min.Y and p4.Y <= v17.Max.Y and p4.Z >= v17.Min.Z then
        return p4.Z <= v17.Max.Z
    end

    return false
end

function t1.Progress(p5) -- line: 83
    local v18 = p5.PlayerData:Get()
    local v19, v20

    if v18 then
        if type(v18.Volcano) == "table" then
            local Volcano = v18.Volcano

            if Volcano then
                v19 = Volcano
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

function t1.ExitFrame(_) -- line: 91
    -- upvalues: Players (copy)
    local HUD = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local ExitButton = Header and Header:FindFirstChild("ExitButton")

    if ExitButton and ExitButton:IsA("Frame") then
        return ExitButton
    end

    warn("volcano_exit_button_missing: HUD.Header.ExitButton")

    return nil
end

function t1.ShowExit(p7) -- line: 102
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
    p7.ExitConnection = v22.Activated:Connect(function() -- line: 114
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

function t1.HideExit(p8) -- line: 124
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

function t1.Travel(p9, p10) -- line: 137
    if p9.Busy then
        return
    end

    p9:HookRefusal()
    p9.Busy = true
    p9:HideExit()
    p9.Controllers.Cutscene:Play(p10)
    p9.Events.Client("Teleport"):Fire(true, p10)
end

function t1.HookRefusal(p11) -- line: 149
    -- upvalues: t1 (copy)
    if p11.RefusalHooked then
        return
    end

    p11.RefusalHooked = true
    p11.Events.Client("Teleport"):Connect(function(p12) -- line: 154
        -- upvalues: p11 (copy), t1 (copy)
        if type(p12) ~= "table" or p12.Success or p12.World ~= t1.World then
            return
        end

        p11.Controllers.Cutscene:Travel(t1.Parent)
        p11.Busy = false
    end)
end

function t1.Leave(p13) -- line: 163
    -- upvalues: t1 (copy)
    p13:Travel(t1.Parent)
end

function t1.BindEntrance(p14) -- line: 167
    -- upvalues: Players (copy), t1 (copy)
    local v25 = p14.WorldModel:FindFirstChild(t1.Entrance, true)

    if not (v25 and v25:IsA("BasePart")) then
        return
    end

    table.insert(p14.Connections, v25.Touched:Connect(function(p15) -- line: 172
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

function t1.Start(p16, p17) -- line: 189
    -- upvalues: t1 (copy), Levers (copy), Hazards (copy), v2 (copy)
    if p16.Started and p16.WorldModel == p17 then
        return
    end

    p16:Stop()
    p16.Started = true
    p16.WorldModel = p17
    p16.Connections = {}

    if p17.Name ~= t1.World then
        p16:BindEntrance()

        return
    end

    Levers:Bind(p17)
    Hazards:Bind(p17)
    v2:Bind(p17)
    p16:ShowExit()
end

function t1.Stop(p18) -- line: 208
    -- upvalues: Levers (copy), Hazards (copy), v2 (copy)
    if p18.Started then
        p18.Started = false

        for _, v27 in ipairs(p18.Connections or {}) do
            v27:Disconnect()
        end

        p18.Connections = {}
        p18:HideExit()
        Levers:Unbind()
        Hazards:Unbind()
        v2:Unbind()
        p18.Busy = false
    end
end

return t1
