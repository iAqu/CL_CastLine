-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local t1 = {
    WeatherHeld = false
}
local t2 = {
    "Ocean"
}
local t3 = {
    "Interactable",
    "Teleport",
    "Portal"
}
local t4 = {
    Rain = true,
    Thunder = true
}
local t5 = {
    "World",
    "Stuff"
}

function t1.GetSound(p1, p2) -- line: 64
    local function soundOn(p3) -- line: 65
        if p3 then
            if p3:IsA("Sound") then
                return p3
            end

            if p3:IsA("BasePart") then
                return p3:FindFirstChildWhichIsA("Sound")
            end
        end

        return nil
    end

    local v1 = p1.Folder and p1.Folder:FindFirstChild(p2)

    if v1 then
        if not v1:IsA("Sound") then
            v1 = if v1:IsA("BasePart") then v1:FindFirstChildWhichIsA("Sound") else nil
        end
    else
        v1 = nil
    end

    if v1 then
        return v1
    end

    local v2 = os.clock() + 20

    while true do
        for _, v3 in ipairs(p1.Roots) do
            for _, descendant in ipairs(v3:GetDescendants()) do
                if descendant.Name == p2 then
                    local v4 = if not descendant then nil
                        elseif descendant:IsA("Sound") then descendant
                        elseif descendant:IsA("BasePart") then descendant:FindFirstChildWhichIsA("Sound")
                        else nil

                    if v4 then
                        return v4
                    end
                end
            end
        end

        task.wait(0.25)

        if v2 < os.clock() then
            warn(string.format("[Ambience] no bed named %s anywhere under workspace.World or workspace.Stuff", p2))

            return nil
        end
    end
end

function t1.StormActive(p4) -- line: 105
    -- upvalues: t4 (copy)
    for v5, v6 in pairs(p4.Config.MutationConfig.Mutations) do
        if t4[v6.Event or v5] then
            local Attribute = p4.Bus:GetAttribute(v5)

            if typeof(Attribute) == "number" and Attribute > 0 then
                return true
            end
        end
    end

    return false
end

function t1.RainOwnsAmbience(p5) -- line: 119
    -- upvalues: t4 (copy)
    local MutationEvent = p5.MutationEvent
    local v7 = MutationEvent and MutationEvent:PrimaryEvent()

    if v7 == nil then
        return true
    end

    return t4[v7] == true
end

function t1.Drive(_, p7, p8, p9) -- line: 128
    -- upvalues: RunService (copy)
    local Volume = p7.Volume

    p7.Looped = true
    p7.Volume = 0
    p7:Stop()

    local n1 = 0

    RunService.Heartbeat:Connect(function(p10) -- line: 135
        -- upvalues: p7 (copy), p8 (copy), p9 (copy), Volume (copy), n1 (ref)
        local v9 = math.clamp(p8(), 0, 1)

        if p9 then
            local v10 = p10 / p9

            n1 += math.clamp(v9 - n1, -v10, v10)
        else
            n1 = v9
        end

        p7.Volume = Volume * n1

        if p7.Volume <= 0.001 then
            if p7.IsPlaying then
                p7:Stop()
            end
        elseif not p7.IsPlaying then
            p7:Play()
        end
    end)
end

function t1.SilenceTemplates(_) -- line: 163
    -- upvalues: ReplicatedStorage (copy)
    for _, descendant in ipairs(ReplicatedStorage.Prefabs:GetDescendants()) do
        if descendant:IsA("Sound") and descendant.Playing then
            descendant.Playing = false
        end
    end
end

function t1.BindWorldBeds(p12, p13) -- line: 175
    -- upvalues: t2 (copy), t3 (copy)
    p12.WorldBeds = p12.WorldBeds or {}
    p12.ShoreEmitters = p12.ShoreEmitters or {}

    local Interactable = p13:FindFirstChild("Interactable")

    for _, v14 in ipairs(t2) do
        local v15 = Interactable and Interactable:FindFirstChild(v14)
        local v16 = v15 and v15:FindFirstChildWhichIsA("Sound", true)
        local v17 = p12.WorldBeds[v14]

        if v17 and v17 ~= v16 then
            v17:Stop()
        end

        p12.WorldBeds[v14] = v16
        p12.ShoreEmitters[v14] = nil

        if v16 then
            if v15:IsA("BasePart") then
                p12.ShoreEmitters[v14] = {
                    Part = v15,
                    Emitter = p12:ShoreEmitter(v15, v16)
                }
            end

            v16.Looped = true

            if not v16.IsPlaying then
                v16:Play()
            end
        end
    end

    local v18 = p13

    for _, v19 in ipairs(t3) do
        v18 = v18 and v18:FindFirstChild(v19)
    end

    local Sound = if not (v18 and v18:IsA("BasePart")) then nil else v18:FindFirstChildWhichIsA("Sound")

    if p12.PortalHum and p12.PortalHum ~= Sound then
        p12.PortalHum:Stop()
    end

    p12.PortalHum = Sound
    p12.PortalHumPart = if not Sound then nil else v18

    if Sound then
        Sound.Looped = true
    end
end

function t1.StepPortalHum(p14) -- line: 215
    -- upvalues: Players (copy)
    local PortalHum, PortalHumPart = p14.PortalHum, p14.PortalHumPart

    if not (PortalHum and PortalHumPart and PortalHumPart.Parent) then
        return
    end

    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v20 = HumanoidRootPart ~= nil and (HumanoidRootPart.Position - PortalHumPart.Position).Magnitude <= 90

    if not v20 or PortalHum.IsPlaying then
        if not v20 and PortalHum.IsPlaying then
            PortalHum:Stop()
        end
    else
        PortalHum:Play()
    end
end

function t1.ShoreEmitter(_, p16, p17) -- line: 234
    local ShoreEmitter = p16:FindFirstChild("ShoreEmitter")

    if not (ShoreEmitter and ShoreEmitter:IsA("Attachment")) then
        ShoreEmitter = Instance.new("Attachment")
        ShoreEmitter.Name = "ShoreEmitter"
        ShoreEmitter.Parent = p16
    end

    p17.Parent = ShoreEmitter

    return ShoreEmitter
end

function t1.FollowShores(p18) -- line: 246
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local CFramePosition = CurrentCamera.CFrame.Position

        for _, v21 in pairs(p18.ShoreEmitters or {}) do
            local Part = v21.Part
            local v22 = Part.Size / 2
            local v23 = Part.CFrame:PointToObjectSpace(CFramePosition)

            v21.Emitter.Position = Vector3.new(math.clamp(v23.X, -v22.X, v22.X), math.clamp(v23.Y, -v22.Y, v22.Y), (math.clamp(v23.Z, -v22.Z, v22.Z)))
        end
    end
end

function t1.EventOwnsAmbience(p19) -- line: 270
    local MutationEvent = p19.MutationEvent

    return MutationEvent ~= nil and MutationEvent:PrimaryEvent() ~= nil
end

function t1.BindAir(p20, p21) -- line: 275
    local W07 = p20.Config.PolishConfig.W07

    p20.AirWorld = p21.Name

    local Interactable = p21:FindFirstChild("Interactable")
    local v30 = Interactable and Interactable:FindFirstChild(W07.PierAnchor)

    if not (v30 and v30:IsA("BasePart")) then
        v30 = if v30 then v30:FindFirstChildWhichIsA("BasePart", true) else nil
    end

    if v30 then
        p20.GullPoint = v30.Position + Vector3.new(0, W07.GullLift, 0)
    else
        p20.GullPoint = nil
    end

    if p20.GullAnchor and p20.GullPoint then
        p20.GullAnchor.WorldPosition = p20.GullPoint
    end
end

function t1.StartAir(p22) -- line: 287
    -- upvalues: SoundService (copy)
    local W07 = p22.Config.PolishConfig.W07
    local SFX = SoundService:FindFirstChild("SFX")

    if not SFX then
        warn(string.format("[Ambience] %s is missing -- no world air beds", "SoundService.SFX"))

        return
    end

    for v31, v32 in pairs(W07.Air) do
        local v33 = SFX:FindFirstChild(v32)

        if v33 and v33:IsA("Sound") then
            p22:Drive(v33, function() -- line: 297
                -- upvalues: p22 (copy), W07 (copy), v31 (copy)
                if W07.Enabled and p22.AirWorld == v31 and not p22:EventOwnsAmbience() then
                    return 1
                end

                return 0
            end, W07.Fade)
        end
    end

    local v34 = SFX:FindFirstChild(W07.Gulls)

    if v34 and v34:IsA("Sound") then
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "PierGulls"
        Attachment.Parent = workspace.Terrain

        if p22.GullPoint then
            Attachment.WorldPosition = p22.GullPoint
        end

        p22.GullAnchor = Attachment

        local clone = v34:Clone()

        clone.Looped = false
        clone.Volume = 0
        clone.Parent = Attachment
        task.spawn(function() -- line: 315
            -- upvalues: p22 (copy), W07 (copy), v34 (copy), clone (copy)
            local v35 = Random.new()

            while true do
                task.wait(v35:NextNumber(W07.GullGapMin, W07.GullGapMax))

                local DayNight = p22.DayNight
                local NightAlpha = if DayNight then p22.DayNight.NightAlpha else nil
                local v36 = 1 - (if not DayNight or not NightAlpha then 0 else NightAlpha)

                if W07.Enabled and p22.GullPoint and W07.GullWorlds[p22.AirWorld or ""] and not p22:StormActive() and not (v36 < 0.1) then
                    p22:GullCall(clone, v34.Volume * W07.GullVolume * v36 * v35:NextNumber(0.7, 1), v35)
                end
            end
        end)
    end
end

function t1.GullCall(p23, p24, p25, p26) -- line: 329
    -- upvalues: TweenService (copy)
    local W07 = p23.Config.PolishConfig.W07
    local v37 = p26:NextNumber(W07.CallMin, W07.CallMax)
    local v38 = TweenInfo.new(W07.CallFade, Enum.EasingStyle.Sine)

    p24.PlaybackSpeed = p26:NextNumber(0.94, 1.06)
    p24.TimePosition = p26:NextNumber(0, (math.max(p24.TimeLength - v37, 0)))
    p24.Volume = 0
    p24:Play()
    TweenService:Create(p24, v38, {
        Volume = p25
    }):Play()
    task.wait((math.max(v37 - W07.CallFade, 0)))
    TweenService:Create(p24, v38, {
        Volume = 0
    }):Play()
    task.wait(W07.CallFade)
    p24:Stop()
end

function t1.Init(p27) -- line: 344
    -- upvalues: RunService (copy), ReplicatedStorage (copy), t1 (copy), t5 (copy)
    p27:SilenceTemplates()

    local t6 = {}

    for _, v41 in ipairs(t5) do
        local v42 = workspace:WaitForChild(v41, 30)

        if v42 then
            table.insert(t6, v42)
        end
    end

    if #t6 == 0 then
        warn(string.format("[Ambience] workspace.World and workspace.Stuff missing -- no ambience beds will play"))
    else
        p27.Roots = t6

        local Stuff = workspace:FindFirstChild("Stuff")

        p27.Folder = Stuff and Stuff:FindFirstChild("Ambience")
        p27.Bus = ReplicatedStorage.Shared.Modules.Items.Mutation
        p27.Controllers.Map:OnWorldReady(function(p28) -- line: 364
            -- upvalues: p27 (copy)
            p27:BindWorldBeds(p28)
            p27:BindAir(p28)
        end)
        RunService.Heartbeat:Connect(function() -- line: 368
            -- upvalues: p27 (copy)
            p27:FollowShores()
            p27:StepPortalHum()
        end)

        local NightCreeks = p27:GetSound("NightCreeks")

        if NightCreeks then
            p27:Drive(NightCreeks, function() -- line: 375
                -- upvalues: p27 (copy)
                return p27.DayNight and p27.DayNight.NightAlpha or 0
            end)
        end

        local Rain = p27:GetSound("Rain")

        if Rain then
            p27:Drive(Rain, function() -- line: 382
                -- upvalues: p27 (copy), t1 (copy)
                if p27:StormActive() and not t1.WeatherHeld and p27:RainOwnsAmbience() then
                    return 1
                end

                return 0
            end, 3)
        end

        p27:StartAir()
    end
end

return t1
