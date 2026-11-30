-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {
    Active = {},
    WorldConnections = {}
}

t1.RestOf = setmetatable({}, {
    __mode = "k"
})

local function isNpc(p1) -- line: 47
    return p1:IsA("Model") and (p1:GetAttribute("IdleAnimation") ~= nil or p1:GetAttribute("HeadTrackDistance") ~= nil)
end

function t1.StartIdle(_, p3) -- line: 52
    local IdleAnimation = p3.Model:GetAttribute("IdleAnimation")
    local Humanoid = p3.Model:FindFirstChildOfClass("Humanoid")

    if type(IdleAnimation) == "string" and Humanoid then
        local Animator = Humanoid:FindFirstChildOfClass("Animator")
        local Animator2 = Animator

        if not Animator then
            local Animator = Instance.new("Animator")

            Animator2 = Animator
            Animator.Parent = Humanoid
        end

        local Animation = Instance.new("Animation")

        Animation.AnimationId = IdleAnimation

        local function v1() -- line: 65
            -- upvalues: Animator2 (ref), Animation (copy)
            return Animator2:LoadAnimation(Animation)
        end

        local ok, result = pcall(v1)

        if ok then
            result:Play()
            p3.Animation = Animation
            p3.Track = result

            return
        end

        Animation:Destroy()
    end
end

function t1.StartHeadTracking(p4, p5) -- line: 77
    local HeadTrackDistance = p5.Model:GetAttribute("HeadTrackDistance")
    local Head = p5.Model:FindFirstChild("Head")
    local HumanoidRootPart = p5.Model:FindFirstChild("HumanoidRootPart")
    local Neck = Head and Head:FindFirstChild("Neck")

    if type(HeadTrackDistance) ~= "number"
        or not Head
        or not Head:IsA("BasePart")
        or not HumanoidRootPart
        or not HumanoidRootPart:IsA("BasePart")
        or not Neck
        or not Neck:IsA("Motor6D") then
        return
    end

    local v2 = p4.RestOf[Neck]

    if not v2 then
        v2 = CFrame.new(Neck.C0.Position)
        p4.RestOf[Neck] = v2
    end

    p5.Head = Head
    p5.Root = HumanoidRootPart
    p5.Neck = Neck
    p5.Rest = v2

    local ProximityPrompt = Instance.new("ProximityPrompt")

    ProximityPrompt.Name = "DistanceProximity"
    ProximityPrompt.RequiresLineOfSight = false
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.SysReq
    ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
    ProximityPrompt.MaxActivationDistance = HeadTrackDistance
    ProximityPrompt.Parent = HumanoidRootPart
    p5.Prompt = ProximityPrompt
    table.insert(p5.Connections, ProximityPrompt.PromptShown:Connect(function() -- line: 108
        -- upvalues: p4 (copy), p5 (copy)
        p5.Tracking = true
        p5.Moving = true
        p4:Wake()
    end))
    table.insert(p5.Connections, ProximityPrompt.PromptHidden:Connect(function() -- line: 113
        -- upvalues: p4 (copy), p5 (copy)
        p5.Tracking = false
        p5.Moving = true
        p4:Wake()
    end))
end

function t1.Start(p6, p7) -- line: 120
    if p6.Active[p7] then
        return
    end

    local t4 = {
        Tracking = false,
        Moving = false,
        Model = p7,
        Connections = {}
    }

    p6.Active[p7] = t4
    p6:StartIdle(t4)
    p6:StartHeadTracking(t4)
end

function t1.Stop(p8, p9) -- line: 130
    local v5 = p8.Active[p9]

    if not v5 then
        return
    end

    p8.Active[p9] = nil

    for _, v6 in ipairs(v5.Connections) do
        v6:Disconnect()
    end

    if v5.Prompt then
        v5.Prompt:Destroy()
    end

    if v5.Track then
        v5.Track:Stop(0)
        v5.Track:Destroy()
    end

    if v5.Animation then
        v5.Animation:Destroy()
    end

    if v5.Neck and v5.Rest then
        v5.Neck.C0 = v5.Rest
    end
end

function t1.Step(p10, p11) -- line: 155
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Head = Character and Character:FindFirstChild("Head")
    local v7 = false

    for _, v8 in pairs(p10.Active) do
        if v8.Moving then
            local Neck, Rest = v8.Neck, v8.Rest
            local v9 = v8.LookUntil ~= nil and os.clock() < v8.LookUntil
            local v10

            if v9 then
                v10 = v8.Look
            else
                v8.Look = nil
                v8.LookUntil = nil

                if v8.Tracking and Head and Head:IsA("BasePart") then
                    v10 = Head.Position
                end
            end

            local v12
            local v11 = Rest

            if v10 then
                v12 = if v9 then p10.Config.PolishConfig.W06.TurnSpeed else 5

                local v13 = v10 - v8.Head.Position

                if v13.Magnitude > 0.001 then
                    local Unit = (v8.Root.CFrame.Rotation:Inverse() * v13.Unit).Unit

                    if (Vector3.new(0, 0, -1)):Dot(Unit) > 0.2 then
                        v11 = Rest * CFrame.lookAt(Vector3.new(0, 0, 0), Unit)
                    end
                end
            else
                v12 = 12
            end

            Neck.C0 = Neck.C0:Lerp(v11, (math.min(1, v12 * p11)))

            if v8.Tracking or v9 then
                v7 = true
            elseif Neck.C0.Position:FuzzyEq(Rest.Position) and Neck.C0.LookVector:FuzzyEq(Rest.LookVector, 0.001) then
                Neck.C0 = Rest
                v8.Moving = false
            else
                v7 = true
            end
        end
    end

    if not v7 then
        p10:Sleep()
    end
end

function t1.LookAt(p12, p13, p14, p15) -- line: 201
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local v15 = os.clock() + p14
    local v16 = false

    for _, v17 in pairs(p12.Active) do
        if v17.Neck and v17.Head and (v17.Head.Position - HumanoidRootPart.Position).Magnitude <= p15 then
            v17.Look = p13
            v17.LookUntil = v15
            v16 = true
            v17.Moving = true
        end
    end

    if v16 then
        p12:Wake()
    end
end

function t1.Wake(p16) -- line: 222
    -- upvalues: RunService (copy)
    if not p16.StepConnection then
        p16.StepConnection = RunService.Heartbeat:Connect(function(p17) -- line: 226
            -- upvalues: p16 (copy)
            p16:Step(p17)
        end)
    end
end

function t1.Sleep(p18) -- line: 231
    if p18.StepConnection then
        p18.StepConnection:Disconnect()
        p18.StepConnection = nil
    end
end

function t1.Attach(p19, p20) -- line: 238
    for _, v18 in ipairs(p19.WorldConnections) do
        v18:Disconnect()
    end

    p19.WorldConnections = {}

    for v19 in pairs(p19.Active) do
        if not v19:IsDescendantOf(p20) then
            p19:Stop(v19)
        end
    end

    table.insert(p19.WorldConnections, p20.DescendantAdded:Connect(function(p21) -- line: 251
        -- upvalues: p19 (copy)
        local Model = p21:IsA("Model") and (p21:GetAttribute("IdleAnimation") ~= nil or p21:GetAttribute("HeadTrackDistance") ~= nil)

        if Model then
            p19:Start(p21)
        end
    end))
    table.insert(p19.WorldConnections, p20.DescendantRemoving:Connect(function(p22) -- line: 256
        -- upvalues: p19 (copy)
        if p19.Active[p22] then
            p19:Stop(p22)
        end
    end))

    for _, descendant in ipairs(p20:GetDescendants()) do
        local Model = descendant:IsA("Model") and (descendant:GetAttribute("IdleAnimation") ~= nil or descendant:GetAttribute("HeadTrackDistance") ~= nil)

        if Model then
            p19:Start(descendant)
        end
    end
end

function t1.Init(p23) -- line: 269
    p23.Controllers.Map:OnWorldReady(function(p24) -- line: 270
        -- upvalues: p23 (copy)
        p23:Attach(p24)
    end)
end

return t1
