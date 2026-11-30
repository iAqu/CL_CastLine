-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local v1 = Color3.fromRGB(255, 200, 70)
local t1 = {
    Active = false,
    Display = false,
    Folder = false,
    Rod = false,
    Prompt = false,
    Idle = false,
    Thread = false,
    Connected = false
}

local function inert(p1) -- line: 23
    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanTouch = false
            descendant.CanQuery = false
        end
    end
end

local function upright(p2) -- line: 34
    local BoundingBox, BoundingBox2 = p2:GetBoundingBox()
    local v2 = BoundingBox:ToObjectSpace(p2:GetPivot())
    local identity = CFrame.identity

    if BoundingBox2.X >= BoundingBox2.Y and BoundingBox2.X >= BoundingBox2.Z then
        identity = CFrame.Angles(0, 0, 1.5707963267948966)
    elseif BoundingBox2.Z > BoundingBox2.Y then
        identity = CFrame.Angles(1.5707963267948966, 0, 0)
    end

    return identity, v2
end

function t1.Remote(p3) -- line: 46
    return p3.Events.Client("FangShrine")
end

function t1.ShrineConfig(p4) -- line: 50
    return p4.Config.FangShrineConfig
end

function t1.Price(p5) -- line: 54
    local v3 = p5.Content.Item.Rod:Get(p5:ShrineConfig().Rod, true)

    return v3 and v3.Price or 0
end

function t1.Owned(p6) -- line: 59
    local v4 = p6.PlayerData:Get()
    local v5 = v4 and v4.Rods

    if type(v5) == "table" then
        return v5[p6:ShrineConfig().Rod] ~= nil
    end

    return false
end

function t1.Notify(p7, p8, p9) -- line: 65
    p7.Utils.Messaging.Notification({
        Duration = 3,
        Text = p8,
        Style = p9,
        Sound = p9 == "Error" and "Error" or "Buy"
    })
end

function t1.ShowRod(p10) -- line: 69
    -- upvalues: RunService (copy), inert (copy), upright (copy)
    local Rod = p10:ShrineConfig().Rod

    local function v6() -- line: 71
        -- upvalues: p10 (copy), Rod (copy)
        return p10.Content.Item.Rod:GetInstance(Rod)
    end

    local ok, result = pcall(v6)

    if not ok or not result then
        warn(string.format("fang_shrine_no_rod: %s (%s)", Rod, (tostring(result))))
    else
        local Model = Instance.new("Model")

        Model.Name = "WildfangDisplay"

        for _, child in ipairs(result:GetChildren()) do
            child.Parent = Model
        end

        result:Destroy()

        if Model:FindFirstChildWhichIsA("BasePart", true) then
            inert(Model)

            local v7, v8 = upright(Model)
            local _, BoundingBox = Model:GetBoundingBox()
            local v9 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z) / 2
            local v11 = p10.Display.WorldPosition + Vector3.new(0, v9 + 0.8, 0)

            local function place() -- line: 93
                -- upvalues: Model (copy), v7 (copy), v8 (copy), v11 (copy)
                local elapsed = os.clock()

                Model:PivotTo(CFrame.new(v11 + Vector3.new(0, math.sin(elapsed * 1.6) * 0.3, 0)) * CFrame.Angles(0, elapsed * 0.6, 0) * v7 * v8)
            end

            place()
            Model.Parent = p10.Folder
            p10.Rod = Model
            p10.Idle = RunService.Heartbeat:Connect(place)
        else
            Model:Destroy()
        end
    end
end

function t1.MakePrompt(p11) -- line: 103
    -- upvalues: v1 (copy)
    local Rod = p11:ShrineConfig().Rod

    p11.Prompt = p11.Modules.Interaction.Proximity.Create(function() -- line: 105
        -- upvalues: p11 (copy)
        p11:Buy()
    end, {
        Name = "BuyRodPrompt",
        HoldDuration = 0.6,
        MaxActivationDistance = 12,
        ActionText = string.format("Buy <font color=\"%s\">$%s</font>", p11.Content.Colors:Color3ToHTML(v1), p11.Vendors.MoneyLib.HandleMillion(p11:Price())),
        ObjectText = Rod,
        Parent = p11.Display
    })
end

function t1.Refresh(p12) -- line: 117
    local v14 = p12.Prompt and p12.Prompt.Instance

    if v14 then
        p12.Modules.Interaction.Proximity.SetEnabled(v14, not p12:Owned())
    end
end

function t1.ExpectRodHype(p13, p14) -- line: 124
    if p13.Config.PolishConfig.P07.Enabled then
        local v15 = p13.UI and p13.UI:Get("Rods")
        local v16 = v15 and rawget(v15, "Hype")

        if v16 then
            v16:Expect(p14)
        end
    end
end

function t1.Buy(p15) -- line: 135
    if p15:Owned() then
        return
    end

    local v17 = p15:ShrineConfig()
    local v18 = p15.PlayerData:Get()
    local WorldGateConfig = p15.Config.WorldGateConfig
    local v19 = WorldGateConfig.Get(v17.World)

    if v19 and not WorldGateConfig.Unlocked(v18, v19) then
        p15:Notify(v17.LockedText, "Error")

        return
    end

    local v20 = p15:Price()
    local Cash = if v18 then v18.Cash else nil

    if not v18 or not Cash then
        Cash = 0
    end

    if Cash < v20 then
        p15:Notify(string.format("The %s costs $%s", v17.Rod, p15.Vendors.MoneyLib.HandleMillion(v20)), "Error")
    else
        p15:ExpectRodHype(v17.Rod)
        p15:Remote():Fire(true, "Buy")
    end
end

function t1.OnReply(p16, p17, p18) -- line: 156
    local Rod = p16:ShrineConfig().Rod

    if p17 == "Refused" and type(p18) == "string" then
        p16:Notify(p18, "Error")
    elseif p17 == "NoCash" then
        p16:Notify(string.format("The %s costs $%s", Rod, p16.Vendors.MoneyLib.HandleMillion(tonumber(p18) or 0)), "Error")
    elseif p17 == "Bought" then
        p16:Notify(string.format("You got the %s!", Rod), "Success")
    end

    p16:Refresh()
end

function t1.Start(p19, p20) -- line: 168
    p19:Stop()

    local v21 = p19:ShrineConfig()
    local Interactable = p20:FindFirstChild("Interactable")
    local v22 = Interactable and Interactable:FindFirstChild(v21.Model)
    local v23 = v22 and v22:FindFirstChild("RodDisplay", true)

    if not (v23 and v23:IsA("Attachment")) then
        return
    end

    p19.Active = true
    p19.Display = v23
    p19.Folder = Instance.new("Folder")
    p19.Folder.Name = "FangShrineDisplay"
    p19.Folder.Parent = workspace
    p19:ShowRod()
    p19:MakePrompt()
    p19:Refresh()

    if not p19.Connected then
        p19.Connected = true
        p19:Remote():Connect(function(p21, p22) -- line: 187
            -- upvalues: p19 (copy)
            if p19.Active then
                p19:OnReply(p21, p22)
            end
        end)
    end

    p19.Thread = task.spawn(function() -- line: 193
        -- upvalues: p19 (copy)
        while p19.Active do
            task.wait(0.5)
            p19:Refresh()
        end
    end)
end

function t1.Stop(p23) -- line: 201
    p23.Active = false

    if p23.Thread then
        local Thread = p23.Thread

        p23.Thread = false

        local function v24() -- line: 206
            -- upvalues: Thread (copy)
            task.cancel(Thread)
        end

        local ok, result = pcall(v24)

        if not ok then
            warn(string.format("fang_shrine_cancel_failed: %s", (tostring(result))))
        end
    end

    if p23.Idle then
        p23.Idle:Disconnect()
        p23.Idle = false
    end

    if p23.Prompt then
        p23.Prompt.Clear()
        p23.Prompt = false
    end

    if p23.Folder then
        p23.Folder:Destroy()
        p23.Folder = false
    end

    p23.Rod = false
    p23.Display = false
end

return t1
