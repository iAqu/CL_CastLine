-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RodBodyVFX = require(ReplicatedStorage.Shared.Modules.VFX.RodBodyVFX)
local RodThrowVFX = require(ReplicatedStorage.Shared.Modules.VFX.RodThrowVFX)
local SkinStatsDisplay = require(ReplicatedStorage.Shared.Modules.Views.SkinStatsDisplay)
local SkinOfferConfig = require(ReplicatedStorage.Shared.Config.SkinOfferConfig)
local t1 = {}

local function feetHeight(p1) -- line: 35
    local v1

    for _, v2 in ipairs({ "LeftFoot", "RightFoot" }) do
        local v3 = p1:FindFirstChild(v2)

        if v3 and v3:IsA("BasePart") then
            local v4 = v3.Position.Y - v3.Size.Y / 2

            v1 = if v1 then math.min(v1, v4) else v4
        end
    end

    return v1
end

function t1.new(p2, p3) -- line: 47
    -- upvalues: t1 (copy)
    local v5 = if type(p3) == "string" then {
        {
            Skin = p3
        }
    } else p3
    local t2 = {
        Index = 1,
        PromptConnection = false,
        ShownRig = false,
        Token = false,
        Clone = false,
        HiddenRig = false,
        RigParent = false,
        NewPulse = false,
        ModelName = p2,
        Skins = v5,
        SkinName = v5[1].Skin
    }

    for v6, v7 in pairs(t1) do
        if type(v7) == "function" and v6 ~= "new" then
            t2[v6] = v7
        end
    end

    return t2
end

function t1.AttachSkin(p4, p5) -- line: 73
    local function v8() -- line: 74
        -- upvalues: p4 (copy)
        return p4.Content.Item.Skin:GetInstance(p4.SkinName)
    end

    local ok, result = pcall(v8)

    if ok and result then
        local Handle = result:FindFirstChild("Handle")
        local RightHand = p5:FindFirstChild("RightHand")
        local RightGripAttachment = RightHand and RightHand:FindFirstChild("RightGripAttachment")

        if not Handle or not RightGripAttachment then
            warn(string.format("divine_statue_no_grip: %s", p4.ModelName))
            result:Destroy()
        else
            local Grip = result.Grip
            local Model = Instance.new("Model")

            Model.Name = "Skin"

            for _, child in ipairs(result:GetChildren()) do
                child.Parent = Model
            end

            result:Destroy()

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = false
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.Massless = true
                end
            end

            local Weld = Instance.new("Weld")

            Weld.Name = "RightGrip"
            Weld.Part0 = RightHand
            Weld.Part1 = Handle
            Weld.C0 = RightGripAttachment.CFrame
            Weld.C1 = Grip
            Weld.Parent = RightHand
            Model.Parent = p5
        end
    end
end

function t1.WaitForRig(p6, p7, p8) -- line: 115
    local v9 = os.clock() + 10
    local Rig

    while true do
        if p6.Token ~= p8 then
            return nil
        end

        Rig = p7:FindFirstChild("Rig")

        if Rig and Rig:IsA("Model") and Rig.PrimaryPart then
            break
        end

        if v9 <= os.clock() then
            warn(string.format("divine_statue_no_rig: %s", p6.ModelName))

            return nil
        end

        task.wait(0.25)
    end

    return Rig
end

function t1.FetchAvatar(p9, p10) -- line: 131
    for i = 1, 3 do
        if p9.Token ~= p10 then
            return nil
        end

        local AvatarModel = p9.Controllers.Cutscene:GetAvatarModel(true)

        if AvatarModel then
            return AvatarModel
        end

        if i < 3 then
            task.wait(3)
        end
    end

    warn(string.format("divine_statue_avatar_unavailable: %s keeps its rig", p9.ModelName))

    return nil
end

function t1.BuildAvatar(_, p12, p13, p14) -- line: 150
    -- upvalues: feetHeight (copy)
    local Humanoid = p12:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

        if not Humanoid:FindFirstChildOfClass("Animator") then
            Instance.new("Animator").Parent = Humanoid
        end
    end

    local HumanoidRootPart = p12:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        HumanoidRootPart.Anchored = true
    end

    p12:PivotTo(p14)

    local v10 = feetHeight(p12)
    local v11 = feetHeight(p13)

    if v10 and v11 then
        p12:PivotTo(p12:GetPivot() + Vector3.new(0, v11 - v10 + 0, 0))
    end

    for _, descendant in ipairs(p12:GetDescendants()) do
        if descendant:IsA("Animation") or descendant:IsA("BaseScript") then
            descendant:Destroy()
        end
    end

    local HoldAnimation = p13:FindFirstChild("HoldAnimation")

    if HoldAnimation then
        HoldAnimation:Clone().Parent = p12
    end

    local IdleAnimation = p13:FindFirstChild("IdleAnimation")

    if IdleAnimation then
        IdleAnimation:Clone().Parent = p12
    end
end

function t1.Start(p15, p16) -- line: 185
    p15:Stop()

    local t3 = {}

    p15.Token = t3

    local Interactable = p16:FindFirstChild("Interactable")
    local v13 = Interactable and Interactable:FindFirstChild(p15.ModelName, true)

    if not v13 then
        return
    end

    task.spawn(function() -- line: 196
        -- upvalues: p15 (copy), t3 (copy), v13 (copy)
        local v14 = p15:WaitForRig(v13, t3)

        if not v14 or p15.Token ~= t3 then
            return
        end

        p15.ShownRig = v14
        p15:SafeDress(v14, false)
        task.wait(2)

        if p15.Token == t3 then
            local v15 = p15:FetchAvatar(t3)

            if v15 then
                if p15.Token == t3 and v14.Parent and v14.PrimaryPart then
                    p15:BuildAvatar(v15, v14, v14.PrimaryPart.CFrame)
                    p15.HiddenRig = v14
                    p15.RigParent = v13
                    v14.Parent = nil
                    v15.Name = p15.ModelName .. "Avatar"
                    v15.Parent = v13
                    p15.Clone = v15
                    p15:SafeDress(v15, true)
                    v15:AddTag("LoopedAnimation")
                else
                    v15:Destroy()
                end
            end
        end
    end)
    p15:ShowStats(v13)
    p15:PulseNew(v13)

    if not (#p15.Skins > 1) then
        return
    end

    p15:BindViewPrompt(v13)
    p15:ShowDisplayed(v13)
    task.spawn(function() -- line: 241
        -- upvalues: p15 (copy), t3 (copy), v13 (copy)
        p15:Cycle(v13, t3)
    end)
end

function t1.ShowStats(p17, p18) -- line: 249
    -- upvalues: SkinStatsDisplay (copy)
    local NameAttachment = p18:FindFirstChild("NameAttachment")
    local SkinStats = NameAttachment and NameAttachment:FindFirstChild("SkinStats")
    local Rows = SkinStats and SkinStats:FindFirstChild("Rows")

    if Rows then
        SkinStatsDisplay.Fill(Rows, p17.SkinName)
    elseif #p17.Skins == 1 then
        warn(string.format("divine_statue_no_stats: %s", p17.ModelName))
    end
end

function t1.Cycle(p19, p20, p21) -- line: 263
    local v16 = os.clock() + 8

    while true do
        if p19.Token == p21 then
            task.wait(1)

            if p19.Token ~= p21 then
                break
            end

            local v17 = v16

            if v16 <= os.clock() then
                v17 = v16 + 8
                p19.Index = p19.Index % #p19.Skins + 1
                p19.SkinName = p19.Skins[p19.Index].Skin
                p19:SwapHeldSkin()
            end

            local function v18() -- line: 277
                -- upvalues: p19 (copy), p20 (copy)
                p19:ShowDisplayed(p20)
            end

            local ok, result = pcall(v18)

            if not ok then
                warn(string.format("divine_statue_display_failed: %s %s", p19.ModelName, (tostring(result))))
            end

            v16 = v17
            continue
        end

        return
    end
end

function t1.Dress(p22, p23, p24) -- line: 289
    -- upvalues: RodBodyVFX (copy), RodThrowVFX (copy)
    local Skin = p23:FindFirstChild("Skin")

    if Skin and Skin:IsA("Model") then
        Skin:Destroy()
    end

    local RightHand = p23:FindFirstChild("RightHand")
    local RightGrip = RightHand and RightHand:FindFirstChild("RightGrip")

    if RightGrip then
        RightGrip:Destroy()
    end

    p22:AttachSkin(p23)
    RodBodyVFX.Apply(p23, p22.SkinName)

    if p24 then
        RodThrowVFX.Play(p23, p22.SkinName)
    end
end

function t1.SafeDress(p25, p26, p27) -- line: 307
    local function v19() -- line: 308
        -- upvalues: p25 (copy), p26 (copy), p27 (copy)
        p25:Dress(p26, p27)
    end

    local ok, result = pcall(v19)

    if not ok then
        warn(string.format("divine_statue_dress_failed: %s %s %s", p25.ModelName, p25.SkinName, (tostring(result))))
    end
end

function t1.SwapHeldSkin(p28) -- line: 317
    local Clone = p28.Clone or p28.ShownRig and p28.ShownRig.Parent and p28.ShownRig

    if Clone then
        p28:SafeDress(Clone, true)
    end
end

function t1.ShowDisplayed(p29, p30) -- line: 325
    -- upvalues: SkinOfferConfig (copy)
    local NameAttachment = p30:FindFirstChild("NameAttachment")
    local BillboardGui = NameAttachment and NameAttachment:FindFirstChild("BillboardGui")

    if not BillboardGui then
        return
    end

    local v20 = p29.Skins[p29.Index]
    local SkinName = BillboardGui:FindFirstChild("SkinName")

    if SkinName and SkinName:IsA("TextLabel") then
        local Items = p29.Content.Item.Skin.Items
        local v21 = Items and Items[v20.Skin]

        SkinName.Text = v21 and v21.UIName or v20.Skin

        local UIGradient = SkinName:FindFirstChildOfClass("UIGradient")
        local v22 = v20.Gradient or SkinOfferConfig.Gradients[v20.Skin]

        if UIGradient and v22 then
            UIGradient.Color = v22
        end
    end

    local Stock = BillboardGui:FindFirstChild("Stock")
    local Offers = p29.Controllers.Offers
    local v23 = Offers and Offers.Stock

    if Stock and Stock:IsA("TextLabel") and v23 and v23.Current then
        local v24 = v23:ProductToItem(v20.Skin)

        if v24 then
            local v25, v26 = v23:TextFor(v24)

            Stock.Text = v25
            Stock.TextColor3 = v26
        end
    end
end

function t1.BindViewPrompt(p31, p32) -- line: 357
    local v27 = p32:FindFirstChildWhichIsA("ProximityPrompt", true)

    if v27 then
        v27.ActionText = "View"
        p31.Modules.Interaction.Proximity.Register(v27)
        p31.PromptConnection = v27.Triggered:Connect(function() -- line: 365
            -- upvalues: p31 (copy)
            local SkinInterface = p31.UI:Get("SkinInterface")

            if SkinInterface and not SkinInterface:IsOpened() then
                SkinInterface:Open({
                    data = {
                        Skin = p31.SkinName
                    }
                })
            end
        end)

        return
    end

    warn(string.format("divine_statue_no_prompt: %s", p31.ModelName))
end

function t1.PulseNew(p33, p34) -- line: 373
    -- upvalues: TweenService (copy)
    local NameAttachment = p34:FindFirstChild("NameAttachment")
    local BillboardGui = NameAttachment and NameAttachment:FindFirstChild("BillboardGui")
    local New = BillboardGui and BillboardGui:FindFirstChild("New")

    if New and New:IsA("GuiObject") then
        local __Pulse = New:FindFirstChild("__Pulse")

        if not __Pulse then
            __Pulse = Instance.new("UIScale")
            __Pulse.Name = "__Pulse"
            __Pulse.Parent = New
        end

        __Pulse.Scale = 1
        p33.NewPulse = TweenService:Create(__Pulse, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Scale = 1.15
        })
        p33.NewPulse:Play()
    end
end

function t1.Stop(p35) -- line: 395
    p35.Token = {}

    if p35.NewPulse then
        p35.NewPulse:Cancel()
        p35.NewPulse.Instance.Scale = 1
        p35.NewPulse = false
    end

    if p35.PromptConnection then
        p35.PromptConnection:Disconnect()
        p35.PromptConnection = false
    end

    if p35.Clone then
        p35.Clone:Destroy()
        p35.Clone = false
    end

    if p35.HiddenRig then
        p35.HiddenRig.Parent = p35.RigParent
        p35.HiddenRig = false
        p35.RigParent = false
    end
end

return t1
