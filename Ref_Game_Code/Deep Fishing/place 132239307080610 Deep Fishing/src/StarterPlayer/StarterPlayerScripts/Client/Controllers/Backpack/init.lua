-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local t1 = {
    ModuleName = "Backpack",
    IsOpen = false,
    StateChanged = Instance.new("BindableEvent")
}
local t2 = {
    [Enum.KeyCode.One] = 1,
    [Enum.KeyCode.Two] = 2,
    [Enum.KeyCode.Three] = 3,
    [Enum.KeyCode.Four] = 4,
    [Enum.KeyCode.Five] = 5,
    [Enum.KeyCode.Six] = 6,
    [Enum.KeyCode.Seven] = 7,
    [Enum.KeyCode.Eight] = 8,
    [Enum.KeyCode.Nine] = 9,
    [Enum.KeyCode.Zero] = 10
}
local Backquote, ButtonL3, ButtonL1, ButtonR1 = Enum.KeyCode.Backquote, Enum.KeyCode.ButtonL3, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1
local ButtonL2 = Enum.KeyCode.ButtonL2
local t3 = {
    "Inventory",
    "EquippedFish",
    "HotbarItems",
    "HotbarOrder",
    "RodEquipped",
    "SkinEquipped",
    "SkinSerialEquipped",
    "SkinDisplayed",
    "SkinDisplaySerial",
    "Skins",
    "Maze",
    "Cave",
    "Volcano",
    "Jungle"
}

function t1.IsOpened(p1) -- line: 47
    return p1.IsOpen
end

function t1.OpenInventory(p2, p3) -- line: 51
    local v1 = p2.UI and p2.UI:Get("Inventory")

    if v1 and v1.OpenTab then
        v1:OpenTab(p3)
    end
end

function t1.Open(p4) -- line: 58
    p4:OpenInventory("Fish")
end

function t1.Close(p5) -- line: 62
    local v2 = p5.UI and p5.UI:Get("Inventory")

    if v2 and v2:IsOpened() then
        v2:Close()
    end
end

function t1.Toggle(p6) -- line: 69
    p6:OpenInventory("Fish")
end

function t1.RodName(p7) -- line: 73
    local v3 = p7.PlayerData:Get()

    return v3 and v3.RodEquipped or "Wooden Rod"
end

function t1.RodTool(p8) -- line: 78
    local v4 = p8:RodName()

    for _, v5 in ipairs({
            p8.Character,
            p8.Player:FindFirstChild("Backpack")
        }) do
        local v6 = v5 and v5:FindFirstChild(v4)

        if v6 and v6:IsA("Tool") then
            return v6
        end
    end

    return nil
end

function t1.HeldKey(p9) -- line: 89
    local EquippedGUID = p9.EquippedGUID

    if not EquippedGUID or EquippedGUID ~= p9:RodName() then
        return EquippedGUID
    end

    return "Rod"
end

function t1.CharacterHasTool(p10, p11) -- line: 97
    if not p10.Character then
        return false
    end

    for _, child in ipairs(p10.Character:GetChildren()) do
        if child:IsA("Tool") and child.Name == p11 then
            return true
        end
    end

    return false
end

function t1.CharacterHasRealTool(p12, p13) -- line: 109
    if not p12.Character then
        return false
    end

    for _, child in ipairs(p12.Character:GetChildren()) do
        if child:IsA("Tool") and child.Name == p13 and child ~= p12.PredictedTool then
            return true
        end
    end

    return false
end

function t1.ClearPrediction(p14) -- line: 121
    if p14.PredictedTool then
        local PredictedTool = p14.PredictedTool

        p14.PredictedTool = nil
        PredictedTool:Destroy()
    end
end

function t1.PaintHeld(p15) -- line: 129
    if p15.Hotbar then
        p15.Hotbar:PaintHeld()
    end
end

function t1.PredictEquip(p16, p17) -- line: 135
    p16:ClearPrediction()
    p16.EquippedGUID = p17
    p16.PredictSeq = (p16.PredictSeq or 0) + 1

    local PredictSeq, Character = p16.PredictSeq, p16.Character

    if Character then
        local Tool = Instance.new("Tool")

        Tool.Name = p17
        Tool.RequiresHandle = false
        Tool.CanBeDropped = false
        Tool:SetAttribute("Predicted", true)
        p16.PredictedTool = Tool
        Tool.Parent = Character
    end

    task.delay(3, function() -- line: 152
        -- upvalues: p16 (copy), p17 (copy), PredictSeq (copy)
        if p16.PredictSeq == PredictSeq and not p16:CharacterHasRealTool(p17) then
            p16:ClearPrediction()

            if p16.EquippedGUID == p17 and not p16:CharacterHasTool(p17) then
                p16.EquippedGUID = nil
                p16.ToolActivation:OnEquippedChanged(nil)
            end

            p16:PaintHeld()
        end
    end)
    p16:PaintHeld()
end

function t1.SelectGUID(p18, p19) -- line: 167
    local PendingEquip = p18.PendingEquip

    if PendingEquip and PendingEquip.GUID == p19 and os.clock() - PendingEquip.Time < 0.35 then
        return
    end

    p18.PendingEquip = {
        GUID = p19,
        Time = os.clock()
    }

    if p18.EquippedGUID == p19 then
        p18:Unequip(p19)
    else
        p18:PredictEquip(p19)
        p18.Events.Client("EquipTool"):Fire(true, p19, "Equip")
    end
end

function t1.ToggleRod(p20) -- line: 182
    local Humanoid = p20.Humanoid
    local v7 = p20:RodTool()

    if Humanoid and v7 and p20.Character then
        if v7.Parent == p20.Character then
            Humanoid:UnequipTools()
        else
            Humanoid:EquipTool(v7)
        end
    end
end

function t1.Unequip(p21, p22) -- line: 195
    p22 = p22 or p21.EquippedGUID

    if not p22 then
        return
    end

    local v9 = p21.PlayerData:Get()

    if v9 and v9.Inventory and v9.Inventory[p22] ~= nil then
        p21:ClearPrediction()
        p21.EquippedGUID = nil
        p21.ToolActivation:OnEquippedChanged(nil)
        p21:PaintHeld()
        p21.Events.Client("EquipTool"):Fire(true, p22, "Unequip")
    elseif p21.Humanoid and p21:CharacterHasTool(p22) then
        p21.Humanoid:UnequipTools()
    end
end

function t1.NewsTab(p23, p24) -- line: 215
    local P16 = p23.Config.PolishConfig.P16
    local v10 = P16.Tabs[p24]
    local v11 = p23.UI and p23.UI:Get("Inventory")
    local v12 = v11 and rawget(v11, "Alerts")

    if P16.Enabled and v10 and v12 and v11.TabOrder then
        for _, v13 in ipairs(v11.TabOrder) do
            local v14 = v12.Badges[v13]

            if table.find(v10, v13) and v14 and v14.Visible then
                return v13
            end
        end

        return nil
    end

    return nil
end

function t1.Activate(p25, p26) -- line: 232
    local Kind = p26.Kind

    if Kind == "Rod" then
        p25:ToggleRod()
    elseif Kind == "Inventory" then
        p25.Modules.Sound.Play("UIClick")
        p25:OpenInventory(p25:NewsTab(Kind) or "Fish")
    elseif Kind == "RodInventory" then
        p25.Modules.Sound.Play("UIClick")
        p25:OpenInventory("Rods")
    elseif p26.GUID then
        p25:SelectGUID(p26.GUID)
    end
end

function t1.EnsureHeldOnHotbar(p27) -- line: 247
    local EquippedGUID = p27.EquippedGUID

    if EquippedGUID and p27:CharacterHasRealTool(EquippedGUID) then
        local v15 = p27.PlayerData:Get()
        local v16 = v15 and v15.Inventory
        local v17 = v16 and v16[EquippedGUID]

        if type(v17) == "table" then
            local v18 = v15.EquippedFish or {}

            if v18[EquippedGUID] == nil and (v15.HotbarItems or {})[EquippedGUID] == nil then
                local elapsed = os.clock()
                local v19 = p27.Hotbar and p27.Hotbar.Removing[EquippedGUID]

                if not (v19 and elapsed - v19 < 1.5) and not (p27.PinnedAt[EquippedGUID] and elapsed - p27.PinnedAt[EquippedGUID] < 1.5) then
                    for v20, v21 in pairs(p27.PinnedAt) do
                        if elapsed - v21 >= 1.5 then
                            p27.PinnedAt[v20] = nil
                        end
                    end

                    p27.PinnedAt[EquippedGUID] = elapsed

                    local n1 = 0

                    for v22 in pairs(v18) do
                        local v23 = v16[v22]

                        if type(v23) == "table" and v23.Type == "Fish" then
                            n1 += 1
                        end
                    end

                    if v17.Type == "Fish" and not p27.Services.Backpack:RelicKey(v17) and n1 < p27.Config.EquippedFishConfig.Max then
                        p27.Events.Client("EquipFish"):Fire(true, "Equip", EquippedGUID)
                    else
                        p27.Events.Client("Hotbar"):Fire(true, "Pin", EquippedGUID)
                    end
                end
            end
        end
    end
end

function t1.AttachMutationVFX(p28, p29) -- line: 297
    local v24 = p28.PlayerData:Get()

    v24 = v24 and v24.Inventory and v24.Inventory[p29.Name]

    local v25 = v24 and p28.Modules.Items.ItemDataToText.GetMutation(v24)

    if not v25 then
        return
    end

    local Handle = p29:FindFirstChild("Handle")
    local Model = Handle and Handle:FindFirstChildOfClass("Model")
    local v26 = Model and Model.PrimaryPart

    if not v26 then
        warn(string.format("held_mutation_vfx_no_model: %s (%s)", p29.Name, v25))

        return
    end

    local v27 = "VFX_" .. v25

    for _, child in ipairs(v26:GetChildren()) do
        if child.Name == v27 or child.Name:sub(1, #v27 + 1) == v27 .. "_" then
            return
        end
    end

    p28.Modules.VFX.ParticleVFX.Wear(v26, p28.Modules.VFX.ParticleVFX.Mutation(v25), {
        Base = 0.6,
        Density = 0.8,
        Exponent = 0.25
    })
end

function t1.MutationFromCard(p30, p31) -- line: 327
    local ItemBillboard = p31:FindFirstChild("ItemBillboard")
    local Mutation = ItemBillboard and ItemBillboard:FindFirstChild("Mutation")

    if Mutation and Mutation:IsA("TextLabel") and Mutation.Visible then
        for v28, v29 in pairs(p30.Config.MutationConfig.Mutations) do
            if Mutation.Text == v28 or Mutation.Text == v29.Prefix then
                return v28
            end
        end

        return nil
    end

    return nil
end

function t1.AttachOtherMutationVFX(p32, p33) -- line: 343
    task.spawn(function() -- line: 344
        -- upvalues: p32 (copy), p33 (copy)
        local v30 = os.clock() + 5
        local v31, v32

        while true do
            if p33.Parent then
                if not (os.clock() < v30) then
                    v32 = v31
                    break
                end

                local Handle = p33:FindFirstChild("Handle")
                local Model = Handle and Handle:FindFirstChildOfClass("Model")

                v31 = Model and Model.PrimaryPart

                if v31 then
                    v32 = v31
                    break
                end

                task.wait(0.25)
                continue
            end

            v32 = v31
            break
        end

        local v33 = v32 and v32:WaitForChild("ItemBillboard", (math.max(v30 - os.clock(), 0.1)))

        if v33 and p32:HidesOtherCatches() then
            if v33:IsA("BillboardGui") then
                v33.Enabled = false
            end
        else
            local v35 = v33 and v32 and p32:MutationFromCard(v32)

            if v35 and v32 and p33.Parent then
                p32.Modules.VFX.ParticleVFX.Wear(v32, p32.Modules.VFX.ParticleVFX.Mutation(v35), {
                    Base = 0.6,
                    Density = 0.8,
                    Exponent = 0.25
                })
            end
        end
    end)
end

function t1.HidesOtherCatches(p34) -- line: 375
    local v36 = p34.PlayerData:Get()
    local v37 = v36 and v36.Settings

    if type(v37) == "table" then
        return v37.HideOtherCatches == true
    end

    return false
end

function t1.ApplyOtherCatchVisibility(p35) -- line: 381
    -- upvalues: Players (copy)
    local v38 = p35:HidesOtherCatches()

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer and player.Character then
            for _, child in ipairs(player.Character:GetChildren()) do
                if child:IsA("Tool") then
                    local Handle = child:FindFirstChild("Handle")
                    local Model = Handle and Handle:FindFirstChildOfClass("Model")
                    local v39 = Model and Model.PrimaryPart

                    if v39 then
                        local ItemBillboard = v39:FindFirstChild("ItemBillboard")

                        if ItemBillboard and ItemBillboard:IsA("BillboardGui") then
                            ItemBillboard.Enabled = not v38

                            if v38 then
                                local v40 = p35:MutationFromCard(v39)

                                if v40 then
                                    local v41 = "VFX_" .. v40

                                    for _, child in ipairs(v39:GetChildren()) do
                                        if child.Name == v41 or child.Name:sub(1, #v41 + 1) == v41 .. "_" then
                                            child:Destroy()
                                        end
                                    end
                                end
                            else
                                p35:AttachOtherMutationVFX(child)
                            end
                        end
                    end
                end
            end
        end
    end
end

function t1.WatchOtherHolders(p36) -- line: 417
    -- upvalues: Players (copy)
    local function watchCharacter(p37) -- line: 418
        -- upvalues: p36 (copy)
        p37.ChildAdded:Connect(function(p38) -- line: 419
            -- upvalues: p36 (copy)
            if p38:IsA("Tool") then
                p36:AttachOtherMutationVFX(p38)
            end
        end)

        for _, child in ipairs(p37:GetChildren()) do
            if child:IsA("Tool") then
                p36:AttachOtherMutationVFX(child)
            end
        end
    end

    local t4 = {}

    local function watchPlayer(p39) -- line: 432
        -- upvalues: watchCharacter (copy), t4 (copy), Players (copy)
        if p39 ~= Players.LocalPlayer then
            t4[p39] = p39.CharacterAdded:Connect(watchCharacter)

            if p39.Character then
                watchCharacter(p39.Character)
            end
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer then
            t4[player] = player.CharacterAdded:Connect(watchCharacter)

            if player.Character then
                watchCharacter(player.Character)
            end
        end
    end

    Players.PlayerAdded:Connect(watchPlayer)
    Players.PlayerRemoving:Connect(function(p40) -- line: 446
        -- upvalues: t4 (copy)
        local v42 = t4[p40]

        if v42 then
            v42:Disconnect()
            t4[p40] = nil
        end
    end)

    local v43 = p36:HidesOtherCatches()

    p36.PlayerData:OnUpdate("Settings", function() -- line: 455
        -- upvalues: p36 (copy), v43 (ref)
        local v44 = p36:HidesOtherCatches()

        if v44 ~= v43 then
            v43 = v44
            p36:ApplyOtherCatchVisibility()
        end
    end)
end

function t1.OnCharacterToolAdded(p41, p42) -- line: 465
    if p42:IsA("Humanoid") then
        if p42.Parent == p41.Character then
            p41.Humanoid = p42
        end
    elseif p42:IsA("Tool") then
        if p42 ~= p41.PredictedTool then
            p41:ClearPrediction()
        end

        p41.EquippedGUID = p42.Name
        p41.ToolActivation:OnEquippedChanged(p42.Name)
        p41:PaintHeld()

        if p42 ~= p41.PredictedTool then
            p41:AttachMutationVFX(p42)
        end

        p41:EnsureHeldOnHotbar()
    end
end

function t1.OnCharacterToolRemoved(p43, p44) -- line: 488
    if not p44:IsA("Tool") then
        return
    end

    if p44 == p43.PredictedTool then
        p43.PredictedTool = nil
    end

    if p43.EquippedGUID == p44.Name and not p43:CharacterHasTool(p44.Name) then
        p43.EquippedGUID = nil
        p43.ToolActivation:OnEquippedChanged(nil)
        p43:PaintHeld()
    end
end

function t1.OnCharacterAdded(p45, p46) -- line: 502
    for _, v45 in ipairs(p45.CharConnections) do
        v45:Disconnect()
    end

    table.clear(p45.CharConnections)
    p45:ClearPrediction()
    p45.EquippedGUID = nil
    p45.ToolActivation:OnEquippedChanged(nil)
    p45.Character = p46
    p45.Humanoid = p46:FindFirstChildOfClass("Humanoid")
    table.insert(p45.CharConnections, p46.ChildAdded:Connect(function(p47) -- line: 514
        -- upvalues: p45 (copy)
        p45:OnCharacterToolAdded(p47)
    end))
    table.insert(p45.CharConnections, p46.ChildRemoved:Connect(function(p48) -- line: 517
        -- upvalues: p45 (copy)
        p45:OnCharacterToolRemoved(p48)
    end))

    for _, child in ipairs(p46:GetChildren()) do
        p45:OnCharacterToolAdded(child)
    end

    p45:PaintHeld()
end

function t1.RefreshVisibility(p49) -- line: 526
    if p49.Hotbar then
        local Enabled = p49.Enabled and not p49.Modules.UI.HideAll.IsPushed() and next(p49.Holds) == nil

        if Enabled == p49.LastVisible then
            return
        end

        p49.LastVisible = Enabled
        p49.Hotbar:SetShown(Enabled)

        local v48 = p49.UI and p49.UI:Get("Footer")

        if v48 and v48.SetHotbarShown then
            v48:SetHotbarShown(Enabled)
        end
    end
end

function t1.GetBackpackEnabled(p50) -- line: 542
    return p50.Enabled
end

function t1.SetBackpackEnabled(p51, p52) -- line: 546
    p51.Enabled = not not p52
    p51:RefreshVisibility()
end

function t1.SetHold(p53, p54, p55) -- line: 551
    local v49 = if p55 then true else nil

    if p53.Holds[p54] ~= v49 then
        p53.Holds[p54] = v49
        p53:RefreshVisibility()
    end
end

function t1.ThrowActive(p56) -- line: 560
    local ThrowCinematic = p56.Controllers.ThrowCinematic

    return ThrowCinematic ~= nil and ThrowCinematic.Active == true
end

function t1.CycleEquip(p57, p58) -- line: 565
    local Hotbar = p57.Hotbar
    local t5 = {}

    for _, v50 in ipairs(Hotbar.Keys) do
        local v51 = Hotbar.Slots[v50]

        if v51 and not v51.Discarded then
            table.insert(t5, v51)
        end
    end

    if #t5 == 0 then
        return
    end

    local v52 = Hotbar:CursorSlot()
    local v53 = if v52 then v52.Key else p57:HeldKey() or Hotbar.StickCancelledKey

    Hotbar.StickCancelledKey = nil

    local n2 = 0

    for v54, v55 in ipairs(t5) do
        if v55.Key == v53 then
            n2 = v54
            break
        end
    end

    local v56 = if n2 ~= 0 then t5[n2 + p58] elseif p58 > 0 then t5[1] else t5[#t5]

    if not v56 then
        Hotbar:SetPadCursor(nil)
        p57:Unequip()

        return
    end

    if v56.Kind ~= "Rod" and v56.Kind ~= "Fish" and v56.Kind ~= "Item" then
        p57:Unequip()
        Hotbar:SetPadCursor(v56)
        p57.Modules.Sound.Play("UIClick")
    else
        Hotbar:SetPadCursor(nil)

        if v56.Key ~= p57:HeldKey() then
            Hotbar:Press(v56)
        end
    end
end

function t1.BindInput(p59) -- line: 612
    -- upvalues: ContextActionService (copy), TextChatService (copy), UserInputService (copy), t2 (copy), Backquote (copy), ButtonL3 (copy), ButtonL1 (copy), ButtonR1 (copy), ButtonL2 (copy)
    UserInputService.InputBegan:Connect(function(p60, p61) -- line: 613
        -- upvalues: p59 (copy), TextChatService (copy), UserInputService (copy), t2 (copy), Backquote (copy), ButtonL3 (copy)
        if p60.UserInputType == Enum.UserInputType.Keyboard then
            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if not (UserInputService:GetFocusedTextBox() or ChatInputBarConfiguration and ChatInputBarConfiguration.IsFocused) then
                if p60.KeyCode == Backquote then
                    p59:OpenInventory("Fish")
                else
                    local v57 = t2[p60.KeyCode]

                    if v57 and p59.Hotbar and not p59:ThrowActive() then
                        p59.Hotbar:PressIndex(v57)
                    end
                end
            end
        elseif p60.KeyCode == ButtonL3 and not p61 then
            p59:OpenInventory("Fish")
        end
    end)
    ContextActionService:BindActionAtPriority("BackpackCycle", function(_, p63, p64) -- line: 634
        -- upvalues: p59 (copy), ButtonR1 (copy)
        if p63 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        local Manager = p59.UI.Manager

        if not (Manager and #Manager.Opened.Frames > 0) then
            local v59, v60

            if not p59:ThrowActive() and p59.Hotbar then
                v59 = p59
                v60 = if p64.KeyCode == ButtonR1 then 1 else -1
                v59:CycleEquip(v60)

                return Enum.ContextActionResult.Sink
            end
        end

        return Enum.ContextActionResult.Pass
    end, false, Enum.ContextActionPriority.High.Value, ButtonL1, ButtonR1)
    ContextActionService:BindActionAtPriority("BackpackRod", function(_, p66) -- line: 646
        -- upvalues: p59 (copy)
        if p66 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        local Manager = p59.UI.Manager
        local v62 = p59.Hotbar and p59.Hotbar.Slots.Rod

        if Manager and #Manager.Opened.Frames > 0 or p59:ThrowActive() or not v62 then
            return Enum.ContextActionResult.Pass
        end

        p59.Hotbar:Press(v62)

        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value, ButtonL2)
end

function t1.Refresh(p67) -- line: 660
    if p67.RefreshQueued or not p67.Hotbar then
        return
    end

    p67.RefreshQueued = true
    task.defer(function() -- line: 665
        -- upvalues: p67 (copy)
        p67.RefreshQueued = false
        p67.Hotbar:Render()
        p67:EnsureHeldOnHotbar()
    end)
end

function t1.Init(p68) -- line: 672
    -- upvalues: Players (copy), RunService (copy), StarterGui (copy), UserInputService (copy), WaitFor (copy), t3 (copy)
    p68.Player = Players.LocalPlayer
    p68.Holds = {}
    p68.Enabled = true
    p68.CharConnections = {}
    p68.PinnedAt = {}
    p68.EquippedGUID = nil
    p68.PredictedTool = nil
    p68.SlotsByGUID = {}
    p68.InventoryCache = setmetatable({}, {
        __index = function(_, p70) -- __index | line: 682
            -- upvalues: p68 (copy)
            local v63 = p68.PlayerData:Get()

            return v63 and v63.Inventory and v63.Inventory[p70]
        end
    })

    local function v64() -- line: 688
        -- upvalues: StarterGui (copy)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
    end

    pcall(v64)
    p68.ToolActivation = require(script:WaitForChild("ToolActivation"))
    setmetatable(p68.ToolActivation, {
        __index = p68
    })
    p68.ToolActivation:Init()
    p68.InventoryTool = require(script:WaitForChild("InventoryTool"))
    setmetatable(p68.InventoryTool, {
        __index = p68
    })
    p68.InventoryTool:Init()
    p68.MagicMirror = require(script:WaitForChild("MagicMirror"))
    setmetatable(p68.MagicMirror, {
        __index = p68
    })
    p68.MagicMirror:Init()
    p68.HeldValue = require(script:WaitForChild("HeldValue"))
    setmetatable(p68.HeldValue, {
        __index = p68
    })
    p68.HeldValue:Init()
    p68.Player.CharacterAdded:Connect(function(p71) -- line: 708
        -- upvalues: p68 (copy)
        p68:OnCharacterAdded(p71)
    end)

    if p68.Player.Character then
        p68:OnCharacterAdded(p68.Player.Character)
    end

    p68:WatchOtherHolders()

    local PlayerGui = WaitFor.Child(p68.Player, "PlayerGui")
    local v65 = PlayerGui and WaitFor.Path(PlayerGui, { "HUD", "Footer", "Hotbar" })

    if v65 then
        p68.Hotbar = require(script:WaitForChild("Hotbar"))
        setmetatable(p68.Hotbar, {
            __index = p68
        })
        p68.Hotbar:Setup(v65, p68)
        p68.Gui = v65
    else
        warn("[Backpack] PlayerGui.HUD.Footer.Hotbar never arrived -- no hotbar; hotkeys and holds still bind")
    end

    p68:BindInput()

    local v66 = os.clock() + 30

    while os.clock() < v66 and not (p68.UI.Manager and p68.UI.OnFrameOpened) do
        task.wait()
    end

    if p68.UI.OnFrameOpened then
        p68.UI.OnFrameOpened.Event:Connect(function() -- line: 734
            -- upvalues: p68 (copy)
            task.defer(function() -- line: 735
                -- upvalues: p68 (copy)
                p68:SetHold("Interface", #p68.UI.Manager.Opened.Frames > 0)
            end)
        end)
        p68:SetHold("Interface", #p68.UI.Manager.Opened.Frames > 0)
    else
        warn("[Backpack] the UI framework never finished booting -- the hotbar will not hide behind panels")
    end

    for _, v68 in ipairs(t3) do
        p68.PlayerData:OnUpdate(v68, function() -- line: 745
            -- upvalues: p68 (copy), v68 (copy)
            if v68 == "HotbarOrder" and p68.Hotbar then
                p68.Hotbar.LocalOrder = nil
            end

            p68:Refresh()
        end)
    end

    local function repaintNumbers() -- line: 753
        -- upvalues: p68 (copy)
        if p68.Hotbar then
            p68.Hotbar:PaintNumbers()
        end
    end

    UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(repaintNumbers)

    local Gamepad = p68.Controllers.Input.Gamepad

    if Gamepad then
        Gamepad.Changed.Event:Connect(repaintNumbers)
    end

    RunService.Heartbeat:Connect(function() -- line: 764
        -- upvalues: p68 (copy)
        p68:RefreshVisibility()
    end)

    if p68.Hotbar then
        p68.Hotbar:Render()
    end

    p68:PaintHeld()
    p68:RefreshVisibility()
end

return t1
