-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local t2 = {
    Color3.fromRGB(255, 196, 37),
    Color3.fromRGB(190, 205, 222),
    (Color3.fromRGB(222, 128, 60))
}
local v1 = Color3.fromRGB(0, 200, 255)
local BackgroundColor3 = script.Frame.BackgroundColor3
local t3 = {
    "AllTime",
    "Weekly"
}
local t4 = {
    AllTime = {
        Board = "AllTime",
        Display = "AllTimePlayer"
    },
    Weekly = {
        Board = "Weekly",
        Display = "WeeklyPlayer"
    }
}
local v2 = Color3.fromRGB(0, 170, 255)
local v3 = Color3.fromRGB(40, 48, 66)
local v4 = Color3.fromRGB(255, 255, 255)
local v5 = Color3.fromRGB(150, 160, 180)

return {
    Fetch = function(p1, p2) -- Fetch | line: 31
        for _ = 1, 5 do
            local v6 = p1.Events.Client("Leaderboard"):Invoke(5, p2)

            if v6 then
                return v6
            end

            task.wait(1)
        end

        return nil
    end,
    StatOf = function(p3, p4) -- StatOf | line: 42
        -- upvalues: Players (copy)
        local Leaderboard = p3.Services.Leaderboard

        if p4.Name == Leaderboard.THROW_BOARD then
            return Leaderboard.ThrowStat(p3.Config.WorldsConfig.ThrowRecordKey(p3.PlayerData:Get(Players.LocalPlayer)))
        end

        return p4.Name
    end,
    ResolveName = function(p5, p6, p7) -- ResolveName | line: 50
        -- upvalues: Players (copy)
        local v7 = tostring(p6.key)

        if p6.name then
            p7.Text = p6.name
        else
            local PlayerByUserId = Players:GetPlayerByUserId(tonumber(v7) or 0)

            if PlayerByUserId then
                p7.Text = PlayerByUserId.Name
            else
                p7.Text = "..."
                task.spawn(function() -- line: 65
                    -- upvalues: p5 (copy), p7 (copy), v7 (copy)
                    local v8 = p5.Utils.Common.GetNameFromUserIdAsync((tonumber(v7)))

                    if p7 and p7.Parent then
                        p7.Text = v8 or v7
                    end
                end)
            end
        end
    end,
    Render = function(p8, p9, p10) -- Render | line: 73
        -- upvalues: Players (copy), t2 (copy), v1 (copy), BackgroundColor3 (copy), t4 (copy)
        local Board = p9:FindFirstChild("Board")
        local v10 = Board and Board:FindFirstChild(t4[p10].Board)
        local Content = v10 and v10:FindFirstChild("Content")
        local ScrollingFrame = Content and Content:FindFirstChild("ScrollingFrame")

        if ScrollingFrame then
            local v11 = p8:StatOf(p9)

            if script.Frame:FindFirstChild("Amount") then
                local t5 = {}

                p8.RenderTokens[ScrollingFrame] = t5

                local v12 = p8.Rows[ScrollingFrame]

                if not v12 then
                    v12 = {}
                    p8.Rows[ScrollingFrame] = v12

                    for _, child in ScrollingFrame:GetChildren() do
                        if child:IsA("Frame") then
                            child:Destroy()
                        end
                    end
                end

                local Header = p9:FindFirstChild("Header")
                local v13 = Header and Header:FindFirstChild("StatName", true)

                if v13 then
                    v13.Text = p8.Services.Leaderboard.Stats[v11].Label or v13.Text
                end

                local v14 = p8.Standings[p8.Services.Leaderboard.BoardId(v11, p10)] or {}
                local v15 = tostring(Players.LocalPlayer.UserId)
                local v16, v17
                local n1 = 0

                for v18, v19 in ipairs(v14) do
                    local v20 = tostring(v19.key)
                    local v21 = v12[v18]

                    if v21 and not (v21.Parent and v21:FindFirstChild("Amount")) then
                        v21:Destroy()
                        v21 = nil
                    end

                    if not v21 then
                        v21 = script.Frame:Clone()
                        v21.LayoutOrder = v18
                        v21.Place.Text = tostring(v18)
                        v21.Parent = ScrollingFrame
                        v12[v18] = v21
                        n1 += 1

                        if n1 % 25 == 0 then
                            task.wait()

                            if p8.RenderTokens[ScrollingFrame] ~= t5 then
                                return
                            end
                        end
                    end

                    local v23 = tostring(p8.Services.Leaderboard.Stats[v11]:Format(v19.value))

                    if v21.Amount.Text ~= v23 then
                        v21.Amount.Text = v23
                    end

                    local v24 = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150", v20)

                    if v21.UserIcon.UserImage.Image ~= v24 then
                        v21.UserIcon.UserImage.Image = v24
                    end

                    p8:ResolveName(v19, v21.Userframe.Username)

                    local v25 = t2[v18]

                    v25 = v25 or v20 == v15 and v1 or BackgroundColor3

                    if v21.BackgroundColor3 ~= v25 then
                        v21.BackgroundColor3 = v25
                    end

                    if v20 == v15 then
                        v17 = v23
                        v16 = v18
                    end
                end

                for i = #v14 + 1, #v12 do
                    v12[i]:Destroy()
                    v12[i] = nil
                end

                p8:RenderSelf(p9, p10, v16, v17)
            else
                warn("[Leaderboard] row template is missing Amount; skipping", v11)
            end
        end
    end,
    RenderSelf = function(p11, p12, p13, p14, p15) -- RenderSelf | line: 168
        -- upvalues: Exact (copy), Players (copy), t4 (copy)
        local Display = p12:FindFirstChild("Display")
        local v26 = Display and Display:FindFirstChild(t4[p13].Display)
        local Content = v26 and v26:FindFirstChild("Content")

        if not Content then
            return
        end

        local Place = Content:FindFirstChild("Place")
        local Username = Content:FindFirstChild("Username")
        local Stat = Content:FindFirstChild("Stat")
        local v27 = p11:StatOf(p12)

        if Username then
            Username.Text = "You"
        end

        if Place then
            Place.Text = p14 and "#" .. p14 or ">#100"
        end

        if Stat then
            local v28 = p11.Services.Leaderboard.Stats[v27]

            if p15 then
                Stat.Text = p15
            else
                if not v28 then
                    return
                end

                if p13 == "Weekly" then
                    local v29 = p11.Services.Leaderboard.Week(Exact())
                    local v30 = v28:WeeklyAmount(p11.PlayerData:Get(Players.LocalPlayer), v29)

                    Stat.Text = v28:Format(p11.Services.Leaderboard:EncodeWeekly(v30))
                else
                    Stat.Text = v28:Format(v28:Saving(Players.LocalPlayer))
                end
            end
        end
    end,
    Shown = function(p16) -- Shown | line: 206
        -- upvalues: t3 (copy)
        local t6 = {}

        for _, v31 in ipairs(p16:Boards()) do
            local v32 = p16:StatOf(v31)

            if table.find(p16.UniqueLeaderboards, v32) then
                for _, v33 in ipairs(t3) do
                    t6[p16.Services.Leaderboard.BoardId(v32, v33)] = true
                end
            end
        end

        return t6
    end,
    Refresh = function(p17, p18) -- Refresh | line: 219
        -- upvalues: t3 (copy)
        local v34 = p17:Shown()
        local t7 = {}

        if p18 then
            p17.Stale[p18] = true

            if not v34[p18] then
                return
            end

            table.insert(t7, p18)
        else
            for v35 in v34 do
                if p17.Stale[v35] or not p17.Standings[v35] then
                    table.insert(t7, v35)
                end
            end
        end

        if #t7 > 4 then
            local v36 = p17:Fetch("*")

            if v36 then
                for v37, v38 in v36 do
                    p17.Standings[v37] = v38
                    p17.Stale[v37] = nil
                end
            end
        else
            for _, v39 in ipairs(t7) do
                local v40 = p17:Fetch(v39)

                if v40 then
                    p17.Standings[v39] = v40
                    p17.Stale[v39] = nil
                end
            end
        end

        local v41, v42

        if p18 then
            v41 = string.match(p18, "^(.+)_Weekly$") or p18
            v42 = if string.match(p18, "_Weekly$") then "Weekly" else "AllTime"
        else
            v41 = p18
            v42 = p18
        end

        for _, v43 in ipairs(p17:Boards()) do
            local v44 = p17:StatOf(v43)

            if table.find(p17.UniqueLeaderboards, v44) then
                for _, v45 in ipairs(t3) do
                    if not p18 or v44 == v41 and v45 == v42 then
                        p17:Render(v43, v45)
                    end
                end
            end
        end
    end,
    Boards = function(p19) -- Boards | line: 271
        local v46 = p19.Modules.World.WorldFolder.Get(30)
        local Interactable = v46 and v46:FindFirstChild("Interactable")
        local t8 = {}
        local t9 = {
            v46 and v46:FindFirstChild("Leaderboards"),
            Interactable and Interactable:FindFirstChild("Leaderboards")
        }

        for _, v47 in t9 do
            if v47 then
                for _, child in v47:GetChildren() do
                    table.insert(t8, child)
                end
            end
        end

        return t8
    end,
    Populate = function(p20) -- Populate | line: 285
        p20:Refresh(nil)
    end,
    StartRefreshTimer = function(p21) -- StartRefreshTimer | line: 289
        -- upvalues: Exact (copy)
        local t10 = {}

        p21.TimerToken = t10
        task.spawn(function() -- line: 293
            -- upvalues: p21 (copy), t10 (copy), Exact (copy)
            local v48 = p21.Modules.World.WorldFolder.Path({ "Leaderboards" }, 30)

            if not v48 then
                return
            end

            local Sign = v48:FindFirstChild("Sign")
            local Timer

            for _, v49 in ipairs(Sign and Sign:GetDescendants() or {}) do
                if v49:IsA("SurfaceGui") then
                    Timer = v49:FindFirstChild("Timer")

                    if Timer and Timer:IsA("TextLabel") then
                        break
                    end
                end

                Timer = nil
            end

            if Timer then
                while Timer.Parent and p21.TimerToken == t10 do
                    local LeaderboardRefreshAt = workspace:GetAttribute("LeaderboardRefreshAt")

                    if type(LeaderboardRefreshAt) == "number" then
                        local v52 = math.max(math.ceil(LeaderboardRefreshAt - Exact()), 0)

                        Timer.Text = string.format("%02d:%02d", v52 // 60, v52 % 60)
                    end

                    task.wait(0.5)
                end
            end
        end)
    end,
    IsGamepad = function(p22) -- IsGamepad | line: 323
        return p22.Controllers.Input.Gamepad:IsGamepad()
    end,
    SyncSwitchPrompts = function(p23) -- SyncSwitchPrompts | line: 327
        local v53 = p23:IsGamepad()

        for _, v54 in pairs(p23.Switches) do
            if v54.Prompt and v54.Prompt.Instance then
                p23.Modules.Interaction.Proximity.SetEnabled(v54.Prompt.Instance, v53)
            end
        end
    end,
    ResetText = function(p24) -- ResetText | line: 336
        -- upvalues: Exact (copy)
        local v55 = Exact()
        local v57 = math.max(p24.Services.Leaderboard.WeekEndsAt(p24.Services.Leaderboard.Week(v55)) - v55, 0)
        local v58 = v57 // 86400
        local v59 = v57 % 86400 // 3600

        if v58 > 0 then
            return string.format("%dd %dh", v58, v59)
        end

        local v60 = v57 % 3600 // 60

        if v59 > 0 then
            return string.format("%dh %dm", v59, v60)
        end

        return string.format("%dm", v60)
    end,
    RunResetCountdown = function(p25) -- RunResetCountdown | line: 351
        local v61 = false

        for _, v62 in pairs(p25.Scopes) do
            if v62 == "Weekly" then
                v61 = true
                break
            end
        end

        if not v61 then
            p25.ResetToken = nil

            return
        end

        if not p25.ResetToken then
            local t11 = {}

            p25.ResetToken = t11
            task.spawn(function() -- line: 368
                -- upvalues: p25 (copy), t11 (copy)
                while p25.ResetToken == t11 do
                    local v63 = p25:ResetText()

                    for _, v64 in pairs(p25.Switches) do
                        local v65 = v64.Gui:FindFirstChild("Reset", true)

                        if v65 and v65.Visible and v65.Text ~= v63 then
                            v65.Text = v63
                        end
                    end

                    task.wait(1)
                end
            end)
        end
    end,
    SetScope = function(p26, p27, p28) -- SetScope | line: 382
        -- upvalues: t3 (copy), t4 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy)
        p26.Scopes[p27] = p28

        local Board = p27:FindFirstChild("Board")
        local Display = p27:FindFirstChild("Display")

        for _, v66 in ipairs(t3) do
            local v67 = v66 == p28
            local v68 = Board and Board:FindFirstChild(t4[v66].Board)

            if v68 then
                v68.Enabled = v67
            end

            local v69 = Display and Display:FindFirstChild(t4[v66].Display)

            if v69 then
                v69.Enabled = v67
            end
        end

        local v70 = p26.Switches[p27]

        if v70 then
            for _, v71 in ipairs(t3) do
                local v72 = v70.Gui:FindFirstChild(v71, true)

                if v72 then
                    local v73 = v71 == p28

                    if v73 then
                        v72.BackgroundColor3 = v2
                    else
                        v72.BackgroundColor3 = v3
                    end

                    local Label = v72:FindFirstChild("Label")

                    if Label then
                        if v73 then
                            Label.TextColor3 = v4
                        else
                            Label.TextColor3 = v5
                        end
                    end
                end
            end

            local v74 = v70.Gui:FindFirstChild("Reset", true)

            if v74 then
                v74.Visible = p28 == "Weekly"
                v74.Text = p26:ResetText()
            end

            if v70.Prompt and v70.Prompt.Instance then
                v70.Prompt.Instance.ActionText = p28 == "Weekly" and "Show All Time" or "Show Weekly"
            end
        end

        p26:RunResetCountdown()
    end,
    ClearSwitches = function(p29) -- ClearSwitches | line: 423
        for _, v75 in pairs(p29.Switches) do
            if v75.Prompt then
                v75.Prompt.Clear()
            end

            if v75.Gui then
                v75.Gui:Destroy()
            end
        end

        p29.Switches = {}
    end,
    BindSwitches = function(p30, p31) -- BindSwitches | line: 435
        -- upvalues: Players (copy), t3 (copy)
        local t12 = {}

        p30.SwitchToken = t12
        p30:ClearSwitches()

        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

        p31 = p31 or PlayerGui:WaitForChild("SurfaceGUI", 10)

        local v77 = p30:Boards()

        if p30.SwitchToken == t12 then
            if p31 then
                for _, v78 in ipairs(v77) do
                    local Switch = v78:FindFirstChild("Switch")
                    local Board = v78:FindFirstChild("Board")

                    if Switch and Switch:IsA("BasePart") and Board and Board:FindFirstChild("Weekly") then
                        local clone = script.Switch:Clone()

                        clone.Name = "LeaderboardSwitch_" .. v78.Name
                        clone.Adornee = Switch

                        for _, v79 in ipairs(t3) do
                            local v80 = clone:FindFirstChild(v79, true)

                            if v80 and v80:IsA("GuiButton") then
                                v80.Activated:Connect(function() -- line: 463
                                    -- upvalues: p30 (copy), v78 (copy), v79 (copy)
                                    p30:SetScope(v78, v79)
                                end)
                            end
                        end

                        clone.Parent = p31

                        local t13 = {
                            Prompt = nil,
                            Gui = clone
                        }

                        p30.Switches[v78] = t13
                        t13.Prompt = p30.Modules.Interaction.Proximity.Create(function() -- line: 472
                            -- upvalues: p30 (copy), v78 (copy)
                            p30:SetScope(v78, (p30.Scopes[v78] or "AllTime") == "Weekly" and "AllTime" or "Weekly")
                        end, {
                            Name = "LeaderboardSwitchProximity",
                            ActionText = "Show Weekly",
                            ObjectText = "Leaderboard",
                            MaxActivationDistance = 10,
                            Enabled = false,
                            Parent = Switch
                        })
                        p30:SetScope(v78, p30.Scopes[v78] or "AllTime")
                    end
                end

                p30:SyncSwitchPrompts()
            else
                warn(string.format("[Leaderboard] PlayerGui.%s missing -- the board switches have no gui", "SurfaceGUI"))
            end
        end
    end,
    Init = function(p32) -- Init | line: 488
        -- upvalues: Players (copy)
        p32.Standings = {}
        p32.Stale = {}
        p32.Rows = {}
        p32.RenderTokens = {}
        p32.UniqueLeaderboards = {}
        p32.Scopes = setmetatable({}, {
            __mode = "k"
        })
        p32.Switches = {}
        p32.SwitchToken = nil
        p32.ResetToken = nil

        for v82 in p32.Services.Leaderboard.Stats do
            if not table.find(p32.UniqueLeaderboards, v82) then
                table.insert(p32.UniqueLeaderboards, v82)
            end
        end

        p32.Controllers.Map:OnWorldReady(function() -- line: 505
            -- upvalues: p32 (copy)
            task.spawn(function() -- line: 506
                -- upvalues: p32 (copy)
                p32:BindSwitches(nil)
            end)
            p32:Populate()
            p32:StartRefreshTimer()
        end)
        p32.Events.Client("Leaderboard"):Connect(function(p33) -- line: 513
            -- upvalues: p32 (copy)
            p32:Refresh(if type(p33) == "string" then p33 else nil)
        end)
        p32.PlayerData:OnUpdate("World", function() -- line: 517
            -- upvalues: p32 (copy)
            task.spawn(function() -- line: 518
                -- upvalues: p32 (copy)
                p32:Refresh(nil)
            end)
        end)
        Players.LocalPlayer:WaitForChild("PlayerGui").ChildAdded:Connect(function(p34) -- line: 523
            -- upvalues: p32 (copy)
            if p34.Name == "SurfaceGUI" then
                task.defer(function() -- line: 525
                    -- upvalues: p34 (copy), p32 (copy)
                    if p34.Parent then
                        p32:BindSwitches(p34)
                    end
                end)
            end
        end)

        local Gamepad = p32.Controllers.Input.Gamepad

        if Gamepad.Changed then
            Gamepad.Changed.Event:Connect(function() -- line: 535
                -- upvalues: p32 (copy)
                p32:SyncSwitchPrompts()
            end)
        end
    end
}
