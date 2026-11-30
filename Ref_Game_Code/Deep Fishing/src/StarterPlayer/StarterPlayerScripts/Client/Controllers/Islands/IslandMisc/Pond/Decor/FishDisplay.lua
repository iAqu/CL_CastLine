-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local v1 = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true)
local v2 = UDim2.new(-3, 0, 0.3, 0)
local v3 = UDim2.new(0, 0, 0.3, 0)
local t1 = {
    Connection = false,
    Tanks = {}
}

local function signature(p1) -- line: 23
    if not p1 then
        return ""
    end

    local Data = p1.Data

    return string.format("%s|%s|%s|%s|%s", p1.Name, tostring(Data.Size), tostring(Data.Mutation), tostring(Data.Midas), (tostring(Data.SellMod)))
end

function t1.Open(p2, p3, p4) -- line: 32
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v3 (copy)
    local v7 = p2.Config.PondDecorConfig.FishTanks[p4]
    local Hitbox = p3:FindFirstChild("Hitbox")
    local v8 = p3:FindFirstChild("WaterPart", true)
    local BillboardAttachment = Hitbox and Hitbox:FindFirstChild("BillboardAttachment")

    if not (v7 and Hitbox and v8 and BillboardAttachment) then
        return nil
    end

    local v9 = p3:FindFirstChild("Cogwheel", true)
    local t2 = {
        Entry = false,
        Prompt = false,
        Fish = false,
        Card = false,
        Signature = "",
        Model = p3,
        Shape = v7,
        Hitbox = Hitbox,
        Anchor = BillboardAttachment,
        Water = v8.CFrame,
        Cog = v9 or false,
        CogBase = if v9 then v9.CFrame else false,
        Clock = math.random() * 24,
        Emitters = {},
        Waves = {},
        FishOffset = CFrame.identity
    }

    for _, descendant in ipairs(p3:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true
            table.insert(t2.Emitters, descendant)
        elseif descendant:IsA("ImageLabel") and descendant.Name == "WaterWave" then
            descendant.Position = v2

            local tween = TweenService:Create(descendant, v1, {
                Position = v3
            })

            tween:Play()
            table.insert(t2.Waves, {
                Label = descendant,
                Tween = tween
            })
        end
    end

    p2.Tanks[p3] = t2
    p2:Drive()

    return t2
end

function t1.Set(p5, p6, p7) -- line: 75
    local v10 = p5.Tanks[p6] or p5:Open(p6, p7.Name)

    if not v10 then
        return
    end

    v10.Entry = p7

    local v11 = p5:DisplayFor(p7)
    local v12

    if v11 then
        local Data = v11.Data

        v12 = string.format("%s|%s|%s|%s|%s", v11.Name, tostring(Data.Size), tostring(Data.Mutation), tostring(Data.Midas), (tostring(Data.SellMod)))
    else
        v12 = ""
    end

    if v12 ~= v10.Signature then
        v10.Signature = v12
        p5:ClearFish(v10)

        if v11 then
            p5:ShowFish(v10, v11)
        end
    end

    p5:SyncPrompt(v10, v11 ~= nil)
end

function t1.Unset(p8, p9) -- line: 93
    -- upvalues: v2 (copy)
    local v16 = p8.Tanks[p9]

    if not v16 then
        return
    end

    p8.Tanks[p9] = nil

    for _, v17 in ipairs(v16.Emitters) do
        v17.Enabled = false
    end

    for _, v18 in ipairs(v16.Waves) do
        v18.Tween:Cancel()
        v18.Label.Position = v2
    end

    if v16.Cog then
        v16.Cog.CFrame = v16.CogBase
    end

    p8:ClearFish(v16)
    p8:ClearPrompt(v16)
    p8:Drive()
end

function t1.SyncPrompt(p10, p11, p12) -- line: 114
    if not p10:AtHome() or not p11.Entry.Id then
        p10:ClearPrompt(p11)

        return
    end

    local v19 = if p12 then "Remove" else "Display"

    if not p11.Prompt then
        local ProximityAttachment = p11.Hitbox:FindFirstChild("ProximityAttachment")

        if not ProximityAttachment then
            return
        end

        p11.Prompt = p10.Modules.Interaction.Proximity.Create(function() -- line: 125
            -- upvalues: p10 (copy), p11 (copy)
            p10:Trigger(p11)
        end, {
            ObjectText = "",
            MaxActivationDistance = 10,
            Parent = ProximityAttachment,
            ActionText = v19,
            HighlightParent = p11.Model
        }) or false
    end

    local v20 = p11.Prompt and p11.Prompt.Instance

    if v20 and v20.ActionText ~= v19 then
        v20.ActionText = v19
    end
end

function t1.Trigger(p13, p14) -- line: 141
    if p13.Tanks[p14.Model] ~= p14 or not p14.Entry.Id then
        return
    end

    local v21 = p13:DisplayFor(p14.Entry) and "Remove" or "Display"

    p13.Events.Client("PondDecoration"):Fire(true, v21, p14.Entry.Id)
end

function t1.ClearPrompt(_, p16) -- line: 149
    if p16.Prompt then
        p16.Prompt.Clear()
        p16.Prompt = false
    end
end

function t1.ShowFish(p17, p18, p19) -- line: 156
    local function v22() -- line: 157
        -- upvalues: p17 (copy), p19 (copy)
        return p17.Content.Item.Fish:GetInstance(p19)
    end

    local ok, result = pcall(v22)

    if not ok or not result then
        warn(string.format("[FishDisplay] could not build %s: %s", tostring(p19.Name), (tostring(result))))
    else
        for _, descendant in ipairs(result:GetDescendants()) do
            if descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound") then
                descendant:Destroy()
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
            end
        end

        local Shape = p18.Shape
        local ExtentsSize = result:GetExtentsSize()
        local v23 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z)

        if v23 > 0 then
            local v24 = Shape.Fit / v23

            if Shape.Room then
                v24 = math.min(v24, Shape.Room / Vector2.new(ExtentsSize.X, ExtentsSize.Z).Magnitude)
            end

            result:ScaleTo(result:GetScale() * v24)
        end

        p18.FishOffset = result:GetBoundingBox():ToObjectSpace(result:GetPivot())
        result.Parent = p18.Model
        p18.Fish = result
        p18.Card = p17:ShowCard(p18, p19) or false
        p17:Swim(p18)
    end
end

function t1.ShowCard(p20, p21, p22) -- line: 193
    local BillboardGui = p20.Modules.World.PrefabFolder.Get("BillboardGui")
    local ItemBillboard = BillboardGui and BillboardGui:FindFirstChild("ItemBillboard")
    local Shared = p20.Content.Item.Fish:GetShared(p22.Name)

    if not (ItemBillboard and Shared) then
        return nil
    end

    local clone = ItemBillboard:Clone()

    p20.Services.Item:FillCard(clone, p22, Shared)
    clone.ExtentsOffsetWorldSpace = Vector3.new(0, 0, 0)
    clone.StudsOffsetWorldSpace = Vector3.new(0, clone.Size.Y.Scale / 2, 0)
    clone:FindFirstChildWhichIsA("UIListLayout").VerticalAlignment = Enum.VerticalAlignment.Bottom
    clone.Adornee = p21.Anchor
    clone:AddTag("ItemBillboard")
    clone.Parent = p21.Hitbox

    return clone
end

function t1.ClearFish(_, p24) -- line: 211
    if p24.Fish then
        p24.Fish:Destroy()
        p24.Fish = false
    end

    if p24.Card then
        p24.Card:Destroy()
        p24.Card = false
    end
end

function t1.Swim(_, p26) -- line: 222
    local Shape, Clock = p26.Shape, p26.Clock
    local v33 = Vector3.new(Shape.X * math.sin(0.5235987755982988 * Clock), Shape.Level + Shape.Y * math.sin(0.2617993877991494 * Clock), Shape.Z * math.sin(1.0471975511965976 * Clock))
    local v43 = Vector3.new(Shape.X * 0.5235987755982988 * math.cos(0.5235987755982988 * Clock), 0.2 * Shape.Y * 0.5235987755982988 * math.cos(0.2617993877991494 * Clock), 2 * Shape.Z * 0.5235987755982988 * math.cos(1.0471975511965976 * Clock))
    local v46 = CFrame.lookAt(v33, v33 + v43) * CFrame.Angles(0, math.sin(6.021385919380436 * Clock) * 0.12217304763960307, 0)

    p26.Fish:PivotTo(p26.Water * v46 * p26.FishOffset)
end

function t1.Step(p27, p28) -- line: 236
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector

    for _, v47 in pairs(p27.Tanks) do
        local v48 = v47.Hitbox.Position - CFramePosition

        if not (v48.Magnitude > 160) and not (v48:Dot(LookVector) < -8) then
            v47.Clock = (v47.Clock + p28) % 24

            if v47.Cog then
                v47.Cog.CFrame = v47.CogBase * CFrame.Angles(0, 0, 1.0471975511965976 * v47.Clock)
            end

            if v47.Fish then
                p27:Swim(v47)
            end
        end
    end
end

function t1.Drive(p29) -- line: 258
    -- upvalues: RunService (copy)
    local v49 = next(p29.Tanks) ~= nil

    if not v49 or p29.Connection then
        if not v49 and p29.Connection then
            p29.Connection:Disconnect()
            p29.Connection = false
        end
    else
        p29.Connection = RunService.Heartbeat:Connect(function(p30) -- line: 261
            -- upvalues: p29 (copy)
            p29:Step(p30)
        end)
    end
end

return t1
