-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local v5 = Color3.fromRGB(130, 220, 90)
local v6 = Color3.fromRGB(150, 255, 120)
local t1 = {
    World = "World_5_Jungle",
    Parent = "World 5",
    Entrance = "JungleEntrance",
    Title = "VERDANT JUNGLE"
}
local Keys = require(script:WaitForChild("Keys"))

setmetatable(Keys, {
    __index = t1
})

local v7 = require(script.Parent:WaitForChild("SlotHall")).new({
    Config = "JungleConfig",
    Event = "Jungle",
    Room = "Heart",
    Frame = "Arch",
    RodModel = "EmberbloomDisplay",
    Owner = t1,
    Colour = Color3.fromRGB(120, 235, 95),
    RevealColour = Color3.fromRGB(190, 255, 150),
    HologramColour = Color3.fromRGB(80, 170, 110),
    Gate = function(p1) -- Gate | line: 39
        -- upvalues: Keys (copy)
        return Keys:Ready(p1)
    end
})

Keys.Hall = v7

function t1.Template(p2) -- line: 45
    -- upvalues: t1 (copy)
    return p2.Modules.World.WorldFolder.ForKey(t1.World)
end

function t1.Bounds(p3) -- line: 49
    if p3.Box then
        return p3.Box
    end

    local v8 = p3:Template()

    if not v8 then
        return nil
    end

    local v9 = Vector3.new(1e999, 1e999, 1e999)
    local v10 = -Vector3.new(1e999, 1e999, 1e999)

    for _, descendant in ipairs(v8:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local CFrame = descendant.CFrame
            local v11 = descendant.Size / 2
            local v21 = Vector3.new(math.abs(CFrame.RightVector.X) * v11.X + math.abs(CFrame.UpVector.X) * v11.Y + math.abs(CFrame.LookVector.X) * v11.Z, math.abs(CFrame.RightVector.Y) * v11.X + math.abs(CFrame.UpVector.Y) * v11.Y + math.abs(CFrame.LookVector.Y) * v11.Z, math.abs(CFrame.RightVector.Z) * v11.X + math.abs(CFrame.UpVector.Z) * v11.Y + math.abs(CFrame.LookVector.Z) * v11.Z)

            v9 = v9:Min(CFrame.Position - v21)
            v10 = v10:Max(CFrame.Position + v21)
        end
    end

    if v9.X > v10.X then
        return nil
    end

    p3.Box = {
        Min = v9,
        Max = v10
    }

    return p3.Box
end

function t1.Contains(p4, p5) -- line: 78
    local v22 = p4:Bounds()

    if not v22 then
        return false
    end

    if p5.X >= v22.Min.X and p5.X <= v22.Max.X and p5.Y >= v22.Min.Y and p5.Y <= v22.Max.Y and p5.Z >= v22.Min.Z then
        return p5.Z <= v22.Max.Z
    end

    return false
end

function t1.Progress(p6) -- line: 88
    local v23 = p6.PlayerData:Get()
    local v24, v25

    if v23 then
        if type(v23.Jungle) == "table" then
            local Jungle = v23.Jungle

            if Jungle then
                v24 = Jungle
                v25 = true
            else
                v25 = false
            end
        else
            v25 = false
        end
    else
        v25 = false
    end

    if not v25 then
        v24 = {}
    end

    return v24
end

function t1.Notify(p7, p8, p9) -- line: 93
    p7.Utils.Messaging.Notification({
        Duration = 3,
        Text = p8,
        Style = p9
    })
end

function t1.Sound(p10, p11) -- line: 97
    local function v26() -- line: 98
        -- upvalues: p10 (copy), p11 (copy)
        p10.Modules.Sound.Play(p11)
    end

    local ok, result = pcall(v26)

    if not ok then
        warn(string.format("jungle_sound_failed: %s %s", p11, (tostring(result))))
    end
end

function t1.ExitFrame(_) -- line: 106
    -- upvalues: Players (copy)
    local HUD = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local ExitButton = Header and Header:FindFirstChild("ExitButton")

    if ExitButton and ExitButton:IsA("Frame") then
        return ExitButton
    end

    warn("jungle_exit_button_missing: HUD.Header.ExitButton")

    return nil
end

function t1.ShowExit(p13) -- line: 117
    -- upvalues: TweenService (copy), v1 (copy), t1 (copy)
    p13:HideExit()

    local v27 = p13:ExitFrame()
    local v28, v29

    if v27 then
        v28 = v27:FindFirstChild("Exit")

        if v28 and v28:IsA("GuiButton") then
            local Title = v27:FindFirstChild("Title")

            if Title and Title:IsA("TextLabel") then
                Title.Text = t1.Title
            end

            v29 = false
        else
            v29 = true
        end
    else
        v28 = v27
        v29 = true
    end

    if v29 then
        return
    end

    v27.Visible = true
    p13.ExitConnection = v28.Activated:Connect(function() -- line: 129
        -- upvalues: p13 (copy)
        p13:Leave()
    end)

    local UIScale = v27:FindFirstChildOfClass("UIScale")

    if UIScale then
        UIScale.Scale = 0
        TweenService:Create(UIScale, v1, {
            Scale = 1
        }):Play()
    end
end

function t1.HideExit(p14) -- line: 139
    -- upvalues: Players (copy)
    if p14.ExitConnection then
        p14.ExitConnection:Disconnect()
        p14.ExitConnection = nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local v30 = PlayerGui and PlayerGui:FindFirstChild("HUD")

    v30 = v30 and v30:FindFirstChild("Header") and v30.Header:FindFirstChild("ExitButton")

    if v30 then
        v30.Visible = false
    end
end

function t1.Travel(p15, p16) -- line: 152
    if p15.Busy then
        return
    end

    p15:HookRefusal()
    p15.Busy = true
    p15:HideExit()
    p15.Controllers.Cutscene:Play(p16)
    p15.Events.Client("Teleport"):Fire(true, p16)
end

function t1.HookRefusal(p17) -- line: 163
    -- upvalues: t1 (copy)
    if p17.RefusalHooked then
        return
    end

    p17.RefusalHooked = true
    p17.Events.Client("Teleport"):Connect(function(p18) -- line: 168
        -- upvalues: p17 (copy), t1 (copy)
        if type(p18) ~= "table" or p18.Success or p18.World ~= t1.World then
            return
        end

        p17.Controllers.Cutscene:Travel(t1.Parent)
        p17.Busy = false
    end)
end

function t1.Leave(p19) -- line: 177
    -- upvalues: t1 (copy)
    p19:Travel(t1.Parent)
end

function t1.BindEntrance(p20) -- line: 181
    -- upvalues: Players (copy), t1 (copy)
    local v31 = p20.WorldModel:FindFirstChild(t1.Entrance, true)

    if not (v31 and v31:IsA("BasePart")) then
        return
    end

    table.insert(p20.Connections, v31.Touched:Connect(function(p21) -- line: 186
        -- upvalues: p20 (copy), Players (copy), t1 (copy)
        local Character = Players.LocalPlayer.Character

        if not p20.Busy and Character and p21:IsDescendantOf(Character) then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid and not (Humanoid.Health <= 0) and p20:Progress().KeyInserted then
                p20:Travel(t1.World)
            end
        end
    end))
end

function t1.SetLighting(p22, p23) -- line: 199
    local LightingDirector = rawget(p22.Controllers.Map, "LightingDirector")

    if LightingDirector then
        local Lighting = p22.Config.JungleConfig.Lighting

        if p23 then
            LightingDirector:Set(Lighting.Layer, Lighting.Priority, Lighting.Grade, Lighting.Fade)
        else
            LightingDirector:Clear(Lighting.Layer, Lighting.Fade)
        end
    end
end

function t1.Thunder(p24) -- line: 212
    local MutationEvent = rawget(p24.Controllers.Map, "MutationEvent")

    return MutationEvent and rawget(MutationEvent, "Thunder")
end

function t1.StrikePoint(p25) -- line: 217
    -- upvalues: Players (copy)
    local v33 = p25:Bounds()

    if v33 then
        local Storm = p25.Config.JungleConfig.Storm
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v34 = RaycastParams.new()

        v34.FilterType = Enum.RaycastFilterType.Include
        v34.FilterDescendantsInstances = { p25.WorldModel }

        local v35 = v33.Max.Y + Storm.DeckLift

        for _ = 1, 8 do
            local v36 = v33.Min.X + math.random() * (v33.Max.X - v33.Min.X)
            local v37 = v33.Min.Z + math.random() * (v33.Max.Z - v33.Min.Z)

            if not (HumanoidRootPart and Vector2.new(v36 - HumanoidRootPart.Position.X, v37 - HumanoidRootPart.Position.Z).Magnitude < Storm.StrikeClear) then
                local v40 = workspace:Raycast(Vector3.new(v36, v35, v37), Vector3.new(0, v33.Min.Y - v35, 0), v34)

                if v40 and v40.Instance.Transparency < 0.95 then
                    return v40.Position
                end
            end
        end
    end

    return nil
end

function t1.Strike(p26) -- line: 243
    local v41 = p26:Thunder()
    local v42 = p26:StrikePoint()

    if v41 and v42 and p26.StrikeTemplate then
        local clone = p26.StrikeTemplate:Clone()

        clone.Position = v42 + Vector3.new(0, 1.2, 0)
        clone.Parent = workspace
        v41:ForgetFinished()
        v41:EmitStrike(clone)
        v41:PlayBoltSound(clone, v42)
        v41:Flash()
        task.delay(2, function() -- line: 256
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end
end

function t1.StartStorm(p27) -- line: 261
    local Map = p27.Controllers.Map
    local MutationEvent = rawget(Map, "MutationEvent")

    if MutationEvent then
        MutationEvent:SetWorldAtmosphere(p27.Config.JungleConfig.Lighting.Atmosphere)

        if not MutationEvent:WantsLight() then
            local Storm = p27.Config.JungleConfig.Storm
            local MutationEvents = p27.Modules.World.PrefabFolder.Get("MutationEvents")
            local Rain = MutationEvents and MutationEvents:FindFirstChild("Rain")
            local Thunder2 = MutationEvents and MutationEvents:FindFirstChild("Thunder")
            local RainingParticles = Rain and Rain:FindFirstChild("RainingParticles")
            local ThunderStrike = Thunder2 and Thunder2:FindFirstChild("ThunderStrike")
            local v44 = p27:Bounds()

            if RainingParticles and ThunderStrike and v44 then
                local Model = Instance.new("Model")

                Model.Name = "JungleStorm_Client"

                local clone = RainingParticles:Clone()
                local v45 = (v44.Min + v44.Max) / 2

                clone.Size = Vector3.new(v44.Max.X - v44.Min.X, clone.Size.Y, v44.Max.Z - v44.Min.Z)
                clone.CFrame = CFrame.new(v45.X, v44.Max.Y + Storm.DeckLift, v45.Z)
                clone.Parent = Model

                local EventPerformanceManager = rawget(Map, "EventPerformanceManager")
                local v48 = if EventPerformanceManager then MutationEvent:SplitWideEmitters(Model, EventPerformanceManager:TileTarget()) else nil

                Model.Parent = workspace

                if EventPerformanceManager then
                    EventPerformanceManager:Apply(Model, v48, false)
                end

                p27.StormModel = Model
                p27.StrikeTemplate = ThunderStrike:Clone()
                p27.StrikeTemplate.Anchored = true
                p27.StormThread = task.spawn(function() -- line: 301
                    -- upvalues: p27 (copy), Storm (copy)
                    while true do
                        task.wait(math.random(Storm.StrikeGap.Min, Storm.StrikeGap.Max))
                        p27:Strike()
                    end
                end)
            else
                warn(string.format("jungle_storm_missing: %s.%s or %s.%s", "Rain", "RainingParticles", "Thunder", "ThunderStrike"))
            end
        end
    end
end

function t1.StopStorm(p28) -- line: 309
    if p28.StormThread then
        task.cancel(p28.StormThread)
        p28.StormThread = nil
    end

    if p28.StormModel then
        p28.StormModel:Destroy()
        p28.StormModel = nil
    end

    if p28.StrikeTemplate then
        p28.StrikeTemplate:Destroy()
        p28.StrikeTemplate = nil
    end

    local v49 = p28:Thunder()

    if v49 and v49.FlashEffect then
        local v50 = table.find(v49.Instances, v49.FlashEffect)

        if v50 then
            table.remove(v49.Instances, v50)
        end

        v49.FlashEffect:Destroy()
        v49.FlashEffect = nil
    end

    local MutationEvent = rawget(p28.Controllers.Map, "MutationEvent")

    if MutationEvent then
        MutationEvent:SetWorldAtmosphere(nil)
    end
end

function t1.Burst(_, p30) -- line: 337
    -- upvalues: v6 (copy)
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Position = p30
    Part.Parent = workspace

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Rate = 0
    ParticleEmitter.Color = ColorSequence.new(v6)
    ParticleEmitter.LightEmission = 0.6
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.1)
    ParticleEmitter.Speed = NumberRange.new(4, 8)
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
    ParticleEmitter.Acceleration = Vector3.new(0, 3, 0)
    ParticleEmitter.Drag = 3
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(28)
    task.delay(2, function() -- line: 361
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
end

function t1.ButtonParts(p31, p32) -- line: 366
    local v51 = p31.WorldModel:FindFirstChild(p31.Config.JungleConfig.ButtonKey(p32), true)

    if not (v51 and v51:IsA("Model")) then
        return nil, nil, nil
    end

    local Cap = v51:FindFirstChild("Cap")
    local Glow = v51:FindFirstChild("Glow")

    if Cap and Cap:IsA("BasePart") and Glow and Glow:IsA("BasePart") then
        p31.CapRest[Cap] = p31.CapRest[Cap] or {
            CFrame = Cap.CFrame,
            Color = Cap.Color
        }

        return v51, Cap, Glow
    end

    return nil, nil, nil
end

function t1.ShowButton(p33, p34, p35, p36) -- line: 380
    -- upvalues: TweenService (copy), v2 (copy), v3 (copy), v5 (copy)
    local v52, v53, v54 = p33:ButtonParts(p34)

    if not (v52 and v53 and v54) then
        return
    end

    local v55 = p33.CapRest[v53]
    local t4 = {}

    if p35 then
        t4.CFrame = v55.CFrame - Vector3.new(0, 0.4, 0)
        t4.Color = v5
    else
        t4.CFrame = v55.CFrame
        t4.Color = v55.Color
    end

    local t5 = {
        Transparency = p35 and 0.25 or 1
    }
    local Hint = v53:FindFirstChild("Hint")

    if Hint and Hint:IsA("ParticleEmitter") then
        Hint.Enabled = not p35
    end

    if p36 then
        TweenService:Create(v53, v2, t4):Play()
        TweenService:Create(v54, v3, t5):Play()
        p33:Burst(v53.Position + Vector3.new(0, 0.6, 0))
    else
        v53.CFrame = t4.CFrame
        v53.Color = t4.Color
        v54.Transparency = t5.Transparency
    end

    local v56 = p33.ButtonPrompts[p34]

    if p35 then
        if v56 then
            v56.Clear()
            p33.ButtonPrompts[p34] = nil
        end
    elseif not v56 then
        p33.ButtonPrompts[p34] = p33.Modules.Interaction.Proximity.Create(function() -- line: 412
            -- upvalues: p33 (copy), p34 (copy)
            p33.Events.Client("Jungle"):Fire(true, "PressButton", p34)
        end, {
            Name = "ButtonPrompt",
            ActionText = "Press",
            ObjectText = "",
            HoldDuration = 0.2,
            MaxActivationDistance = 8,
            RequiresLineOfSight = false,
            Parent = v53,
            HighlightParent = v52
        })
    end
end

function t1.Leaves(p37) -- line: 427
    local v57 = p37.WorldModel:FindFirstChild("GreatDoor", true)
    local LeafL = v57 and v57:FindFirstChild("LeafL")
    local LeafR = v57 and v57:FindFirstChild("LeafR")

    if LeafL and LeafL:IsA("Model") and LeafR and LeafR:IsA("Model") then
        p37.DoorShut[LeafL] = p37.DoorShut[LeafL] or LeafL:GetPivot()
        p37.DoorShut[LeafR] = p37.DoorShut[LeafR] or LeafR:GetPivot()

        return {
            {
                Side = -1,
                Model = LeafL
            },
            {
                Side = 1,
                Model = LeafR
            }
        }
    end

    return nil
end

function t1.SetDoor(p38, p39) -- line: 439
    local v59 = p38:Leaves()

    if not v59 then
        return
    end

    local v60 = math.rad(p38.Config.JungleConfig.DoorSwing) * p39

    for _, v61 in ipairs(v59) do
        v61.Model:PivotTo(p38.DoorShut[v61.Model] * CFrame.Angles(0, v61.Side * v60, 0))
    end
end

function t1.OpenDoor(p40) -- line: 450
    -- upvalues: TweenService (copy), v4 (copy)
    if p40.DoorTween then
        return
    end

    local NumberValue = Instance.new("NumberValue")

    NumberValue.Changed:Connect(function(p41) -- line: 455
        -- upvalues: p40 (copy)
        p40:SetDoor(p41)
    end)

    local tween = TweenService:Create(NumberValue, v4, {
        Value = 1
    })

    p40.DoorTween = tween
    tween.Completed:Once(function() -- line: 460
        -- upvalues: p40 (copy), NumberValue (copy), tween (copy)
        NumberValue:Destroy()

        if p40.DoorTween == tween then
            p40.DoorTween = nil
        end
    end)
    tween:Play()
end

function t1.BindDoorPrompt(p42) -- line: 469
    local v62 = p42.WorldModel:FindFirstChild("GreatDoor", true)
    local DoorPrompt = v62 and v62:FindFirstChild("DoorPrompt")
    local Prompt = DoorPrompt and DoorPrompt:FindFirstChild("Prompt")

    if Prompt then
        p42.DoorPrompt = p42.Modules.Interaction.Proximity.Create(function() -- line: 476
            -- upvalues: p42 (copy)
            local JungleConfig = p42.Config.JungleConfig

            p42:Notify(string.format(JungleConfig.Text.DoorLocked, JungleConfig.Count(p42:Progress().Buttons), JungleConfig.Buttons), "Error")
            p42:Sound("Error")
        end, {
            Name = "DoorPrompt",
            ActionText = "Open",
            ObjectText = "Great Door",
            HoldDuration = 0.3,
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            Parent = Prompt,
            HighlightParent = v62
        })
    end
end

function t1.ClearDoorPrompt(p43) -- line: 492
    if p43.DoorPrompt then
        p43.DoorPrompt.Clear()
        p43.DoorPrompt = nil
    end
end

function t1.RenderButtons(p44, p45) -- line: 499
    local JungleConfig = p44.Config.JungleConfig
    local Buttons = p44:Progress().Buttons
    local Buttons2 = JungleConfig.Buttons
    local v63 = false

    for i = 1, Buttons2 do
        local v64 = JungleConfig.Pressed(Buttons, i)

        if p44.ShownButtons[i] ~= v64 then
            local v65 = p45 and v64 and p44.ShownButtons[i] == false

            p44.ShownButtons[i] = v64
            p44:ShowButton(i, v64, v65)
            v63 = v63 or v65
        end
    end

    local v66 = JungleConfig.AllPressed(Buttons)

    if v63 then
        p44:Sound("Magical_Pop")

        if v66 then
            p44:Notify(JungleConfig.Text.DoorOpen, "Success")
        else
            p44:Notify(string.format(JungleConfig.Text.Pressed, JungleConfig.Count(Buttons), JungleConfig.Buttons), "Success")
        end
    end

    if p44.ShownOpen == v66 then
        return
    end

    local v67 = p45 and p44.ShownOpen == false

    p44.ShownOpen = v66

    if v66 then
        p44:ClearDoorPrompt()

        if v67 then
            p44:OpenDoor()
        else
            p44:SetDoor(1)
        end
    else
        p44:SetDoor(0)
        p44:BindDoorPrompt()
    end
end

function t1.HookOnce(p46) -- line: 540
    -- upvalues: Keys (copy)
    if p46.Hooked then
        return
    end

    p46.Hooked = true
    p46.PlayerData:OnUpdate("Jungle", function() -- line: 545
        -- upvalues: p46 (copy), Keys (copy)
        if p46.Started and p46.InJungle then
            p46:RenderButtons(true)
            Keys:Render(true)
        end
    end)
end

function t1.BindJungle(p47) -- line: 553
    -- upvalues: Keys (copy), v7 (copy)
    p47.InJungle = true
    p47.CapRest = p47.CapRest or {}
    p47.DoorShut = p47.DoorShut or {}
    p47.ButtonPrompts = {}
    p47.ShownButtons = {}
    p47.ShownOpen = nil
    p47:HookOnce()
    p47:RenderButtons(false)
    Keys:Bind(p47.WorldModel)
    v7:Bind(p47.WorldModel)
    p47:ShowExit()
    p47:SetLighting(true)
    p47:StartStorm()
end

function t1.UnbindJungle(p48) -- line: 569
    -- upvalues: Keys (copy), v7 (copy)
    if p48.InJungle then
        p48.InJungle = false

        for _, v68 in pairs(p48.ButtonPrompts) do
            v68.Clear()
        end

        p48.ButtonPrompts = {}
        p48:ClearDoorPrompt()

        if p48.DoorTween then
            p48.DoorTween:Cancel()
            p48.DoorTween = nil
        end

        Keys:Unbind()
        v7:Unbind()
        p48:SetLighting(false)
        p48:StopStorm()
    end
end

function t1.Start(p49, p50) -- line: 589
    -- upvalues: t1 (copy)
    if p49.Started and p49.WorldModel == p50 then
        return
    end

    p49:Stop()
    p49.Started = true
    p49.WorldModel = p50
    p49.Connections = {}

    if p50.Name == t1.World then
        p49:BindJungle()
    else
        p49:BindEntrance()
    end
end

function t1.Stop(p51) -- line: 605
    if p51.Started then
        p51.Started = false

        for _, v69 in ipairs(p51.Connections or {}) do
            v69:Disconnect()
        end

        p51.Connections = {}
        p51:HideExit()
        p51:UnbindJungle()
        p51.Busy = false
    end
end

return t1
