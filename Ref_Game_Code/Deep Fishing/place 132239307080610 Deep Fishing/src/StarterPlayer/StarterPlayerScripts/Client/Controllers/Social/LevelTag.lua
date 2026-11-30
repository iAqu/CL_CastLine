-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t2 = {
    "LevelUpText",
    "HighscoreText",
    "RareCatchText"
}
local v1 = Color3.fromRGB(255, 200, 0)

return {
    LevelOf = function(_, p2) -- LevelOf | line: 24
        local leaderstats = p2:FindFirstChild("leaderstats")
        local Level = leaderstats and leaderstats:FindFirstChild("Level")

        return if Level and Level:IsA("IntValue") then Level.Value else nil
    end,
    StepOf = function(p3, p4) -- StepOf | line: 33
        return p3.Steps[tostring(p4.UserId)]
    end,
    Template = function(p5, p6, p7) -- Template | line: 37
        local BillboardGui = p5.Modules.World.PrefabFolder.Get("BillboardGui")
        local v2 = BillboardGui and BillboardGui:FindFirstChild(p6)

        if v2 and v2:IsA("BillboardGui") then
            return v2
        end

        if not p5[p7] then
            p5[p7] = true
            warn(string.format("level_tag_prefab_missing: Prefabs.%s.%s", "BillboardGui", p6))
        end

        return nil
    end,
    SyncWatch = function(p8, p9) -- SyncWatch | line: 50
        -- upvalues: v1 (copy)
        local v3 = p9.Root and p9.Root.Parent
        local v4 = if v3 then p8:StepOf(p9.Player) else nil

        if v4 then
            if not (p9.Highlight and p9.Highlight.Parent) then
                local Highlight = Instance.new("Highlight")

                Highlight.Name = "TutorialWatch"
                Highlight.FillColor = v1
                Highlight.FillTransparency = 0.65
                Highlight.OutlineColor = v1
                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                Highlight.Adornee = v3
                Highlight.Parent = v3
                p9.Highlight = Highlight
            end

            local clone, StudsOffsetWorldSpace

            if not p9.Watch or not p9.Watch.Parent then
                local WarnedWatchMissing = p8:Template("TutorialBillboard", "WarnedWatchMissing")

                if WarnedWatchMissing then
                    clone = WarnedWatchMissing:Clone()
                    clone.Name = "TutorialTag"
                    StudsOffsetWorldSpace = clone.StudsOffsetWorldSpace

                    if StudsOffsetWorldSpace.Magnitude == 0 then
                        StudsOffsetWorldSpace = clone.StudsOffset
                    end

                    clone.StudsOffset = Vector3.new(0, 0, 0)
                    clone.StudsOffsetWorldSpace = StudsOffsetWorldSpace
                    clone.Adornee = p9.Root
                    clone.Parent = p9.Root
                    p9.Watch = clone
                    p9.WatchLabel = clone:FindFirstChild("Step")
                end
            end

            if p9.WatchLabel then
                p9.WatchLabel.Text = v4
            end
        else
            if p9.Watch then
                p9.Watch:Destroy()
            end

            if p9.Highlight then
                p9.Highlight:Destroy()
            end

            p9.Watch = nil
            p9.WatchLabel = nil
            p9.Highlight = nil
        end
    end,
    Build = function(p10, p11, p12) -- Build | line: 102
        local HumanoidRootPart = p12:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            p11.Root = HumanoidRootPart
            p10:SyncWatch(p11)
        end
    end,
    Repaint = function(p13, p14) -- Repaint | line: 150
        if p14.Label then
            local v5 = p13:LevelOf(p14.Player)
            local Label = p14.Label

            if v5 then
                Label.Text = string.format("Level %d", v5)
            else
                Label.Text = ""
            end
        end
    end,
    Clear = function(_, p16) -- Clear | line: 158
        if p16.Billboard then
            p16.Billboard:Destroy()
        end

        if p16.Watch then
            p16.Watch:Destroy()
        end

        if p16.Highlight then
            p16.Highlight:Destroy()
        end

        p16.Billboard = nil
        p16.Label = nil
        p16.Stroke = nil
        p16.Watch = nil
        p16.WatchLabel = nil
        p16.Highlight = nil
        p16.Root = nil
    end,
    Blocked = function(_, p18) -- Blocked | line: 177
        -- upvalues: t2 (copy)
        local Root = p18.Root

        if Root and Root.Parent then
            for _, v6 in ipairs(t2) do
                if Root:FindFirstChild(v6) then
                    return true
                end
            end
        end

        return false
    end,
    Step = function(p19) -- Step | line: 190
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local CFramePosition = CurrentCamera.CFrame.Position

            for _, v7 in pairs(p19.Entries) do
                local Billboard = v7.Billboard

                if Billboard and Billboard.Parent then
                    if p19:Blocked(v7) then
                        Billboard.Enabled = false
                    else
                        local Magnitude = (CFramePosition - Billboard.Adornee.Position).Magnitude

                        Billboard.Enabled = Magnitude <= v7.MaxDistance

                        if Billboard.Enabled then
                            local v9 = math.clamp((Magnitude - v7.FadeFrom) / (v7.MaxDistance - v7.FadeFrom), 0, 1)

                            v7.Label.TextTransparency = v9

                            if v7.Stroke then
                                v7.Stroke.Transparency = v9
                            end
                        end
                    end
                end
            end
        end
    end,
    Watch = function(p20, p21) -- Watch | line: 218
        -- upvalues: Players (copy)
        if p21 == Players.LocalPlayer then
            return
        end

        local t3 = {
            Player = p21
        }

        p20.Entries[p21] = t3

        local function onCharacter(p22) -- line: 226
            -- upvalues: p20 (copy), p21 (copy), t3 (copy)
            p20:Clear(t3)

            if p20.Utils.Common.WaitFor.Child(p22, "HumanoidRootPart", 10) and p20.Entries[p21] == t3 and p22.Parent then
                p20:Build(t3, p22)
            end
        end

        t3.CharacterAdded = p21.CharacterAdded:Connect(onCharacter)

        if p21.Character then
            task.spawn(onCharacter, p21.Character)
        end

        local function onStats(p23) -- line: 242
            -- upvalues: p20 (copy), p21 (copy), t3 (copy)
            if p23.Name == "leaderstats" and p20.Entries[p21] == t3 then
                local v10 = p23:WaitForChild("Level", 10)

                if v10 and p20.Entries[p21] == t3 then
                    if t3.LevelChanged then
                        t3.LevelChanged:Disconnect()
                    end

                    t3.LevelChanged = v10:GetPropertyChangedSignal("Value"):Connect(function() -- line: 253
                        -- upvalues: p20 (copy), t3 (copy)
                        p20:Repaint(t3)
                    end)
                    p20:Repaint(t3)
                end
            end
        end

        t3.StatsAdded = p21.ChildAdded:Connect(onStats)

        local leaderstats = p21:FindFirstChild("leaderstats")

        if leaderstats then
            task.spawn(onStats, leaderstats)
        end
    end,
    Forget = function(p24, p25) -- Forget | line: 266
        local v11 = p24.Entries[p25]

        if not v11 then
            return
        end

        p24.Entries[p25] = nil

        if v11.CharacterAdded then
            v11.CharacterAdded:Disconnect()
        end

        if v11.LevelChanged then
            v11.LevelChanged:Disconnect()
        end

        if v11.StatsAdded then
            v11.StatsAdded:Disconnect()
        end

        p24:Clear(v11)
    end,
    Init = function(p26) -- Init | line: 284
        -- upvalues: Players (copy), RunService (copy)
        p26.Entries = {}
        p26.Steps = {}

        for _, player in ipairs(Players:GetPlayers()) do
            p26:Watch(player)
        end

        Players.PlayerAdded:Connect(function(p27) -- line: 291
            -- upvalues: p26 (copy)
            p26:Watch(p27)
        end)
        Players.PlayerRemoving:Connect(function(p28) -- line: 294
            -- upvalues: p26 (copy)
            p26:Forget(p28)
        end)

        if p26.Config.CMDR:CanWatchTutorial(Players.LocalPlayer) then
            p26.Events.Client("TutorialWatch"):Connect(function(p29) -- line: 299
                -- upvalues: p26 (copy)
                p26.Steps = p29 or {}

                for _, v12 in pairs(p26.Entries) do
                    p26:SyncWatch(v12)
                end
            end)
            p26.Events.Client("TutorialWatch"):Fire(true)
        end

        local n1 = 0

        RunService.Heartbeat:Connect(function(p30) -- line: 309
            -- upvalues: p26 (copy), n1 (ref)
            n1 -= p30

            if not (n1 > 0) then
                n1 = 0.06666666666666667
                p26:Step()
            end
        end)
    end
}
