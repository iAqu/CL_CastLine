-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local LocalPlayer = Players.LocalPlayer
local t1 = {
    "Left",
    "Right"
}
local v1 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local t2 = {
    "BuildFish",
    "Aura",
    "Flash",
    "RestFor",
    "CentreOffset",
    "SaveRing",
    "RestoreRing",
    "Stream",
    "Burst",
    "Sparkle"
}
local v2 = Color3.fromRGB(120, 255, 200)
local v3 = Color3.fromRGB(150, 245, 255)
local v4 = Color3.fromRGB(190, 255, 225)
local v5 = Color3.fromRGB(110, 225, 240)
local v6 = Color3.fromRGB(225, 250, 255)
local v7 = Color3.fromRGB(150, 235, 110)
local v8 = Color3.fromRGB(70, 170, 60)
local v9 = Color3.fromRGB(255, 214, 92)
local v10 = Color3.fromRGB(28, 56, 40)
local v11 = Font.new("rbxasset://fonts/families/FredokaOne.json")
local t3 = {
    Water = "rbxassetid://107043091666878",
    Core = "rbxassetid://5310883966",
    Glow = "rbxassetid://5076152048",
    Ring = "rbxassetid://10176632695",
    Droplet = "rbxassetid://16865903588",
    Streak = "rbxassetid://10439119562",
    Leaf = "rbxassetid://124305266805283",
    Mote = "rbxassetid://1053546634",
    Sparkle = "rbxassetid://6490035152"
}
local _ = {
    Place = "FishLeapPlop",
    Charge = "U9WaterRush",
    Fuse = "U9GenJumpSplash",
    Reveal = "U10GenShinySting",
    Land = "Popping"
}
local t4 = {
    Busy = "Still merging, wait a moment",
    TooFar = "Get closer to the altar",
    Taken = "Someone already placed a fish there",
    OneFish = "Your fish is already on the other altar",
    Wrong = "That altar needs a different fish",
    Invalid = "That fish can't be merged",
    Saving = "Saving, try again in a moment",
    Failed = "Something went wrong with the merge",
    Gone = "Your fish left the altar",
    WalkedAway = "You walked away, your fish left the altar"
}
local t5 = {
    Active = false,
    WorldKey = false,
    Station = false,
    Folder = false,
    State = false,
    BusyUntil = 0,
    SyncedAt = 0,
    Connected = false,
    Thread = false,
    Idle = false,
    Token = false,
    Merging = false,
    PickConfig = false,
    RingSaved = false,
    Anchors = {},
    Prompts = {},
    Shown = {}
}

local function ease(p1, p2, p3) -- line: 127
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p3, 0, 1), p1, p2)
end

local function window(p4, p5, p6) -- line: 131
    return (math.clamp((p4 - p5) / p6, 0, 1))
end

local function bezier(p7, p8, p9, p10) -- line: 135
    return p7:Lerp(p8, p10):Lerp(p8:Lerp(p9, p10), p10), ((p8 - p7):Lerp(p9 - p8, p10))
end

local function ghostPart(p11, p12, p13) -- line: 141
    local Part = Instance.new("Part")

    Part.Name = p11
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = p13
    Part.Parent = p12

    return Part
end

local function upAttachment(p14) -- line: 155
    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))
    Attachment.Parent = p14

    return Attachment
end

local function aimed(p15, p16) -- line: 162
    local Attachment = Instance.new("Attachment")
    local Unit = p16.Unit
    local v13 = if math.abs(Unit.Y) > 0.95 then Vector3.new(1, 0, 0) else Unit:Cross((Vector3.new(0, 1, 0))).Unit

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), v13, Unit)
    Attachment.Parent = p15

    return Attachment
end

local function emitter(p17, p18) -- line: 171
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v14, v15 in pairs(p18) do
        ParticleEmitter[v14] = v15
    end

    ParticleEmitter.Parent = p17

    return ParticleEmitter
end

local function setBeams(p19, p20) -- line: 185
    for _, v16 in ipairs(p19) do
        local v17 = 1 - (1 - v16.Peak) * p20

        v16.Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(1, v17 + 0.2))),
            NumberSequenceKeypoint.new(0.5, v17),
            NumberSequenceKeypoint.new(1, (math.min(1, v17 + 0.1)))
        })
    end
end

local function textLabel(p21, p22, p23, p24, p25) -- line: 196
    -- upvalues: v10 (copy), v11 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.LayoutOrder = p22
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, p23)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = v11
    TextLabel.TextScaled = true
    TextLabel.RichText = true
    TextLabel.TextColor3 = p25
    TextLabel.Text = p24

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = v10
    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.Thickness = 0.06
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Parent = TextLabel
    TextLabel.Parent = p21

    return TextLabel
end

local function billboard(p26, p27, p28) -- line: 217
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.fromScale(p27, p28)
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 90
    BillboardGui.Adornee = p26

    local Frame = Instance.new("Frame")

    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.Parent = BillboardGui

    local UIListLayout = Instance.new("UIListLayout")

    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame
    BillboardGui.Parent = p26

    return BillboardGui, Frame
end

local function fadeText(p29, p30) -- line: 239
    -- upvalues: TweenService (copy), v1 (copy)
    local v22 = if p30 then 0 else 1

    for _, descendant in ipairs(p29:GetDescendants()) do
        if descendant:IsA("TextLabel") then
            TweenService:Create(descendant, v1, {
                TextTransparency = v22
            }):Play()
        elseif descendant:IsA("UIStroke") then
            TweenService:Create(descendant, v1, {
                Transparency = v22
            }):Play()
        end
    end
end

function t5.Remote(p31) -- line: 250
    return p31.Events.Client("FishMerge")
end

function t5.Busy(p32) -- line: 254
    return p32.Merging or os.clock() < p32.BusyUntil
end

function t5.Need(p33, p34) -- line: 258
    local v23 = p33.State and p33.State.Recipe

    return v23 and v23[p34]
end

function t5.FullName(p35, p36) -- line: 263
    local function v24() -- line: 264
        -- upvalues: p35 (copy), p36 (copy)
        return p35.Services.Item:FullName(p36)
    end

    local ok, result = pcall(v24)

    if not ok or type(result) ~= "string" then
        return p36.Name
    end

    return result
end

function t5.WeightText(p37, p38, p39) -- line: 270
    local Fish = p37.Content.Item.Fish

    return Fish:FormatWeight(Fish:GetWeight({
        Name = p38,
        Data = {
            Size = p39 or 1
        }
    }))
end

function t5.BuildFish(p40, p41, p42) -- line: 275
    local function v25() -- line: 276
        -- upvalues: p40 (copy), p41 (copy)
        return p40.Content.Item.Fish:GetInstance({
            Name = p41.Name,
            Data = {
                Mutation = p41.Mutation
            }
        })
    end

    local ok, result = pcall(v25)

    if not ok or not result then
        warn(string.format("fish_merge_no_fish: %s (%s)", tostring(p41.Name), (tostring(result))))

        return nil
    end

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.CastShadow = false
        elseif descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        end
    end

    local _, BoundingBox = result:GetBoundingBox()
    local v26 = math.max(BoundingBox.X, BoundingBox.Y, BoundingBox.Z, 0.1)

    result:ScaleTo(result:GetScale() * p42 / v26)

    return result
end

function t5.Aura(p43, p44, p45) -- line: 300
    local v27 = if p45 then p43.Modules.VFX.ParticleVFX.Mutation(p45) else nil

    if v27 and p44.PrimaryPart then
        p43.Modules.VFX.ParticleVFX.Wear(p44.PrimaryPart, v27)
    end
end

function t5.Fade(_, p47, p48, p49) -- line: 307
    -- upvalues: TweenService (copy), v1 (copy)
    for _, descendant in ipairs(p47:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            local v28 = if p49 then 0.35 else descendant.Transparency

            if p48 then
                descendant.Transparency = 1
                TweenService:Create(descendant, v1, {
                    Transparency = v28
                }):Play()
            else
                TweenService:Create(descendant, v1, {
                    Transparency = 1
                }):Play()
            end
        end
    end
end

function t5.CentreOffset(_, p51, p52) -- line: 321
    p51:PivotTo(p52)

    return p52:PointToObjectSpace(p51:GetBoundingBox().Position)
end

function t5.RestFor(_, p54, p55, p56, p57) -- line: 327
    local v29 = (p56 - p55) * Vector3.new(1, 0, 1)
    local v30 = if v29.Magnitude > 0.05 then CFrame.lookAt(p55, p55 + v29.Unit) else CFrame.new(p55)

    p54:PivotTo(v30)

    local BoundingBox, BoundingBox2 = p54:GetBoundingBox()
    local v32 = BoundingBox.Position - Vector3.new(0, BoundingBox2.Y / 2, 0)

    return v30 + (p55 + Vector3.new(0, p57, 0) - v32)
end

function t5.Display(p58, p59, p60, p61) -- line: 336
    local v33 = p58:BuildFish(p60, 6)

    if not v33 then
        return nil
    end

    local WorldPosition = p58.Anchors[p59].WorldPosition
    local v34 = p58:RestFor(v33, WorldPosition, p58.Anchors.Middle.WorldPosition, 1.4)

    v33:PivotTo(v34)
    v33.Name = p59 .. "Fish"
    v33.Parent = p58.Folder

    if not p61 then
        p58:Aura(v33, p60.Mutation)
    end

    p58:Fade(v33, true, p61)

    local _, BoundingBox = v33:GetBoundingBox()
    local v35 = p59 .. "Label"
    local Folder = p58.Folder
    local v37 = CFrame.new(WorldPosition + Vector3.new(0, 1.4 + BoundingBox.Y + 1.4, 0))
    local Part = Instance.new("Part")

    Part.Name = v35
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v37
    Part.Parent = Folder

    return {
        Model = v33,
        Rest = v34,
        Anchor = Part,
        Ghost = p61,
        Phase = math.random() * 3.141592653589793 * 2
    }
end

function t5.Label(p62, p63, p64, p65) -- line: 355
    -- upvalues: Players (copy), LocalPlayer (copy), v9 (copy), textLabel (copy), billboard (copy)
    local _, v38 = billboard(p63.Anchor, 9, 2.2)

    if not p65 then
        textLabel(v38, 1, 0.45, "Place a", v9)
        textLabel(v38, 2, 0.55, p62:Need(p64) or "?", Color3.new(1, 1, 1))

        return
    end

    local PlayerByUserId = Players:GetPlayerByUserId(p65.UserId)

    textLabel(v38, 1, 0.45, if p65.UserId == LocalPlayer.UserId then "Your fish" elseif PlayerByUserId then PlayerByUserId.DisplayName else "Someone", v9)

    local v40 = p62:FullName({
        Type = "Fish",
        Name = p65.Name,
        Data = {
            Mutation = p65.Mutation
        }
    })

    textLabel(v38, 2, 0.55, string.format("%s  %s", v40, p62:WeightText(p65.Name, p65.Size)), Color3.new(1, 1, 1))
end

function t5.Sign(p66) -- line: 369
    -- upvalues: t1 (copy), v9 (copy), textLabel (copy), billboard (copy), fadeText (copy)
    if not (p66.Folder and p66.Anchors.Middle) then
        return
    end

    if not (p66.SignGui and p66.SignGui.Parent) then
        local Station = p66.Station and p66.Station:FindFirstChild("NameAttachment")
        local v41 = Station and Station:IsA("Attachment") and Station:FindFirstChildOfClass("BillboardGui")
        local v42 = if v41 then Station.WorldPosition - Vector3.new(0, v41.Size.Y.Scale / 2 + 0.15 + 0.6, 0) else p66.Anchors.Middle.WorldPosition + Vector3.new(0, 7, 0)
        local Folder = p66.Folder
        local v44 = CFrame.new(v42)
        local Part = Instance.new("Part")

        Part.Name = "Sign"
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Transparency = 1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CFrame = v44
        Part.Parent = Folder

        local v45, v46 = billboard(Part, 12, 1.2)

        p66.SignLine = textLabel(v46, 1, 1, "2 PLAYERS NEEDED", v9)

        for _, descendant in ipairs(v46:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                descendant.TextTransparency = 1
            elseif descendant:IsA("UIStroke") then
                descendant.Transparency = 1
            end
        end

        p66.SignGui = v45
        p66.SignHolder = v46
        p66.SignShown = false
    end

    local n1 = 0

    for _, v47 in ipairs(t1) do
        if p66.State and p66.State[v47] then
            n1 += 1
        end
    end

    p66.SignLine.Text = n1 == 1 and "WAITING FOR A 2ND PLAYER" or "2 PLAYERS NEEDED"

    local v48 = not p66.Merging

    if p66.SignShown ~= v48 then
        p66.SignShown = v48
        fadeText(p66.SignHolder, v48)
    end
end

function t5.Unshow(p67, p68) -- line: 407
    -- upvalues: v1 (copy)
    if not p68 then
        return
    end

    if p68.Anchor then
        p68.Anchor:Destroy()
    end

    local Model = p68.Model

    p67:Fade(Model, false)
    task.delay(v1.Time, function() -- line: 416
        -- upvalues: Model (copy)
        Model:Destroy()
    end)
end

function t5.Render(p69) -- line: 421
    -- upvalues: t1 (copy)
    if p69.Active and p69.State and not p69.Merging then
        for _, v49 in ipairs(t1) do
            local v50 = p69.State[v49]
            local v51 = p69:Need(v49)
            local v52 = if v50 then string.format("%d|%s|%s|%s", v50.UserId, tostring(v50.Name), tostring(v50.Mutation), (tostring(v50.Size))) else "ghost|" .. tostring(v51)
            local v55 = p69.Shown[v49]

            if not v55 or v55.Key ~= v52 then
                p69.Shown[v49] = nil
                p69:Unshow(v55)

                local v57

                if v50 then
                    v57 = {}
                    v57.Name = v50.Name
                    v57.Mutation = v50.Mutation
                elseif v51 then
                    v57 = {
                        Name = v51
                    }
                end

                v57 = v57 and p69:Display(v49, v57, v50 == nil)

                if v57 then
                    v57.Key = v52
                    p69:Label(v57, v49, v50)
                    p69.Shown[v49] = v57

                    if v50 then
                        p69.Modules.Sound.Play({
                            Name = "FishLeapPlop",
                            Parent = v57.Anchor
                        })
                    end
                end
            end
        end

        p69:Sign()
    end
end

function t5.Animate(p70) -- line: 451
    -- upvalues: t1 (copy)
    local elapsed = os.clock()

    for _, v58 in ipairs(t1) do
        local v59 = p70.Shown[v58]

        if v59 and v59.Model.Parent then
            local v61 = math.sin(elapsed * 1.7 + v59.Phase) * 0.35
            local v63 = math.sin(elapsed * 0.6 + v59.Phase) * 0.20943951023931956

            v59.Model:PivotTo(v59.Rest * CFrame.new(0, v61, 0) * CFrame.Angles(0, v63, 0))
        end
    end
end

function t5.Refusal(p71, p72, p73) -- line: 463
    if type(p73) ~= "table" or p73.Type ~= "Fish" then
        return "Pick a fish"
    end

    if p73.Name ~= p72 then
        return string.format("This altar needs a %s", p72)
    end

    if p71.Modules.Items.Lock.IsLocked(p73) then
        return "Unlock that fish first"
    end

    local Data = p73.Data

    return if type(Data) == "table" and type(Data.HideTags) == "table" and next(Data.HideTags) then "That fish can't be merged" else nil
end

function t5.ClosePick(p74) -- line: 480
    local Inventory = p74.UI:Get("Inventory")

    if Inventory and p74.PickConfig and Inventory.Pick == p74.PickConfig then
        Inventory:EndPick()
    end

    p74.PickConfig = false
end

function t5.OnPrompt(p75, p76) -- line: 488
    -- upvalues: LocalPlayer (copy)
    if not p75.State or p75:Busy() then
        return
    end

    local v64 = p75.State[p76]

    if v64 then
        if v64.UserId == LocalPlayer.UserId then
            p75:Remote():Fire(true, "Remove", p76)
        end
    else
        local v65 = p75:Need(p76)
        local Inventory = p75.UI:Get("Inventory")

        if v65 and Inventory then
            local t8 = {
                Verb = "Merge",
                Text = string.format("Pick a %s to merge", v65),
                Check = function(p77) -- Check | line: 507
                    -- upvalues: p75 (copy), v65 (copy)
                    return p75:Refusal(v65, p77)
                end,
                Confirm = function() -- Confirm | line: 510
                    -- upvalues: v65 (copy)
                    return string.format("Click again to place your %s", v65)
                end,
                OnPick = function(p78) -- OnPick | line: 513
                    -- upvalues: p75 (copy), p76 (copy)
                    p75.PickConfig = false
                    p75:Remote():Fire(true, "Add", p76, p78)
                end
            }

            p75.PickConfig = t8
            Inventory:StartPick(t8)
        end
    end
end

function t5.UpdatePrompts(p79) -- line: 522
    -- upvalues: LocalPlayer (copy), t1 (copy)
    local State = p79.State
    local v66 = p79:Busy()

    for _, v67 in ipairs(t1) do
        local v68 = p79.Prompts[v67]
        local v69 = v68 and v68.Instance

        if v69 then
            local v70 = if State then State[v67] else nil
            local v71 = if State then State[if v67 == "Left" then "Right" else "Left"] else nil
            local v72 = v70 ~= nil and v70.UserId == LocalPlayer.UserId
            local v73 = State ~= false and v70 == nil and not (v71 ~= nil and v71.UserId == LocalPlayer.UserId)

            if v72 then
                v69.ActionText = "Take Back"
            else
                v69.ActionText = string.format("Place %s", p79:Need(v67) or "Fish")
            end

            p79.Modules.Interaction.Proximity.SetEnabled(v69, not v66 and (v72 or v73))
        end
    end

    if not State and os.clock() - p79.SyncedAt > 3 then
        p79.SyncedAt = os.clock()
        p79:Remote():Fire(true, "Sync")
    end
end

function t5.OnEvent(p80, p81, p82) -- line: 543
    -- upvalues: t4 (copy)
    if p81 == "State" and type(p82) == "table" then
        p80.State = p82
        p80.BusyUntil = math.max(p80.BusyUntil, os.clock() + (tonumber(p82.BusyFor) or 0))
        p80:Render()
    elseif p81 == "Merged" and type(p82) == "table" then
        p80.BusyUntil = os.clock() + (tonumber(p82.BusyFor) or 0)

        if p80.State then
            p80.State.Left = nil
            p80.State.Right = nil
        end

        p80:ClosePick()
        task.spawn(function() -- line: 555
            -- upvalues: p80 (copy), p82 (copy)
            p80:PlayMerge(p82)
        end)
    elseif p81 == "Denied" and t4[p82] then
        p80.Utils.Messaging.Notification({
            Style = "Error",
            Sound = "Error",
            Duration = 3,
            Text = t4[p82]
        })
    end
end

function t5.RingParts(p83) -- line: 563
    local v75 = p83.Station and p83.Station:FindFirstChild("Ring", true)
    local v76 = p83.Station and p83.Station:FindFirstChild("Runnels")
    local t9 = {}
    local t10 = {}
    local t11 = {}

    if v75 then
        for _, child in ipairs(v75:GetChildren()) do
            if child:IsA("BasePart") and (child.Name == "Jade" or child.Name == "Glow") then
                table.insert(t9, child)

                if child.Name == "Glow" then
                    table.insert(t10, child)
                end
            end
        end
    end

    if v76 then
        for _, child in ipairs(v76:GetChildren()) do
            if child:IsA("BasePart") and child.Name == "Water" then
                table.insert(t11, child)
            end
        end
    end

    return t9, t10, t11
end

function t5.SaveRing(p84) -- line: 587
    local v77, v78, v79 = p84:RingParts()
    local t12 = {
        Spin = v77,
        Frames = {},
        Glow = v78,
        Water = v79,
        Colors = {}
    }

    for v80, v81 in ipairs(v77) do
        t12.Frames[v80] = v81.CFrame
    end

    for _, v82 in ipairs(v78) do
        t12.Colors[v82] = v82.Color
    end

    for _, v83 in ipairs(v79) do
        t12.Colors[v83] = v83.Color
    end

    p84.RingSaved = t12

    return t12
end

function t5.RestoreRing(p85) -- line: 603
    local RingSaved = p85.RingSaved

    if not RingSaved then
        return
    end

    p85.RingSaved = false

    local t13 = {}
    local t14 = {}

    for v84, v85 in ipairs(RingSaved.Spin) do
        if v85.Parent then
            table.insert(t13, v85)
            table.insert(t14, RingSaved.Frames[v84])
        end
    end

    if #t13 > 0 then
        workspace:BulkMoveTo(t13, t14, Enum.BulkMoveMode.FireCFrameChanged)
    end

    for v87, v88 in pairs(RingSaved.Colors) do
        if v87.Parent then
            v87.Color = v88
        end
    end
end

function t5.Stream(_, p87, p88, p89) -- line: 626
    -- upvalues: v4 (copy), v5 (copy), t3 (copy)
    local t15 = {}

    for _, v89 in ipairs({
            {
                Width = 1.6,
                Peak = 0.35,
                Speed = 1.6,
                Length = 4,
                Texture = t3.Water,
                Color = ColorSequence.new(v5, v4)
            },
            {
                Width = 0.45,
                Peak = 0.3,
                Speed = 3,
                Length = 3,
                Texture = t3.Core,
                Color = ColorSequence.new(v4)
            }
        }) do
        local Beam = Instance.new("Beam")

        Beam.Attachment0 = p87
        Beam.Attachment1 = p88
        Beam.Texture = v89.Texture
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = v89.Length
        Beam.TextureSpeed = v89.Speed
        Beam.Width0 = v89.Width
        Beam.Width1 = v89.Width * 0.5
        Beam.CurveSize0 = 4 * (0.85 + math.random() * 0.3)
        Beam.CurveSize1 = -2 * (0.8 + math.random() * 0.4)
        Beam.FaceCamera = true
        Beam.LightEmission = 1
        Beam.LightInfluence = 0
        Beam.Color = v89.Color
        Beam.Transparency = NumberSequence.new(1)
        Beam.Segments = 24
        Beam.Parent = p89
        table.insert(t15, {
            Beam = Beam,
            Peak = v89.Peak
        })
    end

    return t15
end

function t5.Rider(p90, p91, p92, p93) -- line: 655
    -- upvalues: v4 (copy), v5 (copy), v6 (copy), t3 (copy)
    local Model = p91.Model
    local v90 = p92 .. "Rider"
    local v91 = CFrame.new(Model:GetPivot().Position)
    local Part = Instance.new("Part")

    Part.Name = v90
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v91
    Part.Parent = p93

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, 0.6, 0)
    Attachment2.Parent = Part

    local Attachment3 = Instance.new("Attachment")

    Attachment3.Position = Vector3.new(0, -0.6, 0)
    Attachment3.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment2
    Trail.Attachment1 = Attachment3
    Trail.Lifetime = 0.4
    Trail.LightEmission = 1
    Trail.LightInfluence = 0
    Trail.FaceCamera = true
    Trail.Color = ColorSequence.new(v5, v4)
    Trail.Transparency = NumberSequence.new(0.3, 1)
    Trail.WidthScale = NumberSequence.new(1, 0)
    Trail.Enabled = false
    Trail.Parent = Part

    local t17 = {
        Acceleration = Vector3.new(0, -40, 0),
        Texture = t3.Droplet,
        Color = ColorSequence.new(v6, v5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 0.2)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(0, 1),
        SpreadAngle = Vector2.new(180, 180)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v92, v93 in pairs(t17) do
        ParticleEmitter[v92] = v93
    end

    ParticleEmitter.Parent = Attachment

    local v94 = p92 .. "Motes"
    local v95 = CFrame.new(p90.Anchors[p92].WorldPosition)
    local Part2 = Instance.new("Part")

    Part2.Name = v94
    Part2.Size = Vector3.new(0.2, 0.2, 0.2)
    Part2.Transparency = 1
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.CanQuery = false
    Part2.CanTouch = false
    Part2.CFrame = v95
    Part2.Parent = p93

    local t18 = {
        Acceleration = Vector3.new(0, 6, 0),
        Texture = t3.Mote,
        Color = ColorSequence.new(v4),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(1, 3),
        SpreadAngle = Vector2.new(180, 180)
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Enabled = false
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LockedToPart = false

    for v96, v97 in pairs(t18) do
        ParticleEmitter2[v96] = v97
    end

    ParticleEmitter2.Parent = Part2

    return {
        Side = p92,
        Model = Model,
        Start = Model:GetPivot(),
        Scale = Model:GetScale(),
        Follow = Part,
        From = Attachment,
        Trail = Trail,
        Drips = ParticleEmitter,
        Motes = ParticleEmitter2,
        Phase = math.random() * 3.141592653589793 * 2
    }
end

function t5.Burst(_, p95, p96, p97) -- line: 711
    -- upvalues: v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), t3 (copy), aimed (copy)
    local v98 = CFrame.new(p96)
    local Part = Instance.new("Part")

    Part.Name = "Burst"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v98
    Part.Parent = p95

    local t19 = {
        Texture = t3.Glow,
        Color = ColorSequence.new(Color3.new(1, 1, 1), v4),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2),
            NumberSequenceKeypoint.new(0.25, 13),
            NumberSequenceKeypoint.new(1, 16)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.05),
            NumberSequenceKeypoint.new(0.3, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.55),
        Speed = NumberRange.new(0)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v99, v100 in pairs(t19) do
        ParticleEmitter[v99] = v100
    end

    ParticleEmitter.Parent = Part

    local v101 = aimed(Part, p97)
    local t20 = {
        Texture = t3.Ring,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(v4),
        Size = NumberSequence.new(3, 18),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.65),
        Speed = NumberRange.new(0.01),
        SpreadAngle = Vector2.zero
    }
    local ParticleEmitter2 = Instance.new("ParticleEmitter")

    ParticleEmitter2.Enabled = false
    ParticleEmitter2.Rate = 0
    ParticleEmitter2.LightEmission = 1
    ParticleEmitter2.LightInfluence = 0
    ParticleEmitter2.LockedToPart = false

    for v102, v103 in pairs(t20) do
        ParticleEmitter2[v102] = v103
    end

    ParticleEmitter2.Parent = v101

    local t21 = {
        Texture = t3.Ring,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Color = ColorSequence.new(v5),
        Size = NumberSequence.new(2, 12),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.35),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.9),
        Speed = NumberRange.new(0.01),
        SpreadAngle = Vector2.zero
    }
    local ParticleEmitter3 = Instance.new("ParticleEmitter")

    ParticleEmitter3.Enabled = false
    ParticleEmitter3.Rate = 0
    ParticleEmitter3.LightEmission = 1
    ParticleEmitter3.LightInfluence = 0
    ParticleEmitter3.LockedToPart = false

    for v104, v105 in pairs(t21) do
        ParticleEmitter3[v104] = v105
    end

    ParticleEmitter3.Parent = v101

    local v106 = aimed(Part, p97 + Vector3.new(0, 0.5, 0))
    local t22 = {
        Acceleration = Vector3.new(0, -55, 0),
        Drag = 0.4,
        Texture = t3.Droplet,
        Color = ColorSequence.new(v6, Color3.fromRGB(100, 215, 235)),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.6),
            NumberSequenceKeypoint.new(1, 0.3)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.05),
            NumberSequenceKeypoint.new(0.7, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.9, 1.3),
        Speed = NumberRange.new(14, 26),
        SpreadAngle = Vector2.new(60, 60),
        Rotation = NumberRange.new(0, 360)
    }
    local ParticleEmitter4 = Instance.new("ParticleEmitter")

    ParticleEmitter4.Enabled = false
    ParticleEmitter4.Rate = 0
    ParticleEmitter4.LightEmission = 1
    ParticleEmitter4.LightInfluence = 0
    ParticleEmitter4.LockedToPart = false

    for v107, v108 in pairs(t22) do
        ParticleEmitter4[v107] = v108
    end

    ParticleEmitter4.Parent = v106

    local t23 = {
        Drag = 5,
        Texture = t3.Streak,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = NumberRange.new(90),
        Color = ColorSequence.new(v4, v5),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.6),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.35, 0.5),
        Speed = NumberRange.new(32, 48),
        SpreadAngle = Vector2.new(85, 85)
    }
    local ParticleEmitter5 = Instance.new("ParticleEmitter")

    ParticleEmitter5.Enabled = false
    ParticleEmitter5.Rate = 0
    ParticleEmitter5.LightEmission = 1
    ParticleEmitter5.LightInfluence = 0
    ParticleEmitter5.LockedToPart = false

    for v109, v110 in pairs(t23) do
        ParticleEmitter5[v109] = v110
    end

    ParticleEmitter5.Parent = v101

    local v111 = aimed(Part, p97 + Vector3.new(0, 0.8, 0))
    local t24 = {
        Acceleration = Vector3.new(0, -9, 0),
        Drag = 1.4,
        Texture = t3.Leaf,
        Color = ColorSequence.new(v7, v8),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.9),
            NumberSequenceKeypoint.new(1, 0.6)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(0.8, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(1.6, 2.4),
        Speed = NumberRange.new(9, 17),
        SpreadAngle = Vector2.new(75, 75),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-220, 220)
    }
    local ParticleEmitter6 = Instance.new("ParticleEmitter")

    ParticleEmitter6.Enabled = false
    ParticleEmitter6.Rate = 0
    ParticleEmitter6.LightEmission = 1
    ParticleEmitter6.LightInfluence = 0
    ParticleEmitter6.LockedToPart = false

    for v112, v113 in pairs(t24) do
        ParticleEmitter6[v112] = v113
    end

    ParticleEmitter6.Parent = v111

    return function() -- line: 780
        -- upvalues: ParticleEmitter (copy), ParticleEmitter2 (copy), ParticleEmitter3 (copy), ParticleEmitter4 (copy), ParticleEmitter5 (copy), ParticleEmitter6 (copy)
        ParticleEmitter:Emit(1)
        ParticleEmitter2:Emit(1)
        ParticleEmitter4:Emit(44)
        ParticleEmitter5:Emit(16)
        ParticleEmitter6:Emit(20)
        task.delay(0.14, function() -- line: 786
            -- upvalues: ParticleEmitter3 (copy)
            if ParticleEmitter3.Parent then
                ParticleEmitter3:Emit(1)
            end
        end)
    end
end

function t5.Sparkle(_, p99, p100) -- line: 794
    -- upvalues: v4 (copy), t3 (copy)
    local v114 = CFrame.new(p100)
    local Part = Instance.new("Part")

    Part.Name = "Sparkle"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v114
    Part.Parent = p99

    local t25 = {
        Drag = 3,
        Texture = t3.Sparkle,
        Color = ColorSequence.new(v4),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.6),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Lifetime = NumberRange.new(0.4, 0.7),
        Speed = NumberRange.new(4, 9),
        SpreadAngle = Vector2.new(180, 180)
    }
    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.LockedToPart = false

    for v115, v116 in pairs(t25) do
        ParticleEmitter[v115] = v116
    end

    ParticleEmitter.Parent = Part
    ParticleEmitter:Emit(12)
end

function t5.Tag(_, p102, p103, p104) -- line: 809
    -- upvalues: TweenService (copy), v9 (copy), textLabel (copy), billboard (copy)
    local v117 = CFrame.new(p103 + Vector3.new(0, 8.6, 0))
    local Part = Instance.new("Part")

    Part.Name = "Tag"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v117
    Part.Parent = p102

    local v118, v119 = billboard(Part, 12, 3.2)

    v118.MaxDistance = 140

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = v119

    local t26 = {
        textLabel(v119, 1, 0.6, p104, Color3.new(1, 1, 1)),
        (textLabel(v119, 2, 0.4, "MERGED!", v9))
    }

    TweenService:Create(UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play()

    return function() -- line: 821
        -- upvalues: UIScale (copy), t26 (copy), TweenService (copy)
        local v120 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        TweenService:Create(UIScale, v120, {
            Scale = 0.6
        }):Play()

        for _, v121 in ipairs(t26) do
            TweenService:Create(v121, v120, {
                TextTransparency = 1
            }):Play()

            local UIStroke = v121:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                TweenService:Create(UIStroke, v120, {
                    Transparency = 1
                }):Play()
            end
        end
    end
end

function t5.Flash(_, p106) -- line: 834
    -- upvalues: TweenService (copy), v4 (copy)
    local Highlight = Instance.new("Highlight")

    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillColor = Color3.new(1, 1, 1)
    Highlight.OutlineColor = v4
    Highlight.FillTransparency = 0.15
    Highlight.OutlineTransparency = 0
    Highlight.Adornee = p106
    Highlight.Parent = p106
    TweenService:Create(Highlight, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play()
end

function t5.Hopper(p107, p108, p109, p110, p111) -- line: 849
    -- upvalues: Players (copy)
    return {
        Landed = false,
        Model = p108,
        Info = p109,
        Player = p109 and Players:GetPlayerByUserId(p109.UserId),
        Scale = p108:GetScale(),
        Offset = p107:CentreOffset(p108, p110),
        Rotation = p110,
        From = p111
    }
end

function t5.PlayMerge(p112, p113) -- line: 863
    if p112.Active then
        if p112.RingSaved then
            p112:RestoreRing()
        end

        local t27 = {}

        p112.Token = t27
        p112.Merging = true
        p112:Sign()

        local function v122() -- line: 874
            -- upvalues: p112 (copy), p113 (copy), t27 (copy)
            if not (p112:CanPlayScene(p113) and p112:PlayMergeScene(p113, t27)) then
                p112:RunMerge(p113, t27)
            end
        end

        local ok, result = pcall(v122)

        if not ok then
            warn(string.format("fish_merge_play_failed: %s", (tostring(result))))

            if p112.Token == t27 then
                p112:RestoreRing()
                p112.Token = false
                p112.Merging = false

                local v123 = p112.Folder and p112.Folder:FindFirstChild("MergeFx")

                if v123 then
                    v123:Destroy()
                end

                p112:Render()
            end
        end
    end
end

function t5.CanPlayScene(p114, p115) -- line: 896
    -- upvalues: HideAll (copy), LocalPlayer (copy), t1 (copy)
    local Cutscene, ThrowCinematic = p114.Controllers.Cutscene, p114.Controllers.ThrowCinematic

    if not Cutscene or Cutscene:IsBusy() or ThrowCinematic and ThrowCinematic.Active or HideAll.IsPushed() then
        return false
    end

    local Character = LocalPlayer.Character

    if Character and Character:FindFirstChild("HumanoidRootPart") then
        for _, v124 in ipairs(t1) do
            local v125 = p115[v124]

            if v125 and v125.UserId == LocalPlayer.UserId then
                return true
            end
        end
    end

    return false
end

function t5.ClearAltars(p116) -- line: 915
    -- upvalues: t1 (copy)
    for _, v126 in ipairs(t1) do
        local v127 = p116.Shown[v126]

        p116.Shown[v126] = nil

        if v127 then
            if v127.Anchor then
                v127.Anchor:Destroy()
            end

            v127.Model:Destroy()
        end
    end
end

function t5.SceneArgs(p117, p118) -- line: 928
    -- upvalues: Players (copy), LocalPlayer (copy), t2 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), t3 (copy), setBeams (copy)
    local v128 = if not p118.Left or p118.Left.UserId ~= LocalPlayer.UserId then "Right" else "Left"
    local v129 = if v128 == "Left" then "Right" else "Left"
    local v130 = p118[v129]
    local Middle = p117.Anchors.Middle
    local t28 = {
        Station = p117.Station,
        Axis = Middle.Parent.CFrame,
        Centre = Middle.WorldPosition,
        MyAltar = p117.Anchors[v128].WorldPosition,
        TheirAltar = p117.Anchors[v129].WorldPosition,
        Mine = p118[v128],
        Theirs = v130,
        Partner = if p118.Preview then LocalPlayer elseif v130 then Players:GetPlayerByUserId(v130.UserId) else nil,
        Result = p118.Result,
        Sprite = t3,
        Colors = {
            GlowLit = v2,
            WaterLit = v3,
            Jade = v4,
            Water = v5,
            Drop = v6,
            LeafLight = v7
        },
        SetBeams = setBeams,
        ClearAltars = function() -- ClearAltars | line: 953
            -- upvalues: p117 (copy)
            p117:ClearAltars()
        end
    }

    for _, v131 in ipairs(t2) do
        t28[v131] = function(...) -- line: 958
            -- upvalues: p117 (copy), v131 (copy)
            return p117[v131](p117, ...)
        end
    end

    return t28
end

function t5.AnnounceMerge(p119, p120, p121) -- line: 965
    if p121 and p121.Granted then
        local v132 = p119:FullName({
            Type = "Fish",
            Name = p120.Result,
            Data = {
                Mutation = p121.Mutation
            }
        })

        p119.Utils.Messaging.Notification({
            Style = "Success",
            Duration = 4,
            Text = string.format("You merged a %s! (%s)", v132, p119:WeightText(p120.Result, p121.Size))
        })
    end
end

function t5.PlayMergeScene(p122, p123, p124) -- line: 977
    -- upvalues: LocalPlayer (copy)
    local FishMerge = p122.Controllers.Cutscene:PlayScene("FishMerge", p122:SceneArgs(p123))

    p122:RestoreRing()

    if p122.Token == p124 then
        if not FishMerge then
            return false
        end

        p122.Token = false
        p122.Merging = false
        p122:Render()

        local v133 = if not p123.Left or p123.Left.UserId ~= LocalPlayer.UserId then p123.Right else p123.Left

        task.delay(1.1, function() -- line: 990
            -- upvalues: p122 (copy), p123 (copy), v133 (copy)
            p122:AnnounceMerge(p123, v133)
        end)
    end

    return true
end

function t5.PreviewScene(p125) -- line: 996
    -- upvalues: LocalPlayer (copy)
    local v134 = p125.State and p125.State.Recipe

    if p125.Active and v134 and not p125:Busy() then
        task.spawn(function() -- line: 1001
            -- upvalues: p125 (copy), v134 (copy), LocalPlayer (copy)
            p125:PlayMerge({
                BusyFor = 0,
                Preview = true,
                Result = v134.Result,
                Left = {
                    Size = 1,
                    Granted = false,
                    UserId = LocalPlayer.UserId,
                    Name = v134.Left
                },
                Right = {
                    UserId = 0,
                    Size = 1,
                    Granted = false,
                    Name = v134.Right
                }
            })
        end)
    end
end

function t5.RunMerge(p126, p127, p128) -- line: 1012
    -- upvalues: RunService (copy), TweenService (copy), LocalPlayer (copy), t1 (copy), v2 (copy), v3 (copy), ease (copy), setBeams (copy)
    local Middle = p126.Anchors.Middle
    local _CFrame = Middle.Parent.CFrame
    local WorldPosition = Middle.WorldPosition
    local LookVector, RightVector = _CFrame.LookVector, _CFrame.RightVector
    local Folder = Instance.new("Folder")

    Folder.Name = "MergeFx"
    Folder.Parent = p126.Folder

    local t29 = {}

    for _, v135 in ipairs(t1) do
        local v136 = p126.Shown[v135]

        p126.Shown[v135] = nil

        if v136 and v136.Ghost then
            p126:Unshow(v136)
            v136 = nil
        end

        local v137 = p127[v135]

        if not v136 and v137 then
            v136 = p126:Display(v135, {
                Name = v137.Name,
                Mutation = v137.Mutation
            }, false)
        end

        if v136 then
            if v136.Anchor then
                v136.Anchor:Destroy()
            end

            table.insert(t29, p126:Rider(v136, v135, Folder))
        end
    end

    local v138 = CFrame.new(WorldPosition)
    local Part = Instance.new("Part")

    Part.Name = "StreamEnd"
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CFrame = v138
    Part.Parent = Folder

    local Attachment = Instance.new("Attachment")

    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), (Vector3.new(0, 0, 1)))
    Attachment.Parent = Part

    for _, v139 in ipairs(t29) do
        v139.Beams = p126:Stream(v139.From, Attachment, Folder)
        v139.Motes.Rate = 22
        v139.Motes.Enabled = true
    end

    local v140 = p126:SaveRing()
    local t30 = {}

    for v141, v142 in ipairs(v140.Glow) do
        local v143 = _CFrame:PointToObjectSpace(v142.Position)

        t30[v141] = 1.19 * ((math.atan2(v143.Y, v143.X) + 6.283185307179586) % 6.283185307179586) / 6.283185307179586 + math.random() * 0.08
    end

    local v144

    for _, v145 in ipairs(t1) do
        local v146 = p127[v145]

        if v146 and v146.UserId == LocalPlayer.UserId then
            v144 = v145
        end
    end

    local v147 = v144 or "Left"
    local v148 = if v147 == "Left" then "Right" else "Left"
    local v149 = p127[v147] or {}
    local v150 = CFrame.lookAt(Vector3.new(0, 0, 0), RightVector)
    local v151 = p126:Burst(Folder, WorldPosition, LookVector)
    local v152
    local n2 = 1
    local v153 = Vector3.new(0, 0, 0)
    local v154
    local t31 = {}
    local v155 = false
    local v156 = false
    local v157 = false
    local elapsed = os.clock()

    p126.Modules.Sound.Play({
        Name = "U9WaterRush",
        Parent = Part
    })

    local connection

    local function finish() -- line: 1085
        -- upvalues: p126 (copy), p128 (copy), Folder (copy), t29 (copy), t31 (copy), v157 (ref), connection (ref)
        if v157 then
            return
        end

        v157 = true
        connection:Disconnect()

        for _, v158 in ipairs(t29) do
            if v158.Model.Parent then
                v158.Model:Destroy()
            end
        end

        for _, v159 in ipairs(t31) do
            if v159.Model.Parent then
                v159.Model:Destroy()
            end
        end

        if p126.Token == p128 then
            p126:RestoreRing()
            p126.Token = false
            p126.Merging = false
            p126:Render()
        end

        task.delay(2.5, function() -- line: 1107
            -- upvalues: Folder (copy)
            Folder:Destroy()
        end)
    end

    local function step() -- line: 1112
        -- upvalues: p126 (copy), p127 (copy), p128 (copy), _CFrame (copy), WorldPosition (copy), Folder (copy), t29 (copy), Part (copy), v140 (copy), t30 (copy), v147 (copy), v150 (copy), v151 (copy), v152 (ref), n2 (ref), v153 (ref), v154 (ref), t31 (copy), v155 (ref), v156 (ref), elapsed (copy), finish (copy), v149 (copy), v148 (copy), TweenService (copy), LocalPlayer (copy), v2 (copy), v3 (copy), ease (copy), setBeams (copy)
        if p126.Token ~= p128 or not p126.Active then
            finish()
        else
            local v160 = os.clock() - elapsed

            if v160 <= 3.0499999999999994 then
                local Sine = Enum.EasingStyle.Sine
                local InOut = Enum.EasingDirection.InOut
                local v162 = 6.283185307179586 * TweenService:GetValue(math.clamp(v160 / 2.9999999999999996, 0, 1), Sine, InOut)
                local v163 = _CFrame * CFrame.Angles(0, 0, v162) * _CFrame:Inverse()
                local v164 = table.create(#v140.Spin)

                for v165 in ipairs(v140.Spin) do
                    v164[v165] = v163 * v140.Frames[v165]
                end

                workspace:BulkMoveTo(v140.Spin, v164, Enum.BulkMoveMode.FireCFrameChanged)
            end

            local v167 = 1 - math.clamp((v160 - 5.199999999999999) / 0.8, 0, 1)

            for v168, v169 in ipairs(v140.Glow) do
                v169.Color = v140.Colors[v169]:Lerp(v2, math.clamp((v160 - t30[v168]) / 0.25, 0, 1) * v167)
            end

            for _, v172 in ipairs(v140.Water) do
                v172.Color = v140.Colors[v172]:Lerp(v3, math.clamp((v160 - 0) / 0.6, 0, 1) * v167)
            end

            for _, v175 in ipairs(t29) do
                if v175.Model.Parent then
                    local Back = Enum.EasingStyle.Back
                    local Out = Enum.EasingDirection.Out
                    local Value = TweenService:GetValue(math.clamp(math.clamp((v160 - 0) / 0.84, 0, 1), 0, 1), Back, Out)
                    local v179 = v175.Start + Vector3.new(0, Value * 2, 0)

                    if v160 < 1.4 then
                        local v183 = math.sin(v160 * 9 + v175.Phase) * 0.20943951023931956 * math.clamp((v160 - 0) / 1.4, 0, 1)

                        v175.Model:PivotTo(v179 * CFrame.Angles(0, v183, 0))
                        setBeams(v175.Beams, (math.clamp((v160 - 0.3) / 0.6, 0, 1)))
                    else
                        if v175.Motes.Enabled then
                            v175.Motes.Enabled = false
                            v175.Trail.Enabled = true
                            v175.Drips.Rate = 30
                            v175.Drips.Enabled = true
                        end

                        local v186 = math.clamp((v160 - 1.4) / 1.2, 0, 1)
                        local Sine = Enum.EasingStyle.Sine
                        local InOut = Enum.EasingDirection.InOut
                        local Value = TweenService:GetValue(math.clamp(v186, 0, 1), Sine, InOut)
                        local v187 = v175.Start.Position + Vector3.new(0, 2, 0)
                        local v188 = v187:Lerp(WorldPosition, 0.5) + Vector3.new(0, 5, 0)
                        local v189 = v187:Lerp(v188, Value):Lerp(v188:Lerp(WorldPosition, Value), Value)
                        local v190 = (v188 - v187):Lerp(WorldPosition - v188, Value)
                        local v191 = if v190.Magnitude > 0.01 then CFrame.lookAt(v189, v189 + v190) else CFrame.new(v189) * v175.Start.Rotation
                        local Quad = Enum.EasingStyle.Quad
                        local In = Enum.EasingDirection.In
                        local Value2 = TweenService:GetValue(math.clamp(v186, 0, 1), Quad, In)

                        v175.Model:ScaleTo((math.max(v175.Scale * (1 - Value2 * 0.88), 0.01)))
                        v175.Model:PivotTo(v191)
                        v175.Follow.CFrame = CFrame.new(v189)
                        setBeams(v175.Beams, 1 - math.clamp((v160 - 2.12) / 0.48, 0, 1))
                    end
                end
            end

            if not v155 and v160 >= 2.5999999999999996 then
                v155 = true

                for _, v194 in ipairs(t29) do
                    v194.Trail.Enabled = false
                    v194.Drips.Enabled = false
                    v194.Model:Destroy()
                end

                v151()
                p126.Modules.Sound.Play({
                    Name = "U9GenJumpSplash",
                    Parent = Part
                })
                p126.Modules.Sound.Play({
                    Name = "U10GenShinySting",
                    Delay = 0.15,
                    Parent = Part
                })
                v152 = p126:BuildFish({
                    Name = p127.Result,
                    Mutation = v149.Mutation
                }, 8)

                if v152 then
                    n2 = v152:GetScale()
                    v153 = p126:CentreOffset(v152, v150)
                    v152.Name = "MergedFish"
                    v152.Parent = Folder
                    p126:Aura(v152, v149.Mutation)
                    p126:Flash(v152)
                end

                task.delay(0.3, function() -- line: 1186
                    -- upvalues: p126 (copy), p127 (copy), p128 (copy), WorldPosition (copy), Folder (copy), v154 (ref), v149 (copy)
                    if p126.Token == p128 and Folder.Parent then
                        v154 = p126:Tag(Folder, WorldPosition, p126:FullName({
                            Type = "Fish",
                            Name = p127.Result,
                            Data = {
                                Mutation = v149.Mutation
                            }
                        }))
                    end
                end)
            end

            if v152 and not v156 then
                local v197 = v160 - 2.5999999999999996
                local Back = Enum.EasingStyle.Back
                local Out = Enum.EasingDirection.Out
                local v199 = math.max(TweenService:GetValue(math.clamp(v197 / 0.7, 0, 1), Back, Out), 0.02)
                local Quad = Enum.EasingStyle.Quad
                local Out2 = Enum.EasingDirection.Out
                local v201 = 9.42477796076938 * (1 - TweenService:GetValue(math.clamp(v197 / 2, 0, 1), Quad, Out2))
                local v203 = math.sin(v197 * 1.7) * 0.25

                v152:ScaleTo(n2 * v199)
                v152:PivotTo(CFrame.new(WorldPosition + Vector3.new(0, v203, 0)) * CFrame.Angles(0, v201, 0) * v150 * CFrame.new(-v153 * v199))
            end

            if v152 and not v156 and v160 >= 5.199999999999999 then
                v156 = true

                if v154 then
                    v154()
                end

                v152:ScaleTo(n2)

                local v208 = v152

                table.insert(t31, p126:Hopper(v208, p127[v147], v150, WorldPosition))

                local v210 = p127[v148]

                if v210 then
                    local v211 = p126:BuildFish({
                        Name = p127.Result,
                        Mutation = v210.Mutation
                    }, 8)

                    if v211 then
                        v211.Name = "MergedCopy"
                        v211.Parent = Folder
                        p126:Aura(v211, v210.Mutation)
                        p126:Flash(v211)
                        table.insert(t31, p126:Hopper(v211, v210, v150, WorldPosition))
                    end
                end
            end

            if v156 then
                local v213 = math.clamp((v160 - 5.199999999999999) / 0.8, 0, 1)

                for _, v214 in ipairs(t31) do
                    if not v214.Landed then
                        local v215 = v214.Player and v214.Player.Character
                        local HumanoidRootPart = v215 and v215:FindFirstChild("HumanoidRootPart")

                        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                            local v216 = HumanoidRootPart.Position + Vector3.new(0, 1, 0)
                            local Sine = Enum.EasingStyle.Sine
                            local InOut = Enum.EasingDirection.InOut
                            local Value = TweenService:GetValue(math.clamp(v213, 0, 1), Sine, InOut)
                            local v220 = v214.From:Lerp(v216, Value) + Vector3.new(0, math.sin(v213 * 3.141592653589793) * 6, 0)
                            local v221 = (v216 - v214.From) * Vector3.new(1, 0, 1)
                            local v222 = if v221.Magnitude > 0.05 then CFrame.lookAt(Vector3.new(0, 0, 0), v221.Unit) else v214.Rotation
                            local v223 = v214.Rotation:Lerp(v222, ease(Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v213 / 0.3))
                            local Quad = Enum.EasingStyle.Quad
                            local In = Enum.EasingDirection.In
                            local v225 = 1 - TweenService:GetValue(math.clamp((v213 - 0.55) / 0.45, 0, 1), Quad, In) * 0.9

                            v214.Model:ScaleTo((math.max(v214.Scale * v225, 0.01)))
                            v214.Model:PivotTo(CFrame.new(v220) * v223 * CFrame.new(-v214.Offset * v225))

                            if v213 >= 1 then
                                v214.Landed = true
                                v214.Model:Destroy()
                                p126:Sparkle(Folder, v216)
                                p126.Modules.Sound.Play({
                                    Name = "Popping",
                                    Parent = HumanoidRootPart
                                })

                                if v214.Player == LocalPlayer then
                                    p126:AnnounceMerge(p127, v214.Info)
                                end
                            end
                        else
                            v214.Landed = true
                            p126:Fade(v214.Model, false)
                        end
                    end
                end
            end

            if v160 >= 6.099999999999999 or not v152 and v155 and v160 >= 3.0999999999999996 then
                finish()
            end
        end
    end

    connection = RunService.RenderStepped:Connect(function() -- line: 1263
        -- upvalues: finish (copy), step (copy)
        local ok, result = pcall(step)

        if not ok then
            warn(string.format("fish_merge_step_failed: %s", (tostring(result))))
            finish()
        end
    end)
end

function t5.Start(p129, p130) -- line: 1272
    -- upvalues: RunService (copy), t1 (copy)
    p129:Stop()

    local Interactable = p130:FindFirstChild("Interactable")
    local FishMerge = Interactable and Interactable:FindFirstChild("FishMerge")
    local Anchors = FishMerge and FishMerge:FindFirstChild("Anchors")

    if not Anchors then
        return
    end

    local t32 = {}

    for _, v227 in ipairs({ "Left", "Right", "Middle" }) do
        local v228 = Anchors:FindFirstChild(v227)
        local Point = v228 and v228:FindFirstChild("Point")

        if not Point or not Point:IsA("Attachment") then
            return
        end

        t32[v227] = Point
    end

    p129.Anchors = t32
    p129.Station = FishMerge
    p129.WorldKey = p130.Name
    p129.Active = true
    p129.State = false
    p129.Shown = {}
    p129.Folder = Instance.new("Folder")
    p129.Folder.Name = "FishMergeDisplay"
    p129.Folder.Parent = workspace

    for _, v229 in ipairs(t1) do
        local v230 = v229 .. "Prompt"
        local Folder = p129.Folder
        local v231 = CFrame.new(t32[v229].WorldPosition + Vector3.new(0, 2.5, 0))
        local Part = Instance.new("Part")

        Part.Name = v230
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.Transparency = 1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CFrame = v231
        Part.Parent = Folder

        local Attachment = Instance.new("Attachment")

        Attachment.Parent = Part
        p129.Prompts[v229] = p129.Modules.Interaction.Proximity.Create(function() -- line: 1302
            -- upvalues: p129 (copy), v229 (copy)
            p129:OnPrompt(v229)
        end, {
            ActionText = "Place Fish",
            ObjectText = "Fish Merge",
            MaxActivationDistance = 10,
            Parent = Attachment
        })
    end

    if not p129.Connected then
        p129.Connected = true
        p129:Remote():Connect(function(p131, p132, p133) -- line: 1313
            -- upvalues: p129 (copy)
            if p129.Active and p132 == p129.WorldKey then
                p129:OnEvent(p131, p133)
            end
        end)
    end

    p129.Idle = RunService.RenderStepped:Connect(function() -- line: 1319
        -- upvalues: p129 (copy)
        p129:Animate()
    end)
    p129.Thread = task.spawn(function() -- line: 1322
        -- upvalues: p129 (copy)
        while p129.Active do
            p129:UpdatePrompts()
            task.wait(0.25)
        end
    end)
    p129.SyncedAt = os.clock()
    p129:Remote():Fire(true, "Sync")
end

function t5.Stop(p134) -- line: 1332
    p134.Active = false
    p134.Token = false
    p134.Merging = false

    if p134.Thread then
        local Thread = p134.Thread

        p134.Thread = false

        local function v232() -- line: 1339
            -- upvalues: Thread (copy)
            task.cancel(Thread)
        end

        local ok, result = pcall(v232)

        if not ok then
            warn(string.format("fish_merge_cancel_failed: %s", (tostring(result))))
        end
    end

    if p134.Idle then
        p134.Idle:Disconnect()
        p134.Idle = false
    end

    for v233, v234 in pairs(p134.Prompts) do
        if v234 then
            v234.Clear()
        end

        p134.Prompts[v233] = nil
    end

    p134:ClosePick()
    p134:RestoreRing()
    p134.Shown = {}
    p134.State = false

    if p134.Folder then
        p134.Folder:Destroy()
        p134.Folder = false
    end

    p134.Station = false
    p134.Anchors = {}
end

return t5
