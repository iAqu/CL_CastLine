-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local v1 = utf8.char(57344)
local t1 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;"
}

return {
    Entries = {},
    Levels = {},
    PlayerConnections = {},
    SharesWorld = function(p1, p2) -- SharesWorld | line: 32
        return p1.Controllers.Islands:SharesWorld(p2)
    end,
    Release = function(p3, p4) -- Release | line: 36
        local Billboard = p4.Billboard
        local Title = Billboard and Billboard:FindFirstChild("Title")

        if Title then
            p3.Utils.Text.Visuals.Clear(Title)
        end

        local Connections = p4.Connections

        if Connections then
            p4.Connections = nil

            for _, v2 in ipairs(Connections) do
                v2:Disconnect()
            end
        end
    end,
    Track = function(_, p6, p7) -- Track | line: 52
        if p6.Connections then
            table.insert(p6.Connections, p7)
        else
            p7:Disconnect()
        end
    end,
    Resolve = function(p8, p9) -- Resolve | line: 60
        local Player, Character = p9.Player, p9.Character
        local v3 = os.clock() + 30

        while p8.Entries[Player] == p9 and Character.Parent ~= nil do
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Humanoid and Humanoid.Parent then
                p9.Host = HumanoidRootPart
                p9.Humanoid = Humanoid

                return true
            end

            if v3 <= os.clock() then
                warn(string.format("[Nameplate] %s never exposed %s + Humanoid after %ds", Player.Name, "HumanoidRootPart", 30))

                return false
            end

            task.wait(0.2)
        end

        return false
    end,
    Attach = function(p10, p11) -- Attach | line: 92
        local Host = p11.Host

        if not (Host and Host.Parent) then
            return nil
        end

        local PlayerAttachment = Host:FindFirstChild("PlayerAttachment")

        if not PlayerAttachment then
            PlayerAttachment = p10.Prefabs.Attachments.PlayerAttachment:Clone()
            PlayerAttachment.Parent = Host
        end

        local BillboardAttachment = PlayerAttachment:FindFirstChild("BillboardAttachment")

        if BillboardAttachment then
            return BillboardAttachment:FindFirstChildOfClass("BillboardGui")
        end

        return nil
    end,
    HoldNameHidden = function(_, p13) -- HoldNameHidden | line: 111
        local Humanoid = p13.Humanoid

        if Humanoid and Humanoid.Parent and Humanoid.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        end
    end,
    Refresh = function(p14, p15) -- Refresh | line: 121
        -- upvalues: Players (copy), v1 (copy)
        local v4 = p14.Entries[p15]

        if not v4 then
            return
        end

        p14:HoldNameHidden(v4)

        local Billboard = v4.Billboard

        if not (Billboard and Billboard.Parent) then
            Billboard = p14:Attach(v4)
            v4.Billboard = Billboard
        end

        if not Billboard then
            return
        end

        local v5 = p15 ~= Players.LocalPlayer and p14:SharesWorld(p15)

        Billboard.Enabled = v5

        if v5 then
            local v6 = p15:GetAttribute("HideTags") == true
            local NameOverride = p15:GetAttribute("NameOverride")

            if type(NameOverride) ~= "string" or NameOverride == "" then
                NameOverride = nil
            end

            local DisplayName = Billboard:FindFirstChild("DisplayName")

            if DisplayName and DisplayName:IsA("TextLabel") then
                p14:PaintName(v4, DisplayName, if not p15.HasVerifiedBadge then NameOverride or p15.DisplayName elseif v6 then NameOverride or p15.DisplayName else NameOverride or v1 .. " " .. p15.DisplayName, v6)
            end

            p14:PaintParty(v4, Billboard, DisplayName)

            local Level = Billboard:FindFirstChild("Level")

            if Level and Level:IsA("TextLabel") then
                Level.Text = string.format("Level %d", p14.Levels[p15] or 1)
            end

            local Title = Billboard:FindFirstChild("Title")

            if Title and Title:IsA("TextLabel") then
                local TitleConfig = p14.Config.TitleConfig
                local v7 = TitleConfig.Get(p15:GetAttribute("Role"))
                local v8 = TitleConfig.Get(p15:GetAttribute("Title"))

                if v6 then
                    v7 = nil
                    v8 = nil
                end

                local v9 = v8 or v7

                Title.Visible = v9 ~= nil

                if not v7 or not v8 then
                    if v9 then
                        Title.Text = TitleConfig.Display(v9, if v9 == v8 then p15:GetAttribute("TitleRank") else nil)
                        p14.Utils.Text.Visuals.PaintTitle(Title, v9)
                    else
                        p14.Utils.Text.Visuals.Clear(Title)
                    end
                else
                    p14.Utils.Text.Visuals.Clear(Title)
                    Title.RichText = true
                    Title.TextColor3 = Color3.new(1, 1, 1)
                    Title.Text = string.format("<font color='%s'>%s</font> · <font color='%s'>%s</font>", TitleConfig.Hex(v7), TitleConfig.Display(v7), TitleConfig.Hex(v8), TitleConfig.Display(v8, p15:GetAttribute("TitleRank")))
                end

                Billboard.Size = UDim2.fromScale(5, v9 and 1.5 or 1)
                Billboard.StudsOffset = Vector3.new(0, v9 and 0.25 or 0, 0)
            end
        end
    end,
    PaintName = function(_, p17, p18, p19, p20) -- PaintName | line: 191
        -- upvalues: t1 (copy)
        if p17.NameRich == nil then
            p17.NameRich = p18.RichText
        end

        local CrewTag = p17.Player:GetAttribute("CrewTag")
        local CrewColor, format, v11

        if p20 then
            v11 = true
        elseif type(CrewTag) ~= "string" or CrewTag == "" then
            v11 = true
        else
            CrewColor = p17.Player:GetAttribute("CrewColor")
            p18.RichText = true
            format = string.format

            if type(CrewColor) ~= "string" then
                CrewColor = "ffffff"
            end

            v11 = false
        end

        if not v11 then
            p18.Text = format("<font color='#%s'>[%s]</font> %s", CrewColor, string.gsub(CrewTag, "[&<>]", t1), (string.gsub(p19, "[&<>]", t1)))
        else
            p18.RichText = p17.NameRich
            p18.Text = p19
        end
    end,
    PaintParty = function(p21, p22, p23, p24) -- PaintParty | line: 211
        local S03 = p21.Config.PolishConfig.S03

        if p22.Distance == nil then
            p22.Distance = p23.MaxDistance
        end

        local Party = rawget(p21.Controllers.Social, "Party")
        local Enabled = S03.Enabled and Party ~= nil and Party:HasMember(p22.Player.UserId)

        if Enabled then
            p23.MaxDistance = S03.MemberDistance
        else
            p23.MaxDistance = p22.Distance
        end

        if not (p24 and p24:IsA("TextLabel")) then
            return
        end

        if p22.NameColor == nil then
            p22.NameColor = p24.TextColor3
        end

        if Enabled then
            p24.TextColor3 = S03.MemberColor
        else
            p24.TextColor3 = p22.NameColor
        end

        if Enabled and rawget(Party, "Leader") == p22.Player.UserId then
            p24.Text = S03.Crown .. " " .. p24.Text
        end
    end,
    Bind = function(p25, p26, p27) -- Bind | line: 231
        local v12 = p25.Entries[p26]

        if v12 then
            p25:Release(v12)
        end

        local t3 = {
            Player = p26,
            Character = p27,
            Connections = {}
        }

        p25.Entries[p26] = t3
        task.spawn(function() -- line: 240
            -- upvalues: p25 (copy), p26 (copy), p27 (copy), t3 (copy)
            if not p25:Resolve(t3) or p25.Entries[p26] ~= t3 then
                return
            end

            t3.Billboard = p25:Attach(t3)
            p25:Track(t3, t3.Humanoid:GetPropertyChangedSignal("DisplayDistanceType"):Connect(function() -- line: 251
                -- upvalues: p25 (copy), p26 (copy), t3 (copy)
                if p25.Entries[p26] == t3 then
                    p25:HoldNameHidden(t3)
                end
            end))
            p25:Track(t3, p27.ChildAdded:Connect(function(p28) -- line: 257
                -- upvalues: p25 (copy), p26 (copy), p27 (copy), t3 (copy)
                if p28.Name == "HumanoidRootPart" and p25.Entries[p26] == t3 and p28 ~= t3.Host then
                    p25:Bind(p26, p27)
                end
            end))
            p25:Refresh(p26)
        end)
    end,
    SetLevel = function(p29, p30, p31, p32) -- SetLevel | line: 267
        local v13 = p29.Levels[p30]

        if v13 and (v13 == p31 or p31 < v13 and not p32) then
            return
        end

        p29.Levels[p30] = p31
        p29:Refresh(p30)
    end,
    WatchLevel = function(p33, p34) -- WatchLevel | line: 276
        -- upvalues: Players (copy)
        if p34 ~= Players.LocalPlayer then
            task.spawn(function() -- line: 281
                -- upvalues: p33 (copy), p34 (copy), Players (copy)
                local result

                while true do
                    if p34.Parent == Players then
                        local function v14() -- line: 283
                            -- upvalues: p33 (copy), p34 (copy)
                            return p33.Events.Client("RequestPlayerStats"):Invoke(5, p34.UserId)
                        end

                        local ok

                        ok, result = pcall(v14)

                        if ok and type(result) == "table" and type(result.Level) == "number" then
                            break
                        end

                        task.wait(3)
                        continue
                    end

                    return
                end

                p33:SetLevel(p34, result.Level)
            end)
        end
    end,
    Watch = function(p35, p36) -- Watch | line: 295
        p35:WatchLevel(p36)

        local function onCharacter(p37) -- line: 298
            -- upvalues: p35 (copy), p36 (copy)
            p35:Bind(p36, p37)
        end

        local t4 = {}

        p35.PlayerConnections[p36] = t4
        table.insert(t4, p36.CharacterAdded:Connect(onCharacter))
        table.insert(t4, p36.CharacterRemoving:Connect(function() -- line: 307
            -- upvalues: p35 (copy), p36 (copy)
            local v16 = p35.Entries[p36]

            if v16 then
                p35:Release(v16)
                p35.Entries[p36] = nil
            end
        end))

        if p36.Character then
            task.spawn(onCharacter, p36.Character)
        end

        local function refresh() -- line: 319
            -- upvalues: p35 (copy), p36 (copy)
            p35:Refresh(p36)
        end

        for _, v17 in ipairs({ "Title", "TitleRank", "Role", "HideTags", "NameOverride", "CrewTag", "CrewColor" }) do
            table.insert(t4, p36:GetAttributeChangedSignal(v17):Connect(refresh))
        end
    end,
    RefreshAll = function(p38) -- RefreshAll | line: 327
        for v18 in pairs(p38.Entries) do
            p38:Refresh(v18)
        end
    end,
    Init = function(p39) -- Init | line: 333
        -- upvalues: Players (copy)
        for _, player in ipairs(Players:GetPlayers()) do
            p39:Watch(player)
        end

        Players.PlayerAdded:Connect(function(p40) -- line: 338
            -- upvalues: p39 (copy)
            p39:Watch(p40)
        end)
        p39.Events.Client("LevelUp"):Connect(function(p41, p42) -- line: 342
            -- upvalues: p39 (copy)
            if typeof(p41) == "Instance" and p41:IsA("Player") and type(p42) == "number" then
                p39:SetLevel(p41, p42)
            end
        end)
        p39.Events.Client("LevelSet"):Connect(function(p43, p44) -- line: 349
            -- upvalues: p39 (copy)
            if typeof(p43) == "Instance" and p43:IsA("Player") and type(p44) == "number" then
                p39:SetLevel(p43, p44, true)
            end
        end)
        Players.PlayerRemoving:Connect(function(p45) -- line: 356
            -- upvalues: p39 (copy)
            local v19 = p39.Entries[p45]

            if v19 then
                p39:Release(v19)
            end

            p39.Entries[p45] = nil
            p39.Levels[p45] = nil

            for _, v20 in p39.PlayerConnections[p45] or {} do
                v20:Disconnect()
            end

            p39.PlayerConnections[p45] = nil
        end)
        p39.Controllers.Islands:OnWorldChanged(function(p46) -- line: 369
            -- upvalues: p39 (copy), Players (copy)
            if p46 == Players.LocalPlayer then
                p39:RefreshAll()
            else
                p39:Refresh(p46)
            end
        end)
        p39.Controllers.Islands:OnPondsChanged(function() -- line: 376
            -- upvalues: p39 (copy)
            p39:RefreshAll()
        end)
        p39.Controllers.Islands:OnShown(function(p47) -- line: 379
            -- upvalues: p39 (copy)
            p39:Refresh(p47)
        end)
        task.spawn(function() -- line: 383
            -- upvalues: p39 (copy)
            local Social = p39.Controllers.Social
            local v21 = os.clock() + 30

            while not rawget(Social, "Party") and os.clock() < v21 do
                task.wait(0.5)
            end

            local Party = rawget(Social, "Party")

            if Party then
                Party.Changed.Event:Connect(function() -- line: 391
                    -- upvalues: p39 (copy)
                    p39:RefreshAll()
                end)
                p39:RefreshAll()
            end
        end)
    end
}
