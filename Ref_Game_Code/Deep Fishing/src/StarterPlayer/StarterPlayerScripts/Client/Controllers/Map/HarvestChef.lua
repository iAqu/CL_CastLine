-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = UDim2.fromScale(20, 5)

return {
    Interrupt = function(p1) -- Interrupt | line: 26
        p1.SayId = (p1.SayId or 0) + 1

        return p1.SayId
    end,
    Say = function(p2, p3, p4) -- Say | line: 31
        local v2 = p2:Interrupt()

        for v3, v4 in ipairs(p4) do
            if p2.SayId ~= v2 then
                return
            end

            p3:Talk(v4)

            if v3 < #p4 then
                task.wait(1.2)
            end
        end
    end,
    State = function(p5) -- State | line: 44
        local v5 = p5.PlayerData:Get() or {}
        local v6 = if type(v5.Thanksgiving) == "table" then v5.Thanksgiving else {}

        if not v6.Claimed then
            return v5, "Fish"
        end

        if v6.FeastClaimed then
            return v5, "Done"
        end

        return v5, "Recipes"
    end,
    RecipeNeeds = function(p6, p7) -- RecipeNeeds | line: 56
        local ThanksgivingConfig = p6.Config.ThanksgivingConfig
        local v7 = if type(p7.Thanksgiving) == "table" then p7.Thanksgiving else {}
        local v8 = ThanksgivingConfig.Recipes[tonumber(v7.Recipe) or 1]

        if not v8 then
            return {}
        end

        local v9 = if type(v7.Cooked) == "table" then v7.Cooked else {}
        local t2 = {}

        for _, v10 in ipairs(v8.Fish) do
            local v12 = tonumber(v9[v10[1]]) or 0

            if v12 < v10[2] then
                table.insert(t2, string.format("%s %d/%d", v10[1], v12, v10[2]))
            end
        end

        local t3 = {}

        for i = 1, #t2, 2 do
            local concat = table.concat
            local v15 = #t2

            table.insert(t3, concat(t2, ", ", i, (math.min(i + 2 - 1, v15))) .. ".")
        end

        return t3
    end,
    NeedLines = function(p8) -- NeedLines | line: 78
        local ThanksgivingConfig = p8.Config.ThanksgivingConfig
        local v17, v18 = p8:State()

        if v18 == "Done" then
            return { "Both rods are yours, and the feast is served!", "Happy Thanksgiving, friend." }
        end

        if v18 == "Recipes" then
            local v19 = tonumber(v17.Thanksgiving.Recipe) or 1
            local v20 = ThanksgivingConfig.Recipes[v19]

            if not v20 then
                return { "The feast is cooked! Press Give fish to collect your rod." }
            end

            local format = string.format
            local v21 = #ThanksgivingConfig.Recipes
            local Name = v20.Name

            if not v20 or not Name then
                Name = "?"
            end

            local t4 = { format("Recipe %d of %d: %s. It needs:", v19, v21, Name) }

            for _, v22 in ipairs(p8:RecipeNeeds(v17)) do
                table.insert(t4, v22)
            end

            table.insert(t4, "Cook all my recipes and the Autumn Maple Rod is yours!")

            return t4
        end

        local v23 = ThanksgivingConfig.NextFish(v17)
        local v24 = #ThanksgivingConfig.Order

        return {
            string.format("I need %d Thanksgiving fish for my feast, one at a time.", v24),
            string.format("You brought %d of %d so far.", ThanksgivingConfig.GivenCount(v17), v24),
            string.format("Next I need a %s.", v23 or "fish"),
            "Bring them all and the Acorn Harvest Rod is yours!"
        }
    end,
    BoardText = function(p9) -- BoardText | line: 110
        local ThanksgivingConfig = p9.Config.ThanksgivingConfig
        local v25, v26 = p9:State()

        if v26 == "Done" then
            return nil, nil
        end

        if v26 == "Recipes" then
            local v27 = tonumber(v25.Thanksgiving.Recipe) or 1
            local v28 = ThanksgivingConfig.Recipes[v27]

            if not v28 then
                return "The feast is cooked!", "Talk to the Chef for your rod"
            end

            local v29 = p9:RecipeNeeds(v25)
            local v30 = string.gsub(table.concat(v29, ", "), "%.", "")

            return string.format("%s (%d/%d)", v28.Name, v27, #ThanksgivingConfig.Recipes), v30
        end

        local v31 = ThanksgivingConfig.NextFish(v25)
        local v32 = #ThanksgivingConfig.Order

        if v31 then
            return "Chef needs: " .. v31, string.format("%d of %d fish brought", ThanksgivingConfig.GivenCount(v25), v32)
        end

        return "Every fish is in!", "Talk to the Chef for your rod"
    end,
    SetBoardVisible = function(_, p11, p12) -- SetBoardVisible | line: 134
        local v33 = if p12 then 0 else 1

        for _, child in p11:GetChildren() do
            if child:IsA("TextLabel") then
                local TweenService = game:GetService("TweenService")

                TweenService:Create(child, TweenInfo.new(0.25), {
                    TextTransparency = v33
                }):Play()

                local UIStroke = child:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    TweenService:Create(UIStroke, TweenInfo.new(0.25), {
                        Transparency = v33
                    }):Play()
                end
            end
        end
    end,
    RefreshBoard = function(p13) -- RefreshBoard | line: 149
        local Board = p13.Board

        if Board and Board.Parent then
            local v34, v35 = p13:BoardText()
            local v36 = (v34 or "") .. "|" .. (v35 or "")

            if v36 == p13.BoardKey then
                return
            end

            local v37 = p13.BoardKey == nil

            p13.BoardKey = v36
            p13.BoardId = (p13.BoardId or 0) + 1

            local BoardId = p13.BoardId

            task.spawn(function() -- line: 163
                -- upvalues: p13 (copy), Board (copy), v34 (copy), v35 (copy), BoardId (copy), v37 (copy)
                if not v37 then
                    p13:SetBoardVisible(Board, false)
                    task.wait(0.25)
                end

                if p13.BoardId == BoardId and Board.Parent and v34 then
                    Board.Title.Text = v34
                    Board.Arrival.Text = v35 or ""
                    p13:SetBoardVisible(Board, true)
                end
            end)
        end
    end,
    BuildBoard = function(p14, p15) -- BuildBoard | line: 179
        -- upvalues: v1 (copy)
        if p14.Board then
            local BoardParent = p14.Board.Parent

            p14.Board:Destroy()

            if BoardParent and BoardParent:IsA("Attachment") then
                BoardParent:Destroy()
            end

            p14.Board = nil
        end

        p14.BoardKey = nil

        local Status = p15:FindFirstChild("Status")
        local v38 = Status and Status:FindFirstChild("Billboard", true)
        local v39 = p15:FindFirstChild("Soup", true)

        if v38 and v38:IsA("BillboardGui") and v39 and v39:IsA("BasePart") and v38:FindFirstChild("Title") and v38:FindFirstChild("Arrival") then
            local Attachment = Instance.new("Attachment")

            Attachment.Name = "NeedBoard"

            local clone = v38:Clone()

            clone.Name = "NeedBoard"
            clone.Size = v1
            clone.MaxDistance = 80

            for _, child in clone:GetChildren() do
                if child:IsA("TextLabel") then
                    child.Text = ""
                    child.TextTransparency = 1

                    local UIStroke = child:FindFirstChildOfClass("UIStroke")

                    if UIStroke then
                        UIStroke.Transparency = 1
                    end
                end
            end

            clone.Arrival.TextWrapped = true
            clone.Arrival.Size = UDim2.fromScale(1, 0.6)
            clone.Parent = Attachment
            Attachment.Parent = v39
            Attachment.WorldPosition = v39.Position + Vector3.new(0, 7, 0)
            p14.Board = clone
            p14:RefreshBoard()
        end
    end,
    Splash = function(p16) -- Splash | line: 223
        local v40 = p16.Dialog and p16.Dialog.NPC
        local v41 = v40 and v40:FindFirstAncestor(p16.Config.ThanksgivingConfig.HandIn.Island)
        local v42 = v41 and v41:FindFirstChild("Soup", true)

        if v42 and v42:IsA("BasePart") then
            local Splash = v42:FindFirstChild("Splash")

            if Splash and Splash:IsA("ParticleEmitter") then
                Splash:Emit(8)
            end

            local Steam = v42:FindFirstChild("Steam")

            if Steam and Steam:IsA("ParticleEmitter") then
                Steam:Emit(5)
            end

            local v43 = game:GetService("SoundService"):FindFirstChild("HollowBrewBubbles", true)

            if v43 and v43:IsA("Sound") then
                local clone = v43:Clone()

                clone.Volume = 0.3
                clone.RollOffMaxDistance = 60
                clone.Parent = v42
                clone:Play()
                task.delay(1.2, function() -- line: 245
                    -- upvalues: clone (copy)
                    game:GetService("TweenService"):Create(clone, TweenInfo.new(0.6), {
                        Volume = 0
                    }):Play()
                    task.wait(0.6)
                    clone:Destroy()
                end)
            end
        end
    end,
    Request = function(p17, p18) -- Request | line: 255
        if p17.Waiting then
            return nil
        end

        local thread = coroutine.running()

        p17.Seq = (p17.Seq or 0) + 1

        local Seq = p17.Seq

        p17.Waiting = thread

        local v44 = task.delay(5, function() -- line: 263
            -- upvalues: p17 (copy), thread (copy)
            if p17.Waiting == thread then
                p17.Waiting = nil
                task.spawn(thread, nil)
            end
        end)

        p17.Events.Client("Thanksgiving"):Fire(true, p18, Seq)

        local v45 = table.pack(coroutine.yield())

        if coroutine.status(v44) == "suspended" then
            task.cancel(v44)
        end

        return table.unpack(v45, 1, v45.n)
    end,
    RefusedLines = function(_, p20) -- RefusedLines | line: 277
        if p20 == "Done" then
            return { "You already have my thanks, and the rod!" }
        end

        return if p20 == "Far" then { "Come a little closer, friend." } else nil
    end,
    GiveLines = function(p21) -- GiveLines | line: 286
        local Give, Give2, Give3, Give4, Give5 = p21:Request("Give")
        local v46 = #p21.Config.ThanksgivingConfig.Order

        if Give == "Given" then
            if Give3 then
                p21:Splash()

                return { "That's every fish! The feast is saved.", "Take the Acorn Harvest Rod. Happy Thanksgiving!", "Come back soon, I have feast recipes to cook!" }
            end

            if #Give2 == 0 then
                return { "Hmm, the kitchen got busy. Try again!" }
            end

            p21:Splash()

            return {
                string.format("A %s! Into the pot it goes.", Give2[1]),
                string.format("That's %d of %d. Next I need a %s.", Give4, v46, Give5 or "fish")
            }
        end

        if Give == "Refused" then
            local v47 = p21:RefusedLines(Give2)

            if v47 then
                return v47
            end

            if Give2 == "Nothing" and type(Give3) == "string" then
                return {
                    string.format("I need a %s next.", Give3),
                    "Locked ones stay with you. You can catch it in any world!"
                }
            end
        end

        return { "Hmm, try that again in a moment." }
    end,
    CookLines = function(p22) -- CookLines | line: 318
        local ThanksgivingConfig = p22.Config.ThanksgivingConfig
        local Cook, Cook2, Cook3, Cook4, Cook5 = p22:Request("Cook")

        if Cook == "Cooked" then
            if Cook4 then
                p22:Splash()

                return { "The Grand Feast is ready!", "Take the Autumn Maple Rod. You earned it!" }
            end

            if Cook3 then
                p22:Splash()

                local v48 = ThanksgivingConfig.Recipes[Cook5]

                if not v48 then
                    return {
                        string.format("The %s is done!", Cook3),
                        "Hmm, the kitchen got busy. Ask me again for your rod!"
                    }
                end

                local v49 = string.format("The %s is done!", Cook3)
                local format = string.format
                local Name = v48.Name

                if not v48 or not Name then
                    Name = "the feast"
                end

                return {
                    v49,
                    format("Next up: %s.", Name)
                }
            end

            if Cook2 == 0 then
                return { "Hmm, the kitchen got busy. Try again!" }
            end

            p22:Splash()

            local v50 = p22.PlayerData:Get() or {}
            local t5 = { string.format("%d fish into the pot! Still needed:", Cook2) }

            for _, v51 in ipairs(p22:RecipeNeeds(v50)) do
                table.insert(t5, v51)
            end

            return t5
        end

        if Cook == "Refused" then
            local v52 = p22:RefusedLines(Cook2)

            if v52 then
                return v52
            end

            if Cook2 == "Nothing" then
                local v53 = ThanksgivingConfig.Recipes[tonumber(Cook3) or 1]
                local t6 = {}
                local t7 = { string.format("You have nothing for the %s yet. It needs:", v53 and v53.Name or "recipe") }

                for v56, v57 in t7 do
                    t6[v56] = v57
                end

                for _, v58 in ipairs(p22:RecipeNeeds(p22.PlayerData:Get() or {})) do
                    table.insert(t6, v58)
                end

                return t6
            end
        end

        return { "Hmm, try that again in a moment." }
    end,
    BuildDialog = function(p23, p24) -- BuildDialog | line: 364
        p23.Dialog = p23.Modules.Interaction.Dialog.New(p24):AddHeader({
            Text = "Happy Thanksgiving!"
        }):AddProximity({
            Name = "TalkProximity",
            ActionText = "Talk",
            ObjectText = "Harvest Chef",
            MaxActivationDistance = 10,
            RequiresLineOfSight = false,
            Parent = p24
        }):AddSelection({
            Text = "Give fish",
            Button = Enum.KeyCode.DPadRight,
            Callback = function(p25) -- Callback | line: 380
                -- upvalues: p23 (copy)
                local v60 = p23:Interrupt()
                local _, v61 = p23:State()

                if v61 == "Done" then
                    p25:Talk("Both rods are yours. Happy Thanksgiving!")
                else
                    p25:Talk("Let's see what you caught...")

                    local v62 = if v61 == "Recipes" then p23:CookLines() else p23:GiveLines()

                    if p23.SayId == v60 then
                        p23:Say(p25, v62)
                    end
                end
            end
        }):AddSelection({
            Text = "What do you need?",
            Button = Enum.KeyCode.DPadUp,
            Callback = function(p26) -- Callback | line: 398
                -- upvalues: p23 (copy)
                p23:Say(p26, p23:NeedLines())
            end
        }):AddSelection({
            Text = "Exit",
            Button = Enum.KeyCode.ButtonB,
            Callback = function(p27) -- Callback | line: 405
                -- upvalues: p23 (copy)
                p23:Interrupt()
                p27:Talk("Back to the kitchen!")
            end
        })
    end,
    Bind = function(p28) -- Bind | line: 412
        p28:Interrupt()

        if p28.Dialog then
            p28.Dialog:Clean()

            if p28.Dialog.Proximity then
                p28.Dialog.Proximity.Clear()
            end

            p28.Dialog = false
        end

        local HandIn = p28.Config.ThanksgivingConfig.HandIn
        local v65 = p28.Modules.World.WorldFolder.Interactable(HandIn.Island)
        local v66 = v65 and v65:FindFirstChild(HandIn.NPC, true)

        if v66 and v66:IsA("Model") then
            p28:BuildDialog(v66)
        end

        if v65 then
            p28:BuildBoard(v65)
        end
    end,
    Init = function(p29) -- Init | line: 433
        p29.Events.Client("Thanksgiving"):Connect(function(p30, p31, ...) -- line: 434
            -- upvalues: p29 (copy)
            local Waiting = p29.Waiting

            if Waiting and p31 == p29.Seq then
                p29.Waiting = nil
                task.spawn(Waiting, p30, ...)
            end
        end)
        p29.Controllers.Map:OnWorldReady(function() -- line: 441
            -- upvalues: p29 (copy)
            p29:Bind()
        end)
        p29.PlayerData:OnUpdate("Thanksgiving", function() -- line: 444
            -- upvalues: p29 (copy)
            p29:RefreshBoard()
        end)
    end
}
