-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Decor = require(script.Parent.Decor)
local v1 = Color3.fromRGB(0, 255, 120)
local v2 = Color3.fromRGB(255, 60, 60)
local v3 = Color3.fromRGB(0, 150, 255)
local v4 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v5 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local v6 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v7 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local v8 = Color3.fromRGB(170, 170, 170)
local v9 = Color3.fromRGB(110, 255, 110)
local v10 = Color3.fromRGB(255, 90, 90)
local v11 = Color3.fromRGB(255, 255, 255)
local v12 = Color3.fromRGB(20, 20, 20)
local v13 = ColorSequence.new(Color3.fromRGB(109, 255, 93), Color3.fromRGB(0, 198, 0))
local v14 = ColorSequence.new(Color3.fromRGB(110, 205, 255), Color3.fromRGB(0, 120, 255))
local v15 = Color3.fromRGB(109, 255, 93)
local v16 = Color3.fromRGB(255, 255, 255)
local v17 = Color3.fromRGB(150, 150, 150)
local v18 = ColorSequence.new(Color3.fromRGB(205, 205, 205), Color3.fromRGB(125, 125, 125))
local t1 = {
    Active = false,
    World = false,
    Watching = false,
    SavedKeys = {},
    Dirty = false,
    ApplyPainted = false,
    Prompt = false,
    PromptInstance = false,
    Thread = false,
    Editing = false,
    Pushed = false,
    Hidden = false,
    Gui = false,
    Menu = false,
    Layout = 0,
    Draft = {},
    Models = {},
    LastValid = {},
    Prints = {},
    Keys = {},
    Outlines = {},
    Red = {},
    Bare = false,
    Lent = {},
    FootprintOf = false,
    Owned = {},
    View = "Inventory",
    Cards = {},
    Swatches = {},
    CardMotions = {},
    PlacedCards = {},
    PlacedMotions = {},
    PlacedStrokes = {},
    PlacedPending = false,
    Highlighted = false,
    CardStroke = false,
    Moving = {},
    StepConnection = false,
    SlotButtons = {},
    SlotConnections = {},
    Connections = {},
    Selected = false,
    Slot = false,
    Ghost = false,
    Slides = {},
    MenuMotion = false,
    MenuEntry = false,
    SavePulse = false,
    PuffTemplate = false,
    Tool = false,
    Drag = false,
    Tap = false,
    Pressed = false,
    Handles = false,
    Arcs = false,
    Box = false,
    HintToken = 0
}

local function newSpring(p1, p2, p3, p4) -- line: 134
    return {
        Velocity = 0,
        Value = p1,
        Target = p1,
        Omega = 6.283185307179586 / p2,
        Zeta = math.clamp(p3, 0.05, 1),
        Epsilon = p4
    }
end

local function stepSpring(p5, p6) -- line: 145
    local v19 = p5.Value - p5.Target
    local Velocity, Omega, Zeta = p5.Velocity, p5.Omega, p5.Zeta
    local v20, v21

    if Zeta >= 1 then
        local v23 = math.exp(-Omega * p6)
        local v24 = Velocity + Omega * v19

        v20 = (v19 + v24 * p6) * v23
        v21 = (Velocity - Omega * v24 * p6) * v23
    else
        local v26 = Omega * math.sqrt(1 - Zeta * Zeta)
        local v28 = math.exp(-Zeta * Omega * p6)
        local v30 = math.cos(v26 * p6)
        local v32 = math.sin(v26 * p6)

        v20 = v28 * (v19 * v30 + (Velocity + Zeta * Omega * v19) / v26 * v32)
        v21 = v28 * (Velocity * v30 - (v19 * Omega * Omega + Zeta * Omega * Velocity) / v26 * v32)
    end

    if not (math.abs(v20) < p5.Epsilon and math.abs(v21) < p5.Epsilon * Omega) then
        p5.Value = p5.Target + v20
        p5.Velocity = v21

        return false
    end

    p5.Value = p5.Target
    p5.Velocity = 0

    return true
end

local function scaled(p7, p8) -- line: 167
    return UDim2.new(p7.X.Scale * p8, p7.X.Offset * p8, p7.Y.Scale * p8, p7.Y.Offset * p8)
end

local function tint(p9, p10) -- line: 171
    local Icon = p9:FindFirstChild("Icon")
    local TextLabel = p9:FindFirstChild("TextLabel")

    if Icon then
        Icon.ImageColor3 = p10
    end

    if TextLabel then
        TextLabel.TextColor3 = p10
    end
end

local function setGradient(p11, p12) -- line: 182
    local UIGradient = p11:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        UIGradient.Color = p12
    end
end

function t1.KeyOf(p13, p14) -- line: 189
    local v33 = p13.Keys[p14]
    local v34

    if v33 and v33.X == p14.X and v33.Z == p14.Z and v33.R == p14.R then
        v34 = v33
    else
        v34 = {
            X = p14.X,
            Z = p14.Z,
            R = p14.R,
            Key = p13.Modules.Pond.PondDecor.Key(p14)
        }
        p13.Keys[p14] = v34
    end

    return v34.Key
end

function t1.PaintApply(p15) -- line: 198
    -- upvalues: v13 (copy), v18 (copy)
    if p15.Editing then
        local SavedKeys = p15.SavedKeys
        local v35 = #p15.Draft ~= #SavedKeys

        if not v35 then
            for v36, v37 in ipairs(p15.Draft) do
                if p15:KeyOf(v37) ~= SavedKeys[v36] then
                    v35 = true
                    break
                end
            end
        end

        if v35 == p15.Dirty and p15.ApplyPainted then
            return
        end

        p15.Dirty = v35
        p15.ApplyPainted = true

        local Apply = p15.Gui.Apply
        local v38 = if v35 then v13 else v18
        local UIGradient = Apply:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            UIGradient.Color = v38
        end

        p15:PaintPulse(v35)
    end
end

function t1.PaintPulse(p16, p17) -- line: 221
    -- upvalues: TweenService (copy), v7 (copy)
    if p16.SavePulse then
        p16.SavePulse:Cancel()
        p16.SavePulse = false
    end

    local Pulse = p16.Gui.Apply.Pulse

    Pulse.Scale = 1

    if p17 then
        p16.SavePulse = TweenService:Create(Pulse, v7, {
            Scale = 1.06
        })
        p16.SavePulse:Play()
    end
end

function t1.Sound(p18, p19) -- line: 234
    p18.Modules.Sound.Play({
        VolumeScale = 0.6,
        Name = p19
    })
end

function t1.ReadSaved(p20) -- line: 238
    local v39 = p20.PlayerData:Get()
    local v40 = v39 and v39.PondDecoration
    local v41 = type(v40) == "table" and v40.Layouts
    local v42 = type(v41) == "table" and v41[p20.Layout]

    if type(v42) ~= "table" then
        return
    end

    local PondDecor = p20.Modules.Pond.PondDecor
    local t2 = {}

    for _, v43 in ipairs(v42) do
        if PondDecor.ValidEntry(v43) then
            table.insert(t2, PondDecor.Key(v43))
        end
    end

    p20.SavedKeys = t2
    p20:PaintApply()
end

function t1.EnsureWatch(p21) -- line: 257
    if p21.Watching then
        return
    end

    p21.Watching = true
    p21.PlayerData:OnUpdate("PondDecoration", function() -- line: 262
        -- upvalues: p21 (copy)
        if p21.Editing then
            p21:ReadSaved()
        end
    end)
end

function t1.LockPads(p22, p23) -- line: 269
    local v44 = p22.World and p22.World:FindFirstChild("Interactable")

    if v44 then
        for _, child in ipairs(v44:GetChildren()) do
            if child:IsA("BasePart") and child:HasTag("Touch_UI") then
                child:SetAttribute("TouchDisabled", if p23 then true else nil)
            end
        end
    end
end

function t1.ClosePanel(p24) -- line: 281
    local PondLayouts = p24.UI:Get("PondLayouts")

    if PondLayouts and PondLayouts:IsOpened() then
        PondLayouts:Close()
    end
end

function t1.Connect(p25, p26, p27) -- line: 288
    table.insert(p25.Connections, p26:Connect(p27))
end

function t1.Hint(p28, p29, p30, p31) -- line: 292
    -- upvalues: v9 (copy), v10 (copy)
    p28.HintToken += 1

    local Hint = p28.Gui.Hint

    Hint.Visible = p29 ~= nil

    if not p29 then
        return
    end

    Hint.Text = p29
    Hint.TextColor3 = if p30 then v9 else v10

    if not p31 then
        local HintToken = p28.HintToken

        task.delay(2.5, function() -- line: 305
            -- upvalues: p28 (copy), Hint (copy), HintToken (copy)
            if p28.HintToken == HintToken then
                Hint.Visible = false
            end
        end)
    end
end

function t1.PlacedCounts(p32) -- line: 312
    local t3 = {}

    for _, v46 in ipairs(p32.Draft) do
        t3[v46.Name] = (t3[v46.Name] or 0) + 1
    end

    return t3
end

function t1.Available(p33, p34, p35) -- line: 320
    p35 = p35 or p33:PlacedCounts()

    return (tonumber(p33.Owned[p34]) or 0) - (p35[p34] or 0)
end

function t1.PrintOf(p36, p37) -- line: 325
    -- upvalues: Decor (copy)
    local v49 = p36.Prints[p37]
    local v50

    if v49 and v49.X == p37.X and v49.Z == p37.Z and v49.R == p37.R then
        v50 = v49
    else
        local v51 = p36.Modules.Pond.PondDecor.EntryFootprint(p37, Decor.Site)

        v50 = {
            X = p37.X,
            Z = p37.Z,
            R = p37.R,
            Footprint = v51 or false
        }
        p36.Prints[p37] = v50
    end

    return v50.Footprint or nil
end

function t1.Footprint(p38, p39, p40) -- line: 335
    -- upvalues: Decor (copy)
    local Site = Decor.Site

    return p38:PrintOf(p39) or p38.Modules.Pond.PondDecor.Footprint(p39.Name, Site.Origin.X + p39.X, Site.Origin.Z + p39.Z, p39.R, p40 or Site.Origin.Y)
end

function t1.Fits(p41, p42) -- line: 341
    -- upvalues: Decor (copy)
    return (p41.Modules.Pond.PondDecor.Fits(p41.Draft[p42], p42, p41.Draft, Decor.Site, p41.FootprintOf))
end

function t1.Borrow(p43, p44) -- line: 345
    local v52 = p43.Lent[p43:KeyOf(p44)]

    return v52 and table.remove(v52)
end

function t1.SpawnModel(p45, p46) -- line: 350
    -- upvalues: Decor (copy), v8 (copy)
    local v53 = p45.Draft[p46]
    local v54 = p45:Footprint(v53)
    local v55 = p45:Borrow(v53) or v54 and p45.Modules.Pond.PondDecor.Build(v53, v54)

    if v55 then
        v55.Hitbox.CanQuery = true
        v55.Hitbox.CanTouch = false

        local SelectionBox = Instance.new("SelectionBox")

        SelectionBox.Name = "Outline"
        SelectionBox.Color3 = v8
        SelectionBox.LineThickness = 0.04
        SelectionBox.SurfaceTransparency = 1
        SelectionBox.Adornee = v55.Hitbox
        SelectionBox.Parent = v55
        p45.Outlines[v55] = SelectionBox
        v55.Parent = Decor.Folder
    end

    p45.Models[p46] = v55 or false
    p45.LastValid[p46] = {
        X = v53.X,
        Z = v53.Z,
        R = v53.R,
        Bottom = v54 and v54.Bottom
    }
end

function t1.StopSlide(p47, p48) -- line: 371
    local v56 = p47.Slides[p48]

    if not v56 then
        return
    end

    p47.Slides[p48] = nil
    v56.Tween:Cancel()
    v56.Value:Destroy()
    p48:PivotTo(v56.Target)
end

function t1.Slide(p49, p50, p51, p52) -- line: 382
    -- upvalues: TweenService (copy), v5 (copy), v6 (copy)
    p49:StopSlide(p50)

    local Pivot = p50:GetPivot()
    local v58 = if p52 then 0 else math.min(1.5, (Pivot.Position - p51.Position).Magnitude * 0.15)
    local v57 = if p52 then Pivot + Vector3.new(0, 2, 0) else p51
    local NumberValue = Instance.new("NumberValue")

    NumberValue.Changed:Connect(function(p53) -- line: 388
        -- upvalues: p50 (copy), Pivot (copy), v57 (copy), v58 (copy)
        p50:PivotTo(v57:Lerp(Pivot, p53) + Vector3.new(0, math.sin(p53 * 3.141592653589793) * v58, 0))
    end)

    local tween = TweenService:Create(NumberValue, if p52 then v6 else v5, {
        Value = 1
    })
    local t5 = {
        Tween = tween,
        Value = NumberValue,
        Target = Pivot
    }

    p49.Slides[p50] = t5
    p50:PivotTo(v57)
    tween.Completed:Connect(function(p54) -- line: 395
        -- upvalues: p49 (copy), p50 (copy), NumberValue (copy), t5 (copy)
        if p49.Slides[p50] ~= t5 then
            return
        end

        p49.Slides[p50] = nil
        NumberValue:Destroy()

        if p54 == Enum.PlaybackState.Completed then
            p49:Land(p50)
        end
    end)
    tween:Play()
end

function t1.Land(p55, p56) -- line: 408
    -- upvalues: Debris (copy)
    p55:Sound("U11GenThud")

    local Hitbox = p56:FindFirstChild("Hitbox")

    if Hitbox and p55.PuffTemplate then
        local clone = p55.PuffTemplate:Clone()

        clone.Position = Vector3.new(0, 0.2 - Hitbox.Size.Y / 2, 0)
        clone.Parent = Hitbox

        local Puff = clone.Puff

        Puff:Emit((math.clamp(math.round(Hitbox.Size.X + Hitbox.Size.Z), 8, 24)))
        Debris:AddItem(clone, Puff.Lifetime.Max + 0.2)
    end
end

function t1.Forget(p57, p58) -- line: 422
    p57:StopSlide(p58)
    p57.Outlines[p58] = nil
    p57.Red[p58] = nil
    p58:Destroy()
end

function t1.Rebuild(p59, p60) -- line: 429
    local v67 = p59.Models[p60]

    if v67 then
        p59:Forget(v67)
    end

    p59.Drag = false
    p59:SpawnModel(p60)
    p59:Adorn()
end

function t1.Adorn(p61) -- line: 439
    local v68 = p61.Selected and p61.Models[p61.Selected] or false
    local Hitbox = if v68 then v68:FindFirstChild("Hitbox") else nil
    local Handles = p61.Handles

    if p61.Tool ~= "Move" or p61.Ghost then
        Handles.Adornee = nil
    else
        Handles.Adornee = Hitbox
    end

    local Arcs = p61.Arcs

    if p61.Tool ~= "Rotate" or p61.Ghost then
        Arcs.Adornee = nil
    else
        Arcs.Adornee = Hitbox
    end

    p61.Box.Adornee = Hitbox
    p61.Menu.Adornee = Hitbox
    p61.Menu.Enabled = Hitbox ~= nil

    local v69 = Hitbox and p61.Draft[p61.Selected] or false

    if v69 and v69 ~= p61.MenuEntry then
        p61:PopCard(p61.MenuMotion)
    end

    p61.MenuEntry = v69

    if v68 == p61.Bare then
        return
    end

    local v70 = p61.Bare and p61.Outlines[p61.Bare]

    if v70 then
        v70.Visible = true
    end

    local v71 = v68 and p61.Outlines[v68]

    if v71 then
        v71.Visible = false
    end

    p61.Bare = v68
end

function t1.Moved(p62, p63) -- line: 466
    -- upvalues: v1 (copy), v2 (copy)
    local PondDecor = p62.Modules.Pond.PondDecor
    local v72 = p62.Draft[p63]
    local v73 = p62.Models[p63]
    local v74 = p62.LastValid[p63]
    local v75 = p62:Footprint(v72, v74 and v74.Bottom)

    if v73 then
        p62:StopSlide(v73)
        PondDecor.Place(v73, v75)
    end

    local v76 = p62:Fits(p63)

    if v76 then
        p62.LastValid[p63] = {
            X = v72.X,
            Z = v72.Z,
            R = v72.R,
            Bottom = v75.Bottom
        }
        p62:Hint(nil)
    else
        p62:Hint("Can't place here", false, true)
    end

    local Box = p62.Box

    if v76 then
        Box.Color3 = v1
    else
        Box.Color3 = v2
    end

    p62:PaintApply()

    return v76
end

function t1.Grab(p64) -- line: 488
    local Selected = p64.Selected
    local v77 = Selected and p64.Draft[Selected]

    if v77 then
        p64.Drag = {
            Index = Selected,
            X = v77.X,
            Z = v77.Z,
            R = v77.R,
            Input = p64.Pressed
        }
    end
end

function t1.Release(p65) -- line: 496
    if p65.Drag then
        p65.Drag = false
        p65:PaintValidity()
    end
end

function t1.Misplaced(p66, p67) -- line: 504
    local v78 = p66.Draft[p67]
    local v79 = p66.LastValid[p67]

    if v79 == nil then
        return false
    end

    if v78.X == v79.X and v78.Z == v79.Z then
        return v78.R ~= v79.R
    end

    return true
end

function t1.PaintValidity(p68) -- line: 509
    for v80, v81 in ipairs(p68.Draft) do
        local v82

        if p68:Misplaced(v80) then
            if p68:Fits(v80) then
                local v83 = p68:Footprint(v81)
                local LastValid = p68.LastValid
                local t6 = {
                    X = v81.X,
                    Z = v81.Z,
                    R = v81.R,
                    Bottom = v83 and v83.Bottom
                }

                v82 = false
                LastValid[v80] = t6
            else
                v82 = true
            end
        else
            v82 = false
        end

        p68:PaintOutline(p68.Models[v80], v82)
    end
end

function t1.PaintOutline(p69, p70, p71) -- line: 524
    -- upvalues: v2 (copy), v8 (copy)
    if not p70 or p69.Red[p70] == true == p71 then
        return
    end

    local Red = p69.Red

    if p71 then
        Red[p70] = true
    else
        Red[p70] = nil
    end

    local v84 = p69.Outlines[p70]

    if v84 then
        if p71 then
            v84.Color3 = v2
        else
            v84.Color3 = v8
        end
    end
end

function t1.Settle(p72) -- line: 535
    local t7 = {}

    for v85, v86 in ipairs(p72.Draft) do
        if p72:Misplaced(v85) and not p72:Fits(v85) then
            local v87 = p72:Riders(v86)
            local v88 = p72.LastValid[v85]
            local X, Z, R = v88.X, v88.Z, v88.R

            v86.X = X
            v86.Z = Z
            v86.R = R
            p72:Carry(v87, v86.X, v86.Z)
            table.insert(t7, v85)
        end
    end

    local v89

    for _, v90 in ipairs(t7) do
        local v91 = p72.Draft[v90]

        if not p72:Fits(v90) then
            local v92 = p72:FreeSpot(v91.Name, v91.R, v91.X, v91.Z, v90)

            if v92 then
                local X, Z = v92.X, v92.Z

                v91.X = X
                v91.Z = Z
            else
                v89 = v89 or v90
            end
        end

        p72:Moved(v90)
    end

    p72:PaintValidity()

    if not v89 then
        return true, #t7
    end

    p72:Select(v89)
    p72:Hint("No free space nearby")

    return false, #t7
end

function t1.PaintTools(p73) -- line: 568
    -- upvalues: v15 (copy), v16 (copy)
    local Back = p73.Menu.Back
    local v93 = p73.Selected and p73.Draft[p73.Selected]
    local Color = Back.Color

    if v93 then
        Color.Visible = #p73.Modules.Pond.PondDecor.Slots(v93.Name) > 0
    else
        Color.Visible = false
    end

    local Select = Back.Select
    local v94 = if p73.Ghost then v15 else v16
    local Icon = Select:FindFirstChild("Icon")
    local TextLabel = Select:FindFirstChild("TextLabel")

    if Icon then
        Icon.ImageColor3 = v94
    end

    if TextLabel then
        TextLabel.TextColor3 = v94
    end

    local Move = Back.Move
    local v95 = if p73.Tool ~= "Move" or p73.Ghost then v16 else v15
    local Icon2 = Move:FindFirstChild("Icon")
    local TextLabel2 = Move:FindFirstChild("TextLabel")

    if Icon2 then
        Icon2.ImageColor3 = v95
    end

    if TextLabel2 then
        TextLabel2.TextColor3 = v95
    end

    local Rotate = Back.Rotate
    local v96 = if p73.Tool ~= "Rotate" or p73.Ghost then v16 else v15
    local Icon3 = Rotate:FindFirstChild("Icon")
    local TextLabel3 = Rotate:FindFirstChild("TextLabel")

    if Icon3 then
        Icon3.ImageColor3 = v96
    end

    if TextLabel3 then
        TextLabel3.TextColor3 = v96
    end

    local Color2 = Back.Color
    local v97 = if p73.Gui.Colors.Visible then v15 else v16
    local Icon4 = Color2:FindFirstChild("Icon")
    local TextLabel4 = Color2:FindFirstChild("TextLabel")

    if Icon4 then
        Icon4.ImageColor3 = v97
    end

    if TextLabel4 then
        TextLabel4.TextColor3 = v97
    end
end

function t1.PaintCount(p74) -- line: 578
    p74.Gui.Top.Count.Text = string.format("[%d/%d]", #p74.Draft, p74.Config.PondDecorConfig.MaxPerLayout)
end

function t1.Select(p75, p76) -- line: 582
    p75:DropGhost()

    if p75.Drag then
        p75:Release()
    end

    p75.Selected = p76 or false
    p75.Slot = false
    p75.Gui.Colors.Visible = false
    p75:Adorn()
    p75:PaintTools()
    p75:PaintHighlight()

    if p76 then
        p75:Moved(p76)
    else
        p75:Hint(nil)
    end
end

function t1.Pick(p77, p78) -- line: 600
    local t8 = {}

    for _, v98 in ipairs(p77.Models) do
        local Hitbox = v98 and v98:FindFirstChild("Hitbox")

        if Hitbox then
            table.insert(t8, Hitbox)
        end
    end

    local v99 = RaycastParams.new()

    v99.FilterType = Enum.RaycastFilterType.Include
    v99.FilterDescendantsInstances = t8

    local v100 = workspace.CurrentCamera:ScreenPointToRay(p78.X, p78.Y)
    local v101 = workspace:Raycast(v100.Origin, v100.Direction * 600, v99)
    local v102

    if v101 then
        for v103, v104 in ipairs(p77.Models) do
            if v104 and v101.Instance == v104:FindFirstChild("Hitbox") then
                v102 = v103
                break
            end
        end
    end

    p77:Select(v102)

    if v102 then
        p77:Sound("BubblePop")
    end
end

function t1.GroundAt(_, p80) -- line: 628
    -- upvalues: Players (copy), Decor (copy)
    local t9 = {
        Decor.Folder
    }

    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(t9, player.Character)
        end
    end

    local v105 = RaycastParams.new()

    v105.FilterType = Enum.RaycastFilterType.Exclude
    v105.FilterDescendantsInstances = t9
    v105.RespectCanCollide = true

    local v106 = workspace.CurrentCamera:ScreenPointToRay(p80.X, p80.Y)
    local v107 = workspace:Raycast(v106.Origin, v106.Direction * 600, v105)

    return v107 and v107.Position
end

function t1.TrailAttachment(_, p82) -- line: 644
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "DecorTrail"
    Attachment.CFrame = CFrame.fromMatrix(Vector3.new(0, 0.3 - p82.Size.Y / 2, 0), Vector3.new(0, 1, 0), (Vector3.new(1, 0, 0)))
    Attachment.Parent = p82

    return Attachment
end

function t1.BuildTrail(p83) -- line: 652
    local Ghost = p83.Ghost
    local v109 = p83.Models[Ghost.Index]
    local Tutorial = p83.Modules.World.PrefabFolder.Get("Tutorial")
    local Beam = Tutorial and Tutorial:FindFirstChild("Beam")

    if v109 and Beam then
        local v110 = p83:TrailAttachment(v109.Hitbox)
        local clone = Beam:Clone()

        clone.Width0 = 0.8
        clone.Width1 = 0.8
        clone.Attachment0 = p83:TrailAttachment(Ghost.Model.Hitbox)
        clone.Attachment1 = v110
        clone.Parent = Ghost.Model
        Ghost.Trail = {
            Start = v110,
            Beam = clone
        }
    end
end

function t1.CheckGhost(p84, p85) -- line: 669
    -- upvalues: Decor (copy), v1 (copy), v2 (copy), v13 (copy), v16 (copy), v17 (copy), v18 (copy)
    local Ghost = p84.Ghost

    Ghost.Fits = p84.Modules.Pond.PondDecor.Fits(Ghost.Entry, Ghost.Index or 0, p84.Draft, Decor.Site, p84.FootprintOf)

    local v111 = if Ghost.Fits then v1 else v2

    for _, v112 in ipairs(Ghost.Parts) do
        v112.Color = v111
    end

    local Trail = Ghost.Trail

    if Trail then
        local WorldPosition = Trail.Start.WorldPosition
        local v113 = Vector2.new(p85.X - WorldPosition.X, p85.Z - WorldPosition.Z).Magnitude * 0.25

        Trail.Beam.Color = ColorSequence.new(v111)

        local Beam, Beam2 = Trail.Beam, Trail.Beam
        local v114 = -v113

        Beam.CurveSize0 = v113
        Beam2.CurveSize1 = v114
    end

    local Circle = p84.Gui.Place.Content.Confirm.Circle
    local v115 = if Ghost.Fits then v13 else v18
    local UIGradient = Circle:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        UIGradient.Color = v115
    end

    local Icon = Circle.Icon

    if Ghost.Fits then
        Icon.ImageColor3 = v16
    else
        Icon.ImageColor3 = v17
    end

    if Ghost.Fits then
        p84:Hint(nil)
    else
        p84:Hint("Can't place here", false, true)
    end
end

function t1.BeginGhost(p86, p87, p88) -- line: 693
    -- upvalues: Decor (copy)
    p86:Select(p88)

    local PondDecor = p86.Modules.Pond.PondDecor
    local v116 = p86:Footprint(p87)
    local v117 = v116 and PondDecor.Build(p87, v116)

    if not v117 then
        return
    end

    local t10 = {}

    for _, descendant in ipairs(v117:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
            descendant.CastShadow = false

            if descendant.Name ~= "Hitbox" and descendant.Transparency < 1 then
                descendant.Material = Enum.Material.SmoothPlastic
                descendant.Transparency = 0.5

                if descendant:IsA("MeshPart") then
                    descendant.TextureID = ""
                elseif descendant:IsA("UnionOperation") then
                    descendant.UsePartColor = true
                end

                table.insert(t10, descendant)
            end
        elseif descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance") then
            descendant:Destroy()
        end
    end

    v117.Parent = Decor.Folder

    local CFrameValue = Instance.new("CFrameValue")

    CFrameValue.Value = v117:GetPivot()
    CFrameValue.Changed:Connect(function(p89) -- line: 723
        -- upvalues: v117 (copy)
        v117:PivotTo(p89)
    end)
    p86.Ghost = {
        Tween = false,
        Fits = false,
        Ground = nil,
        Trail = false,
        Index = p88 or false,
        Entry = p87,
        Model = v117,
        Parts = t10,
        Value = CFrameValue
    }

    if p88 then
        p86:BuildTrail()
    end

    p86.Gui.Place.Visible = true
    p86:Adorn()
    p86:PaintTools()
    p86:CheckGhost(v116)
end

function t1.AimGhost(p90) -- line: 736
    -- upvalues: TweenService (copy), v4 (copy)
    local Ghost = p90.Ghost
    local v118 = p90:Footprint(Ghost.Entry, Ghost.Ground)

    if not v118 then
        return
    end

    local Model = Ghost.Model
    local Pivot = Model:GetPivot()

    p90.Modules.Pond.PondDecor.Place(Model, v118)

    local Pivot2 = Model:GetPivot()

    Model:PivotTo(Pivot)

    if Ghost.Tween then
        Ghost.Tween:Cancel()
    end

    Ghost.Tween = TweenService:Create(Ghost.Value, v4, {
        Value = Pivot2
    })
    Ghost.Tween:Play()
    p90:CheckGhost(v118)
end

function t1.HostAt(p91, p92, p93) -- line: 755
    local v119 = p91.Config.PondDecorConfig.Mounts[p93]
    local t11 = {}
    local t12 = {}

    for v120, v121 in ipairs(p91.Models) do
        local v122 = v121 and p91.Draft[v120].Name == v119.On and v121:FindFirstChild("Hitbox")

        if v122 then
            table.insert(t11, v122)
            t12[v122] = v120
        end
    end

    local v123 = RaycastParams.new()

    v123.FilterType = Enum.RaycastFilterType.Include
    v123.FilterDescendantsInstances = t11

    local v124 = workspace.CurrentCamera:ScreenPointToRay(p92.X, p92.Y)
    local v125 = workspace:Raycast(v124.Origin, v124.Direction * 600, v123)

    return v125 and t12[v125.Instance]
end

function t1.MountGhostAt(p94, p95) -- line: 773
    local Ghost = p94.Ghost
    local v126 = p94:HostAt(p95, Ghost.Entry.Name)

    if not v126 then
        p94:Hint(p94.Config.PondDecorConfig.Messages.Mount, false)
        p94:Sound("Error")

        return
    end

    local v127 = p94.Draft[v126]
    local Entry, Entry2 = Ghost.Entry, Ghost.Entry
    local X, Z = v127.X, v127.Z

    Entry.X = X
    Entry2.Z = Z
    Ghost.Ground = nil
    p94:AimGhost()
end

function t1.NearestHost(p96, p97, p98, p99) -- line: 787
    local v128 = p96.Config.PondDecorConfig.Mounts[p97]
    local n1 = 6.25
    local v129

    for _, v130 in ipairs(p96.Draft) do
        if v130.Name == v128.On then
            local v131 = (v130.X - p98) ^ 2 + (v130.Z - p99) ^ 2

            if v131 < n1 then
                n1 = v131
                v129 = v130
            end
        end
    end

    return v129
end

function t1.FreeHost(p100, p101, p102, p103, p104, p105) -- line: 801
    -- upvalues: Decor (copy)
    local PondDecor = p100.Modules.Pond.PondDecor
    local v132 = p100.Config.PondDecorConfig.Mounts[p101]
    local t13 = {}

    for _, v133 in ipairs(p100.Draft) do
        if v133.Name == v132.On then
            table.insert(t13, v133)
        end
    end

    table.sort(t13, function(p106, p107) -- line: 810
        -- upvalues: p103 (copy), p104 (copy)
        return (p106.X - p103) ^ 2 + (p106.Z - p104) ^ 2 < (p107.X - p103) ^ 2 + (p107.Z - p104) ^ 2
    end)

    for _, v134 in ipairs(t13) do
        local t14 = {
            Name = p101,
            X = v134.X,
            Z = v134.Z,
            R = p102
        }
        local v135 = PondDecor.Fits(t14, p105 or 0, p100.Draft, Decor.Site, p100.FootprintOf)

        p100.Prints[t14] = nil

        if v135 then
            return t14
        end
    end

    return nil
end

function t1.Riders(p108, p109) -- line: 824
    local PondDecor = p108.Modules.Pond.PondDecor
    local t15 = {}

    for v136, v137 in ipairs(p108.Draft) do
        if v137 ~= p109 and PondDecor.Host(v137, { p109 }) then
            table.insert(t15, v136)
        end
    end

    return t15
end

function t1.Carry(p110, p111, p112, p113, p114) -- line: 835
    for _, v138 in ipairs(p111) do
        local v139 = p110.Models[v138]
        local v140 = v139 and v139:GetPivot()
        local v141 = p110.Draft[v138]

        v141.X = p112
        v141.Z = p113
        p110:Moved(v138)

        if p114 and v139 then
            p110:Slide(v139, v140, false)
        end
    end
end

function t1.PlaceGhostAt(p115, p116) -- line: 848
    -- upvalues: Decor (copy)
    if p115.Config.PondDecorConfig.Mounts[p115.Ghost.Entry.Name] then
        p115:MountGhostAt(p116)
    else
        local v142 = p115:GroundAt(p116)

        if v142 then
            local PondDecor = p115.Modules.Pond.PondDecor
            local MoveSnap = p115.Config.PondDecorConfig.MoveSnap
            local Origin = Decor.Site.Origin
            local Ghost = p115.Ghost

            Ghost.Entry.X = PondDecor.Snap(v142.X - Origin.X, MoveSnap)
            Ghost.Entry.Z = PondDecor.Snap(v142.Z - Origin.Z, MoveSnap)
            Ghost.Ground = v142.Y
            p115:AimGhost()
        end
    end
end

function t1.Turn(p117) -- line: 867
    local Ghost = p117.Ghost

    if Ghost then
        Ghost.Entry.R = p117.Modules.Pond.PondDecor.SnapYaw(Ghost.Entry.R + p117.Config.PondDecorConfig.RotateStep)
        p117:AimGhost()
    end
end

function t1.StartGhost(p118) -- line: 876
    local Selected = p118.Selected
    local v143 = Selected and p118.Draft[Selected]

    if not v143 or p118.Ghost then
        return
    end

    p118.Tool = false
    p118:BeginGhost(p118.Modules.Pond.PondDecor.Clean(v143), Selected)
    p118:Sound("BubblePop")
end

function t1.SetTool(p119, p120) -- line: 886
    if p119.Selected then
        if p119.Tool ~= p120 or p119.Ghost then
            p119.Tool = p120
        else
            p119.Tool = false
        end

        p119:Select(p119.Selected)
        p119:Sound("BubblePop")
    end
end

function t1.CancelGhost(p121) -- line: 895
    local Ghost = p121.Ghost

    p121:Select(Ghost and Ghost.Index or nil)

    if Ghost then
        p121:Sound("SwishReverse")
    end
end

function t1.Confirm(p122) -- line: 903
    local Ghost = p122.Ghost

    if Ghost then
        if Ghost.Fits then
            local Entry, Index = Ghost.Entry, Ghost.Index
            local v144 = Index and p122.Models[Index]
            local v145 = if v144 then v144:GetPivot() else nil
            local v146 = {}

            if Index then
                local v147 = p122.Draft[Index]

                v146 = p122:Riders(v147)

                local X, Z, R = Entry.X, Entry.Z, Entry.R

                v147.X = X
                v147.Z = Z
                v147.R = R
            else
                local PondDecorConfig = p122.Config.PondDecorConfig

                if #p122.Draft >= PondDecorConfig.MaxPerLayout then
                    p122:Select(nil)
                    p122:Hint(PondDecorConfig.Messages.Full)

                    return
                end

                if p122:Available(Entry.Name) <= 0 then
                    p122:Select(nil)

                    return
                end

                table.insert(p122.Draft, Entry)
                Index = #p122.Draft
                p122:SpawnModel(Index)
                p122:PaintStrip()
                p122:PaintCount()
            end

            p122:Select(Index)
            p122:PaintValidity()

            local v148 = p122.Models[Index]

            if v148 then
                p122:Slide(v148, v145 or v148:GetPivot(), v145 == nil)
            end

            p122:Carry(v146, Entry.X, Entry.Z, true)
            p122:PaintValidity()
        else
            p122:Sound("Error")
        end
    end
end

function t1.DropGhost(p123) -- line: 948
    local Ghost = p123.Ghost

    if not Ghost then
        return
    end

    p123.Ghost = false

    if Ghost.Tween then
        Ghost.Tween:Cancel()
    end

    Ghost.Value:Destroy()
    Ghost.Model:Destroy()

    if Ghost.Trail then
        Ghost.Trail.Start:Destroy()
    end

    p123.Prints[Ghost.Entry] = nil
    p123.Gui.Place.Visible = false
    p123:Hint(nil)
end

function t1.Collides(p124, p125, p126) -- line: 967
    -- upvalues: Decor (copy)
    local PondDecor = p124.Modules.Pond.PondDecor

    if PondDecor.Blocked(p125, Decor.Site) then
        return true
    end

    for _, v149 in ipairs(p126) do
        if PondDecor.Overlaps(p125, v149) then
            return true
        end
    end

    return false
end

function t1.FreeSpot(p127, p128, p129, p130, p131, p132) -- line: 980
    -- upvalues: Decor (copy)
    if p127.Config.PondDecorConfig.Mounts[p128] then
        return p127:FreeHost(p128, p129, p130, p131, p132)
    end

    local PondDecor = p127.Modules.Pond.PondDecor
    local MoveSnap = p127.Config.PondDecorConfig.MoveSnap
    local t16 = {}

    for v150, v151 in ipairs(p127.Draft) do
        if v150 ~= p132 then
            local v152 = p127:PrintOf(v151)

            if v152 then
                table.insert(t16, v152)
            end
        end
    end

    local n2 = 0

    for i = 0, 30, 1.5 do
        local v155 = math.max(1, (math.floor(6.283185307179586 * i / 1.5)))

        for j = 0, v155 - 1 do
            n2 += 1

            if n2 > 800 then
                return nil
            end

            local v156 = j / v155 * 3.141592653589793 * 2
            local t17 = {
                Name = p128,
                X = PondDecor.Snap(p130 + math.cos(v156) * i, MoveSnap),
                Z = PondDecor.Snap(p131 + math.sin(v156) * i, MoveSnap),
                R = p129
            }
            local v157 = PondDecor.EntryFootprint(t17, Decor.Site)

            if v157 and not p127:Collides(v157, t16) then
                return t17
            end
        end
    end

    return nil
end

function t1.Add(p133, p134) -- line: 1019
    -- upvalues: Players (copy), Decor (copy)
    local PondDecorConfig = p133.Config.PondDecorConfig

    if #p133.Draft >= PondDecorConfig.MaxPerLayout then
        p133:Hint(PondDecorConfig.Messages.Full)
    elseif not (p133:Available(p134) <= 0) then
        local Origin = Decor.Site.Origin
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v158 = if HumanoidRootPart then HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 8 else Origin
        local PondDecor = p133.Modules.Pond.PondDecor
        local v159 = v158.X - Origin.X
        local v160 = v158.Z - Origin.Z

        p133:BeginGhost(p133:FreeSpot(p134, 0, v159, v160) or {
            R = 0,
            Name = p134,
            X = PondDecor.Snap(v159, PondDecorConfig.MoveSnap),
            Z = PondDecor.Snap(v160, PondDecorConfig.MoveSnap)
        })
        p133:Sound("BubblePop")
    end
end

function t1.Drop(p135, p136) -- line: 1040
    local v161 = table.remove(p135.Models, p136)

    if v161 then
        p135:Forget(v161)
    end

    local v162 = table.remove(p135.Draft, p136)

    p135.Prints[v162] = nil
    p135.Keys[v162] = nil
    table.remove(p135.LastValid, p136)
end

function t1.Remove(p137) -- line: 1051
    local Selected = p137.Selected

    if not Selected then
        return
    end

    p137:Select(nil)

    local v163 = p137:Riders(p137.Draft[Selected])

    table.insert(v163, Selected)
    table.sort(v163, function(p138, p139) -- line: 1059
        return p139 < p138
    end)

    for _, v164 in ipairs(v163) do
        p137:Drop(v164)
    end

    p137:PaintValidity()
    p137:PaintStrip()
    p137:PaintCount()
    p137:PaintApply()
end

function t1.PaintColors(p140) -- line: 1071
    -- upvalues: v11 (copy), v12 (copy), v14 (copy), v18 (copy)
    local v165 = p140.Selected and p140.Draft[p140.Selected]

    if not v165 then
        return
    end

    local Slots = p140.Gui.Colors.Slots

    for _, v166 in ipairs(p140.SlotConnections) do
        v166:Disconnect()
    end

    table.clear(p140.SlotConnections)

    for _, v167 in ipairs(p140.SlotButtons) do
        v167:Destroy()
    end

    table.clear(p140.SlotButtons)

    for v168, v169 in ipairs(p140.Modules.Pond.PondDecor.Slots(v165.Name)) do
        local clone = Slots.SlotTemplate:Clone()

        clone.Name = "Slot"
        clone.Visible = true
        clone.LayoutOrder = v168
        clone.TextLabel.Text = string.gsub(v169, "Color$", "")

        local v170 = if v169 == p140.Slot then v14 else v18
        local UIGradient = clone:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            UIGradient.Color = v170
        end

        clone.Parent = Slots
        table.insert(p140.SlotButtons, clone)
        table.insert(p140.SlotConnections, clone.MouseButton1Click:Connect(function() -- line: 1094
            -- upvalues: p140 (copy), v169 (copy)
            p140.Slot = v169
            p140:PaintColors()
        end))
    end

    local v172 = v165.Colors and v165.Colors[p140.Slot]

    for v173, v174 in ipairs(p140.Swatches) do
        local UIStroke = v174.UIStroke

        if v173 == v172 then
            UIStroke.Color = v11
        else
            UIStroke.Color = v12
        end
    end
end

function t1.ToggleColors(p141) -- line: 1105
    local v175 = p141.Selected and p141.Draft[p141.Selected]

    if not v175 then
        return
    end

    if p141.Ghost then
        p141:CancelGhost()
    end

    local v176 = p141.Modules.Pond.PondDecor.Slots(v175.Name)

    if #v176 == 0 then
        return
    end

    local Colors = p141.Gui.Colors

    Colors.Visible = not Colors.Visible

    if Colors.Visible then
        if not table.find(v176, p141.Slot) then
            p141.Slot = v176[1]
        end

        p141:PaintColors()
    end

    p141:PaintTools()
end

function t1.SetColor(p142, p143) -- line: 1128
    local Selected = p142.Selected
    local v177 = Selected and p142.Draft[Selected]

    if not (v177 and p142.Slot) then
        return
    end

    if p143 then
        v177.Colors = v177.Colors or {}
        v177.Colors[p142.Slot] = p143
        p142.Keys[v177] = nil

        local v178 = p142.Models[Selected]

        if v178 then
            p142.Modules.Pond.PondDecor.Paint(v178, {
                [p142.Slot] = p143
            })
        end
    elseif v177.Colors then
        v177.Colors[p142.Slot] = nil

        if next(v177.Colors) == nil then
            v177.Colors = nil
        end

        p142.Keys[v177] = nil
        p142:Rebuild(Selected)
    end

    p142:RefreshThumbnail(v177)
    p142:PaintColors()
    p142:PaintApply()
end

function t1.Thumbnail(p144, p145, p146, p147) -- line: 1155
    local v179 = p144.Content.Item.Decoration.Items[p146]

    v179 = v179 and v179.Icons and v179.Icons.Default

    if v179 then
        p145.Image = v179
    else
        local v180 = p144.Modules.Pond.PondDecor.Prefab(p146)

        if v180 then
            local ViewportFrame = Instance.new("ViewportFrame")

            ViewportFrame.Name = "Render"
            ViewportFrame.Size = UDim2.fromScale(1, 1)
            ViewportFrame.BackgroundTransparency = 1
            ViewportFrame.Ambient = Color3.fromRGB(200, 200, 200)
            ViewportFrame.LightColor = Color3.fromRGB(255, 255, 255)
            ViewportFrame.LightDirection = Vector3.new(-1, -1, -1)
            ViewportFrame.Parent = p145

            local clone = v180:Clone()

            p144.Modules.Pond.PondDecor.Paint(clone, p147)
            clone:PivotTo(CFrame.new())
            clone.Parent = ViewportFrame

            local BoundingBox, BoundingBox2 = clone:GetBoundingBox()
            local Camera = Instance.new("Camera")

            Camera.FieldOfView = 40

            local v181 = BoundingBox2.Magnitude / 2 / 0.36397023426620234 * 1.05

            Camera.CFrame = CFrame.lookAt(BoundingBox.Position + (Vector3.new(1, 0.6, 1.4)).Unit * v181, BoundingBox.Position)
            Camera.Parent = ViewportFrame
            ViewportFrame.CurrentCamera = Camera
        end
    end
end

function t1.ApplyCard(_, p149) -- line: 1187
    if p149.Scales then
        for _, v182 in ipairs(p149.Scales) do
            v182.Scale = math.max(p149.Scale.Value, 0)
        end
    else
        local Home = p149.Home

        p149.Content.Position = UDim2.new(Home.X.Scale, Home.X.Offset, Home.Y.Scale - p149.Lift.Value, Home.Y.Offset)

        local Content, Size = p149.Content, p149.Size
        local v183 = math.max(p149.Scale.Value, 0)

        Content.Size = UDim2.new(Size.X.Scale * v183, Size.X.Offset * v183, Size.Y.Scale * v183, Size.Y.Offset * v183)
    end
end

function t1.StepCards(p150, p151) -- line: 1199
    -- upvalues: stepSpring (copy)
    for v184 in pairs(p150.Moving) do
        local v185 = stepSpring(v184.Lift, p151)
        local v186 = stepSpring(v184.Scale, p151)

        if v184.Content.Parent then
            p150:ApplyCard(v184)
        end

        local Parent = if not v185 then v184.Content.Parent else nil

        if v185 and v186 or not v185 and not Parent then
            p150.Moving[v184] = nil
        elseif v185 then
            Parent = v184.Content.Parent

            if not Parent then
                p150.Moving[v184] = nil
            end
        end
    end

    if next(p150.Moving) == nil and p150.StepConnection then
        p150.StepConnection:Disconnect()
        p150.StepConnection = false
    end
end

function t1.WakeCard(p152, p153) -- line: 1216
    -- upvalues: RunService (copy)
    p152.Moving[p153] = true

    if not p152.StepConnection then
        p152.StepConnection = RunService.RenderStepped:Connect(function(p154) -- line: 1219
            -- upvalues: p152 (copy)
            p152:StepCards(p154)
        end)
    end
end

function t1.AnimateCard(p155, p156, p157) -- line: 1225
    -- upvalues: UserInputService (copy)
    local Content = p156.Content
    local t19 = {
        Content = Content,
        Home = Content.Position,
        Size = Content.Size,
        Lift = {
            Value = 0,
            Target = 0,
            Velocity = 0,
            Omega = 22.439947525641376,
            Zeta = 0.6,
            Epsilon = 2E-04
        }
    }
    local v187 = if p157 == false then 1 else 0.4

    t19.Scale = {
        Velocity = 0,
        Omega = 19.634954084936208,
        Zeta = 0.55,
        Epsilon = 0.001,
        Value = v187,
        Target = v187
    }
    t19.Scale.Target = 1
    p155:ApplyCard(t19)

    if p157 ~= false then
        p155:WakeCard(t19)
    end

    local function hover(p158) -- line: 1239
        -- upvalues: p155 (copy), t19 (copy)
        t19.Lift.Target = p158 and 0.04 or 0
        t19.Scale.Target = p158 and 1.05 or 1
        p155:WakeCard(t19)
    end

    p155:Connect(Content.MouseEnter, function() -- line: 1244
        -- upvalues: p155 (copy), t19 (copy), UserInputService (copy)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            return
        end

        t19.Lift.Target = 0.04
        t19.Scale.Target = 1.05
        p155:WakeCard(t19)
    end)
    p155:Connect(Content.MouseLeave, function() -- line: 1249
        -- upvalues: p155 (copy), t19 (copy)
        t19.Lift.Target = 0
        t19.Scale.Target = 1
        p155:WakeCard(t19)
    end)
    p155:Connect(Content.MouseButton1Down, function() -- line: 1252
        -- upvalues: p155 (copy), t19 (copy)
        t19.Scale.Velocity -= 3.5
        p155:WakeCard(t19)
    end)

    return t19
end

function t1.AnimateTool(p159, p160) -- line: 1259
    -- upvalues: UserInputService (copy)
    local t20 = {}

    for _, v188 in ipairs({ "Icon", "Circle", "TextLabel" }) do
        local v189 = p160:FindFirstChild(v188)

        if v189 then
            local v190 = v189:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")

            v190.Parent = v189
            table.insert(t20, v190)
        end
    end

    local t21 = {
        Content = p160,
        Scales = t20,
        Lift = {
            Value = 0,
            Target = 0,
            Velocity = 0,
            Omega = 22.439947525641376,
            Zeta = 0.6,
            Epsilon = 2E-04
        },
        Scale = {
            Value = 1,
            Target = 1,
            Velocity = 0,
            Omega = 19.634954084936208,
            Zeta = 0.55,
            Epsilon = 0.001
        }
    }

    p159:ApplyCard(t21)
    p159:Connect(p160.MouseEnter, function() -- line: 1276
        -- upvalues: p159 (copy), t21 (copy), UserInputService (copy)
        if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
            t21.Scale.Target = 1.1
            p159:WakeCard(t21)
        end
    end)
    p159:Connect(p160.MouseLeave, function() -- line: 1282
        -- upvalues: p159 (copy), t21 (copy)
        t21.Scale.Target = 1
        p159:WakeCard(t21)
    end)
    p159:Connect(p160.MouseButton1Down, function() -- line: 1286
        -- upvalues: p159 (copy), t21 (copy)
        t21.Scale.Velocity -= 3.5
        p159:WakeCard(t21)
    end)
end

function t1.PopCard(p161, p162) -- line: 1292
    local Lift, Lift2, Lift3 = p162.Lift, p162.Lift, p162.Lift

    Lift.Value = 0
    Lift2.Target = 0
    Lift3.Velocity = 0

    local Scale, Scale2, Scale3 = p162.Scale, p162.Scale, p162.Scale

    Scale.Value = 0.4
    Scale2.Target = 1
    Scale3.Velocity = 0
    p161:ApplyCard(p162)
    p161:WakeCard(p162)
end

function t1.NewCard(p163, p164, p165) -- line: 1299
    local List = p163.Gui.Inventory.List
    local clone = List.Template:Clone()

    clone.Name = "Card"
    clone.Visible = true

    local v191 = p163.Content.Item.Decoration.Items[p164]

    clone.Content.ItemName.Text = v191 and v191.UIName or p164
    p163:Thumbnail(clone.Content.Icon, p164, p165)
    clone.Parent = List

    return clone
end

function t1.ShowCard(p166, p167, p168, p169, p170) -- line: 1311
    if p169 and not p167.Visible and p170 ~= false then
        p166:PopCard(p168)
    end

    p167.Visible = p169
end

function t1.PaintInventory(p171, p172) -- line: 1318
    local t22 = {}

    for v192, v193 in pairs(p171.Owned) do
        if (tonumber(v193) or 0) > 0 and p171.Modules.Pond.PondDecor.Prefab(v192) then
            table.insert(t22, v192)
        end
    end

    table.sort(t22)

    local v194 = p171:PlacedCounts()
    local n3 = 0

    for v195, v196 in ipairs(t22) do
        local v197 = p171.Cards[v196]

        if not v197 then
            v197 = p171:NewCard(v196)
            p171.Cards[v196] = v197
            p171:Connect(v197.Content.MouseButton1Click, function() -- line: 1333
                -- upvalues: p171 (copy), v196 (copy)
                p171:Add(v196)
            end)
            p171.CardMotions[v196] = p171:AnimateCard(v197)
        end

        v197.LayoutOrder = v195

        local v198 = p171:Available(v196, v194)

        v197.Content.Amount.Text = "x" .. v198

        local v199 = p172 and v198 > 0

        p171:ShowCard(v197, p171.CardMotions[v196], v199)

        if v199 then
            n3 += 1
        end
    end

    return n3
end

function t1.PaintPlaced(p173, p174) -- line: 1350
    -- upvalues: v1 (copy)
    if not p174 and next(p173.PlacedCards) == nil then
        return 0
    end

    local t23 = {}

    for v200, v201 in ipairs(p173.Draft) do
        t23[v201] = v200
    end

    for v202, v203 in pairs(p173.PlacedCards) do
        if t23[v202] then
            if not p174 then
                v203.Visible = false
            end
        else
            v203:Destroy()
            p173.PlacedCards[v202] = nil
            p173.PlacedMotions[v202] = nil
            p173.PlacedStrokes[v202] = nil
        end
    end

    if not p174 then
        return 0
    end

    local v204 = table.clone(p173.Draft)

    table.sort(v204, function(p175, p176) -- line: 1372
        -- upvalues: t23 (copy)
        if p175.Name == p176.Name then
            return t23[p175] < t23[p176]
        end

        return p175.Name < p176.Name
    end)

    local elapsed = os.clock()
    local v205 = false

    for v206, v207 in ipairs(v204) do
        local v208 = v206 <= 16
        local v209 = p173.PlacedCards[v207]

        if v209 then
            v209.LayoutOrder = v206
            p173:ShowCard(v209, p173.PlacedMotions[v207], true, v208)
        elseif v208 then
            v209 = p173:NewCard(v207.Name, v207.Colors)
            v209.Content.Amount.Visible = false
            p173.PlacedCards[v207] = v209

            local UIStroke = v209.Content:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                p173.CardStroke = p173.CardStroke or UIStroke.Color
                p173.PlacedStrokes[v207] = UIStroke

                if v207 == p173.Highlighted then
                    UIStroke.Color = v1
                end
            end

            p173:Connect(v209.Content.MouseButton1Click, function() -- line: 1399
                -- upvalues: p173 (copy), v207 (copy)
                local v210 = table.find(p173.Draft, v207)

                if v210 then
                    p173:Select(v210)
                end
            end)
            p173.PlacedMotions[v207] = p173:AnimateCard(v209, v208)
            v209.LayoutOrder = v206
            p173:ShowCard(v209, p173.PlacedMotions[v207], true, v208)
        elseif os.clock() - elapsed > 0.004 then
            v205 = true
        else
            v209 = p173:NewCard(v207.Name, v207.Colors)
            v209.Content.Amount.Visible = false
            p173.PlacedCards[v207] = v209

            local UIStroke = v209.Content:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                p173.CardStroke = p173.CardStroke or UIStroke.Color
                p173.PlacedStrokes[v207] = UIStroke

                if v207 == p173.Highlighted then
                    UIStroke.Color = v1
                end
            end

            p173:Connect(v209.Content.MouseButton1Click, function() -- line: 1399
                -- upvalues: p173 (copy), v207 (copy)
                local v211 = table.find(p173.Draft, v207)

                if v211 then
                    p173:Select(v211)
                end
            end)
            p173.PlacedMotions[v207] = p173:AnimateCard(v209, v208)
            v209.LayoutOrder = v206
            p173:ShowCard(v209, p173.PlacedMotions[v207], true, v208)
        end
    end

    if v205 then
        p173:ContinuePlaced()
    end

    p173:PaintHighlight()

    return #v204
end

function t1.ContinuePlaced(p177) -- line: 1417
    if p177.PlacedPending then
        return
    end

    p177.PlacedPending = true
    task.delay(0, function() -- line: 1422
        -- upvalues: p177 (copy)
        p177.PlacedPending = false

        if p177.Editing and p177.View == "Placed" then
            p177:PaintPlaced(true)
        end
    end)
end

function t1.PaintHighlight(p178) -- line: 1430
    -- upvalues: v1 (copy)
    local v212 = p178.Selected and p178.Draft[p178.Selected] or false

    if v212 == p178.Highlighted then
        return
    end

    local v213 = p178.Highlighted and p178.PlacedStrokes[p178.Highlighted]

    if v213 then
        v213.Color = p178.CardStroke
    end

    local v214 = v212 and p178.PlacedStrokes[v212]

    if v214 then
        v214.Color = v1
    end

    p178.Highlighted = v212
end

function t1.RefreshThumbnail(p179, p180) -- line: 1446
    local v215 = p179.PlacedCards[p180]

    if v215 then
        v215.Content.Icon:ClearAllChildren()
        p179:Thumbnail(v215.Content.Icon, p180.Name, p180.Colors)
    end
end

function t1.PaintStrip(p181) -- line: 1454
    local Gui = p181.Gui
    local v216 = p181.View == "Placed"
    local Title = Gui.Title

    if v216 then
        Title.Text = "Placed in Pond"
    else
        Title.Text = string.format("Your Inventory (%d/%d)", p181.Modules.Pond.PondDecor.Stored(p181.Owned), p181.Config.PondDecorConfig.Storage)
    end

    local v217 = p181:PaintInventory(not v216) + p181:PaintPlaced(v216)
    local Empty = Gui.Inventory:FindFirstChild("Empty")

    if Empty then
        Empty.Visible = v217 == 0
    end
end

function t1.Switch(p182) -- line: 1467
    p182.View = p182.View == "Placed" and "Inventory" or "Placed"
    p182.Gui.Inventory.List.CanvasPosition = Vector2.zero
    p182:PaintStrip()
end

function t1.Apply(p183) -- line: 1473
    -- upvalues: Decor (copy)
    if p183.Ghost then
        p183:Select(nil)
    end

    if not p183.Dirty then
        p183:Hint("No changes to save")

        return
    end

    local v218, v219 = p183:Settle()

    if v218 then
        local v220 = string.format("%d decoration%s moved back", v219, if v219 == 1 then "" else "s")

        if p183.Dirty then
            local PondDecor = p183.Modules.Pond.PondDecor
            local v221, v222 = PondDecor.Validate(p183.Draft, p183.Owned, Decor.Site)

            if v221 then
                local t24 = {}

                for _, v223 in ipairs(p183.Draft) do
                    table.insert(t24, PondDecor.Clean(v223))
                end

                p183.Events.Client("PondDecoration"):Fire(true, "Apply", p183.Layout, t24)

                local t25 = {}

                for _, v224 in ipairs(p183.Draft) do
                    table.insert(t25, p183:KeyOf(v224))
                end

                p183.SavedKeys = t25
                p183:PaintApply()
                p183:Hint(if v219 > 0 then "Layout saved! " .. v220 else "Layout saved!", true)
            else
                for v225 in ipairs(p183.Draft) do
                    if not p183:Fits(v225) then
                        p183:Select(v225)
                        break
                    end
                end

                local Messages = p183.Config.PondDecorConfig.Messages

                p183:Hint(Messages[v222] or Messages.Layout)
            end
        else
            p183:Hint(v220 .. ", nothing else to save")
        end
    end
end

function t1.BuildHandles(p184) -- line: 1517
    -- upvalues: v1 (copy), v3 (copy)
    local PondDecor = p184.Modules.Pond.PondDecor
    local MoveSnap = p184.Config.PondDecorConfig.MoveSnap
    local Handles = Instance.new("Handles")

    Handles.Style = Enum.HandlesStyle.Movement
    Handles.Faces = Faces.new(Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right)
    Handles.Color3 = v3
    Handles.Parent = p184.Gui

    local SelectionBox = Instance.new("SelectionBox")

    SelectionBox.LineThickness = 0.06
    SelectionBox.SurfaceTransparency = 1
    SelectionBox.Color3 = v1
    SelectionBox.Parent = p184.Gui

    local ArcHandles = Instance.new("ArcHandles")

    ArcHandles.Axes = Axes.new(Enum.Axis.Y)
    ArcHandles.Parent = p184.Gui
    p184.Handles = Handles
    p184.Arcs = ArcHandles
    p184.Box = SelectionBox
    p184:Connect(ArcHandles.MouseButton1Down, function() -- line: 1539
        -- upvalues: p184 (copy)
        p184:Grab()
    end)
    p184:Connect(ArcHandles.MouseDrag, function(_, p186) -- line: 1542
        -- upvalues: p184 (copy), PondDecor (copy)
        local Drag = p184.Drag
        local v226 = Drag and p184.Draft[Drag.Index]

        if v226 then
            local v227 = PondDecor.SnapYaw(Drag.R + math.deg(p186))

            if v227 ~= v226.R then
                v226.R = v227
                p184:Moved(Drag.Index)
            end
        end
    end)
    p184:Connect(ArcHandles.MouseButton1Up, function() -- line: 1555
        -- upvalues: p184 (copy)
        p184:Release()
    end)
    p184:Connect(Handles.MouseButton1Down, function() -- line: 1559
        -- upvalues: p184 (copy)
        p184:Grab()
    end)
    p184:Connect(Handles.MouseDrag, function(p187, p188) -- line: 1562
        -- upvalues: p184 (copy), PondDecor (copy), MoveSnap (copy)
        local Drag = p184.Drag
        local v228 = Drag and p184.Draft[Drag.Index]

        if not v228 then
            return
        end

        local v229 = CFrame.Angles(0, math.rad(Drag.R), 0):VectorToWorldSpace(Vector3.FromNormalId(p187))
        local v230 = PondDecor.Snap(p188, MoveSnap)
        local v231 = PondDecor.Snap(Drag.X + v229.X * v230, 0.001)
        local v232 = PondDecor.Snap(Drag.Z + v229.Z * v230, 0.001)

        if p184.Config.PondDecorConfig.Mounts[v228.Name] then
            local v233 = p184:NearestHost(v228.Name, v231, v232)

            if v233 then
                v231 = v233.X
                v232 = v233.Z
            end
        end

        if v231 == v228.X and v232 == v228.Z then
            return
        end

        local v234 = p184:Riders(v228)

        v228.X = v231
        v228.Z = v232
        p184:Moved(Drag.Index)
        p184:Carry(v234, v231, v232)
    end)
    p184:Connect(Handles.MouseButton1Up, function() -- line: 1586
        -- upvalues: p184 (copy)
        p184:Release()
    end)
end

function t1.WireGui(p189) -- line: 1591
    local Gui = p189.Gui
    local Back = p189.Menu.Back
    local Content = Gui.Place.Content

    p189.MenuMotion = {
        Content = Back,
        Scales = { Back.Pop },
        Lift = {
            Value = 0,
            Target = 0,
            Velocity = 0,
            Omega = 22.439947525641376,
            Zeta = 0.6,
            Epsilon = 2E-04
        },
        Scale = {
            Value = 1,
            Target = 1,
            Velocity = 0,
            Omega = 19.634954084936208,
            Zeta = 0.55,
            Epsilon = 0.001
        }
    }
    p189:Connect(Gui.Exit.MouseButton1Click, function() -- line: 1601
        -- upvalues: p189 (copy)
        p189:End()
    end)
    p189:Connect(Gui.Apply.MouseButton1Click, function() -- line: 1604
        -- upvalues: p189 (copy)
        p189:Apply()
    end)
    p189:Connect(Gui.Switch.MouseButton1Click, function() -- line: 1607
        -- upvalues: p189 (copy)
        p189:Switch()
    end)
    p189:Connect(Back.Select.MouseButton1Click, function() -- line: 1610
        -- upvalues: p189 (copy)
        p189:StartGhost()
    end)
    p189:Connect(Back.Move.MouseButton1Click, function() -- line: 1613
        -- upvalues: p189 (copy)
        p189:SetTool("Move")
    end)
    p189:Connect(Back.Rotate.MouseButton1Click, function() -- line: 1616
        -- upvalues: p189 (copy)
        p189:SetTool("Rotate")
    end)
    p189:Connect(Back.Store.MouseButton1Click, function() -- line: 1619
        -- upvalues: p189 (copy)
        p189:Remove()
    end)
    p189:Connect(Back.Color.MouseButton1Click, function() -- line: 1622
        -- upvalues: p189 (copy)
        p189:ToggleColors()
    end)
    p189:Connect(Content.Confirm.MouseButton1Click, function() -- line: 1625
        -- upvalues: p189 (copy)
        p189:Confirm()
    end)
    p189:Connect(Content.Rotate.MouseButton1Click, function() -- line: 1628
        -- upvalues: p189 (copy)
        p189:Turn()
    end)
    p189:Connect(Content.Cancel.MouseButton1Click, function() -- line: 1631
        -- upvalues: p189 (copy)
        p189:CancelGhost()
    end)

    for _, v235 in ipairs({
            Back.Select,
            Back.Move,
            Back.Rotate,
            Back.Store,
            Back.Color,
            Content.Rotate,
            Content.Confirm,
            Content.Cancel
        }) do
        p189:AnimateTool(v235)
    end

    p189:Connect(Gui.Colors.Reset.MouseButton1Click, function() -- line: 1637
        -- upvalues: p189 (copy)
        p189:SetColor(nil)
    end)

    local Swatches = Gui.Colors.Swatches

    Swatches.UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    Gui.Colors.Slots.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    Gui.Inventory.List.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local List = Gui.Inventory.List
    local UIListLayout = List.UIListLayout
    local UIPadding = List:FindFirstChildOfClass("UIPadding")

    local function fitCanvas() -- line: 1649
        -- upvalues: List (copy), UIListLayout (copy), UIPadding (copy)
        local X = UIListLayout.AbsoluteContentSize.X

        if UIPadding then
            X += UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset
        end

        List.CanvasSize = UDim2.fromOffset(X, 0)
    end

    p189:Connect(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), fitCanvas)

    local X = UIListLayout.AbsoluteContentSize.X

    if UIPadding then
        X += UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset
    end

    List.CanvasSize = UDim2.fromOffset(X, 0)

    for v236, v237 in ipairs(p189.Config.PondDecorConfig.Palette) do
        local clone = Swatches.SwatchTemplate:Clone()

        clone.Name = "Swatch"
        clone.Visible = true
        clone.LayoutOrder = v236
        clone.BackgroundColor3 = v237
        clone.Parent = Swatches
        table.insert(p189.Swatches, clone)
        p189:Connect(clone.MouseButton1Click, function() -- line: 1666
            -- upvalues: p189 (copy), v236 (copy)
            p189:SetColor(v236)
        end)
    end
end

function t1.WireInput(p190) -- line: 1672
    -- upvalues: GuiService (copy), Players (copy), UserInputService (copy)
    local LocalPlayer = Players.LocalPlayer

    p190:Connect(UserInputService.InputBegan, function(p191, p192) -- line: 1674
        -- upvalues: p190 (copy)
        if p191.UserInputType == Enum.UserInputType.MouseButton1 or p191.UserInputType == Enum.UserInputType.Touch then
            p190.Pressed = p191

            if not p192 then
                p190.Tap = {
                    Input = p191,
                    Position = Vector2.new(p191.Position.X, p191.Position.Y),
                    Time = os.clock()
                }
            end
        end
    end)
    p190:Connect(UserInputService.InputEnded, function(p193, p194) -- line: 1684
        -- upvalues: p190 (copy)
        if p193.UserInputType == Enum.UserInputType.MouseButton1 or p193.UserInputType == Enum.UserInputType.Touch then
            local Drag = p190.Drag

            if Drag then
                if p193.UserInputType == Enum.UserInputType.MouseButton1 or p193 == Drag.Input then
                    p190.Tap = false
                    p190:Release()
                end
            else
                local Tap = p190.Tap

                if Tap and Tap.Input == p193 then
                    p190.Tap = false

                    if not p194 then
                        local v238 = Vector2.new(p193.Position.X, p193.Position.Y)

                        if not ((v238 - Tap.Position).Magnitude > 12 or os.clock() - Tap.Time > 0.35) then
                            if p190.Ghost then
                                p190:PlaceGhostAt(v238)
                            else
                                p190:Pick(v238)
                            end
                        end
                    end
                end
            end
        end
    end)
    p190:Connect(GuiService.MenuOpened, function() -- line: 1714
        -- upvalues: p190 (copy)
        p190:End()
    end)
    p190:Connect(LocalPlayer.CharacterRemoving, function() -- line: 1717
        -- upvalues: p190 (copy)
        p190:End()
    end)

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        p190:Connect(Humanoid.Died, function() -- line: 1723
            -- upvalues: p190 (copy)
            p190:End()
        end)
    end
end

function t1.Begin(p195) -- line: 1729
    -- upvalues: Players (copy), HideAll (copy), Decor (copy)
    local v239, v240

    if p195.Editing then
        v240 = true
    elseif not p195.Active or not Decor.Active or not p195:AtHome() or HideAll.IsPushed() then
        v240 = true
    else
        local v241 = p195.PlayerData:Get()

        v239 = v241 and v241.PondDecoration
        v240 = false
    end

    if v240 then
        return
    end

    if not (type(v239) == "table" and type(v239.Layouts) == "table") then
        return
    end

    local v244 = v239.Layouts[v239.Selected]
    local PlayerGui = Players.LocalPlayer.PlayerGui
    local PondEditor = PlayerGui:FindFirstChild("PondEditor")
    local DecorMenu = PlayerGui:FindFirstChild("DecorMenu")

    if type(v244) == "table" and PondEditor and DecorMenu then
        local PondDecor = p195.Modules.Pond.PondDecor

        p195.Editing = true
        p195.Gui = PondEditor
        p195.Menu = DecorMenu
        p195.Layout = v239.Selected
        p195.View = "Inventory"
        p195.Owned = table.clone(v239.Owned or {})
        p195.Draft = {}
        p195.Models = {}
        p195.LastValid = {}
        p195.Prints = {}
        p195.Keys = {}
        p195.Outlines = {}
        p195.Red = {}
        p195.Bare = false
        p195.Highlighted = false
        p195.SavedKeys = {}
        p195.Dirty = false
        p195.ApplyPainted = false

        p195.FootprintOf = function(p196) -- line: 1765
            -- upvalues: p195 (copy)
            return p195:PrintOf(p196)
        end

        p195.Selected = false
        p195.Slot = false
        p195.Ghost = false
        p195.Tool = false
        p195.Drag = false
        p195.Tap = false
        p195.Pressed = false

        for _, v246 in ipairs(v244) do
            if PondDecor.ValidEntry(v246) then
                table.insert(p195.Draft, PondDecor.Clean(v246))
            end
        end

        local function v247() -- line: 1781
            -- upvalues: p195 (copy), PondEditor (copy), Decor (copy)
            p195:ClosePanel()
            p195.Lent = Decor:Lend()
            p195:Setup(PondEditor)
        end

        local ok, result = pcall(v247)

        if not ok then
            warn(string.format("[DecorEditor] could not open the editor: %s", (tostring(result))))
            p195:End()
        end
    end
end

function t1.DropLent(p197) -- line: 1792
    for _, v248 in pairs(p197.Lent) do
        for _, v249 in ipairs(v248) do
            v249:Destroy()
        end
    end

    p197.Lent = {}
end

function t1.Setup(p198, p199) -- line: 1801
    -- upvalues: Players (copy), HideAll (copy)
    for v250 in ipairs(p198.Draft) do
        p198:SpawnModel(v250)
    end

    p198:DropLent()

    local t26 = {
        p199,
        p198.Menu
    }
    local TouchGui = Players.LocalPlayer.PlayerGui:FindFirstChild("TouchGui")

    if TouchGui then
        table.insert(t26, TouchGui)
    end

    HideAll.Push("DecorEditor", t26)
    p198.Pushed = true
    p198.Modules.Interaction.Proximity.Hide()
    p198.Hidden = true
    p198:LockPads(true)
    p199.Top.Title.Text = string.format("Editing Layout %d", p198.Layout)
    p199.Place.Visible = false
    p199.Colors.Visible = false
    p199.Hint.Visible = false

    local Particles = p198.Modules.World.PrefabFolder.Get("Particles")

    p198.PuffTemplate = Particles and Particles:FindFirstChild("DecorPuff") or false
    p198:BuildHandles()
    p198:WireGui()
    p198:WireInput()
    p198:EnsureWatch()
    p198:PaintStrip()
    p198:PaintCount()
    p198:PaintTools()
    p198:ReadSaved()
    p198:PaintApply()
    p199.Enabled = true
end

function t1.End(p200) -- line: 1836
    -- upvalues: HideAll (copy), Decor (copy)
    if p200.Editing then
        p200.Editing = false

        local DropGhost = p200.DropGhost
        local ok, result = pcall(DropGhost, p200)

        if not ok then
            warn(string.format("[DecorEditor] could not drop the ghost: %s", (tostring(result))))
        end

        local HandBack = p200.HandBack
        local ok2, result2 = pcall(HandBack, p200)
        local result3 = result2

        if not ok2 then
            warn(string.format("[DecorEditor] could not hand the models back: %s", (tostring(result2))))
            result3 = nil
        end

        local function v251() -- line: 1850
            -- upvalues: p200 (copy)
            p200:Teardown()
        end

        local ok3, result4 = pcall(v251)

        if not ok3 then
            warn(string.format("[DecorEditor] editor cleanup failed: %s", (tostring(result4))))
        end

        if p200.Pushed then
            p200.Pushed = false

            local function v252() -- line: 1858
                -- upvalues: HideAll (copy)
                HideAll.Pop("DecorEditor")
            end

            pcall(v252)
        end

        if p200.Hidden then
            p200.Hidden = false

            local function v253() -- line: 1864
                -- upvalues: p200 (copy)
                p200.Modules.Interaction.Proximity.Show()
            end

            pcall(v253)
        end

        local function v254() -- line: 1868
            -- upvalues: p200 (copy)
            p200:LockPads(false)
        end

        pcall(v254)

        local function v255() -- line: 1871
            -- upvalues: result3 (ref), Decor (copy)
            Decor:Resume(result3)
        end

        pcall(v255)
    end
end

function t1.HandBack(p201) -- line: 1876
    local t27 = {}

    for v256, v257 in ipairs(p201.Models) do
        local v258 = p201.Draft[v256]

        if v257 and v258 then
            p201:StopSlide(v257)

            local v259 = p201.Outlines[v257]

            if v259 then
                v259:Destroy()
            end

            v257.Hitbox.CanQuery = false

            local v260 = p201:KeyOf(v258)
            local v261 = t27[v260]

            if v261 then
                table.insert(v261, v257)
            else
                t27[v260] = { v257 }
            end
        end
    end

    p201.Models = {}

    return t27
end

function t1.Teardown(p202) -- line: 1900
    for _, v262 in ipairs(p202.Connections) do
        v262:Disconnect()
    end

    table.clear(p202.Connections)

    for v263 in pairs(p202.Slides) do
        p202:StopSlide(v263)
    end

    if p202.StepConnection then
        p202.StepConnection:Disconnect()
        p202.StepConnection = false
    end

    table.clear(p202.Moving)

    for _, v264 in pairs(p202.Cards) do
        v264:Destroy()
    end

    table.clear(p202.Cards)
    table.clear(p202.CardMotions)

    for _, v265 in pairs(p202.PlacedCards) do
        v265:Destroy()
    end

    table.clear(p202.PlacedCards)
    table.clear(p202.PlacedMotions)
    table.clear(p202.PlacedStrokes)
    p202.Highlighted = false

    for _, v266 in ipairs(p202.Swatches) do
        v266:Destroy()
    end

    table.clear(p202.Swatches)

    for _, v267 in ipairs(p202.SlotConnections) do
        v267:Disconnect()
    end

    table.clear(p202.SlotConnections)

    for _, v268 in ipairs(p202.SlotButtons) do
        v268:Destroy()
    end

    table.clear(p202.SlotButtons)

    for _, v269 in ipairs({
            p202.Handles,
            p202.Arcs,
            p202.Box
        }) do
        if v269 then
            v269:Destroy()
        end
    end

    p202.Handles = false
    p202.Arcs = false
    p202.Box = false

    for _, v270 in ipairs(p202.Models) do
        if v270 then
            v270:Destroy()
        end
    end

    p202.Models = {}
    p202.Draft = {}
    p202.LastValid = {}
    p202.Prints = {}
    p202.Keys = {}
    p202.Outlines = {}
    p202.Red = {}
    p202.Bare = false
    p202:DropLent()
    p202.Selected = false
    p202.Tool = false
    p202.Drag = false
    p202.Tap = false
    p202.Pressed = false
    p202.HintToken += 1

    local Gui = p202.Gui

    if Gui then
        Gui.Enabled = false
        Gui.Place.Visible = false
        Gui.Colors.Visible = false
        Gui.Hint.Visible = false
        p202:PaintPulse(false)
    end

    local Menu = p202.Menu

    if Menu then
        Menu.Enabled = false
        Menu.Adornee = nil
        Menu.Back.Pop.Scale = 1
    end

    p202.MenuMotion = false
    p202.MenuEntry = false
end

function t1.Start(p203, p204) -- line: 1982
    p203:Stop()

    local Interactable = p204:FindFirstChild("Interactable")
    local Sign = Interactable and Interactable:FindFirstChild("Sign")
    local Hitbox = Sign and Sign:FindFirstChild("Hitbox")

    if not Hitbox then
        return
    end

    p203.Active = true
    p203.World = p204
    p203.Prompt = p203.Modules.Interaction.Proximity.Create(function() -- line: 1992
        -- upvalues: p203 (copy)
        if p203:AtHome() and not p203.Editing then
            p203.UI:Open("PondLayouts", {
                Edit = function() -- Edit | line: 1995
                    -- upvalues: p203 (copy)
                    p203:Begin()
                end
            })
        end
    end, {
        ActionText = "Edit Pond",
        ObjectText = "",
        MaxActivationDistance = 12,
        Parent = Hitbox,
        HighlightParent = Sign
    })
    p203.PromptInstance = p203.Prompt and p203.Prompt.Instance or false
    p203.Thread = task.spawn(function() -- line: 2008
        -- upvalues: p203 (copy)
        while p203.Active do
            local v271 = p203:AtHome()

            if p203.PromptInstance then
                p203.Modules.Interaction.Proximity.SetEnabled(p203.PromptInstance, v271)
            end

            if not v271 then
                p203:ClosePanel()
                p203:End()
            end

            task.wait(0.25)
        end
    end)
end

function t1.Stop(p205) -- line: 2023
    p205.Active = false

    if p205.Thread then
        local cancel = task.cancel
        local Thread = p205.Thread

        pcall(cancel, Thread)
        p205.Thread = false
    end

    p205:End()

    if p205.Prompt then
        p205.Prompt.Clear()
        p205.Prompt = false
    end

    p205.PromptInstance = false
    p205:ClosePanel()
    p205.World = false
end

return t1
