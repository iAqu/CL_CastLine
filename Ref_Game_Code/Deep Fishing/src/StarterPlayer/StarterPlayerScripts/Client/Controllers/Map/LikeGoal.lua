-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local v1 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v2 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local MoneyLib = require(game:GetService("ReplicatedStorage").Shared.Vendors.MoneyLib)

local function formatNumber(p1) -- line: 20
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

return {
    Board = false,
    Hidden = {},
    IsUnlocked = function(p2) -- IsUnlocked | line: 32
        local v3 = p2.PlayerData:Get()

        return (v3 and v3.Level or 1) >= p2.Config.LikeGoalConfig.MinLevel
    end,
    PlaySound = function(_, p4) -- PlaySound | line: 37
        -- upvalues: Debris (copy)
        local Sound = p4.Sound

        if not Sound then
            return
        end

        local clone = Sound:Clone()

        clone.Parent = Sound.Parent
        clone:Play()
        Debris:AddItem(clone, clone.TimeLength + 1)
    end,
    Burst = function(_, p6) -- Burst | line: 48
        task.spawn(function() -- line: 49
            -- upvalues: p6 (copy)
            for _ = 1, 8 do
                for _, descendant in ipairs(p6.Model:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(30)
                    end
                end

                task.wait(0.25)
            end
        end)
    end,
    Render = function(p7, p8) -- Render | line: 61
        -- upvalues: TweenService (copy), v1 (copy), MoneyLib (copy), formatNumber (copy)
        local Board = p7.Board
        local LikeGoalLikes = workspace:GetAttribute("LikeGoalLikes")
        local LikeGoalTarget = workspace:GetAttribute("LikeGoalTarget")

        if Board and type(LikeGoalLikes) == "number" and type(LikeGoalTarget) == "number" then
            local v4 = p7.Config.LikeGoalConfig.GoalOf(LikeGoalLikes)
            local v5 = LikeGoalTarget - v4
            local v7 = math.clamp((LikeGoalLikes - v4) / v5, 0, 1)
            local v8 = UDim2.fromScale(v7, 1)

            Board.Label.Text = string.format("%s/%s", MoneyLib.DealWithPoints((math.floor(LikeGoalLikes))), formatNumber(LikeGoalTarget))

            if Board.GoalText then
                Board.GoalText.Text = string.format("Free Gift every %d likes!", v5)
            end

            if Board.FillTween then
                Board.FillTween:Cancel()
                Board.FillTween = nil
            end

            if p8 then
                Board.FillTween = TweenService:Create(Board.Fill, v1, {
                    Size = v8
                })
                Board.FillTween:Play()
            else
                Board.Fill.Size = v8
            end
        end
    end,
    Celebrate = function(p9) -- Celebrate | line: 90
        -- upvalues: TweenService (copy), v2 (copy)
        local Board = p9.Board

        if not Board then
            return
        end

        if Board.FillTween then
            Board.FillTween:Cancel()
            Board.FillTween = nil
        end

        Board.Fill.Size = UDim2.fromScale(1, 1)
        Board.Label.Size = Board.LabelSize + UDim2.fromScale(Board.LabelSize.X.Scale * 0.3, Board.LabelSize.Y.Scale * 0.3)
        TweenService:Create(Board.Label, v2, {
            Size = Board.LabelSize
        }):Play()
        p9:PlaySound(Board)
        p9:Burst(Board)
        task.delay(1.5, function() -- line: 109
            -- upvalues: p9 (copy), Board (copy)
            if p9.Board == Board then
                p9:Render(true)
            end
        end)
    end,
    Reveal = function(p10, p11) -- Reveal | line: 117
        -- upvalues: TweenService (copy), v2 (copy)
        local Model = p11.Model
        local NumberValue = Instance.new("NumberValue")

        NumberValue.Value = 0.05
        Model:ScaleTo(p11.Scale * NumberValue.Value)

        local connection = NumberValue.Changed:Connect(function(p12) -- line: 122
            -- upvalues: p11 (copy), Model (copy)
            Model:ScaleTo(p11.Scale * p12)
        end)
        local tween = TweenService:Create(NumberValue, v2, {
            Value = 1
        })

        tween.Completed:Once(function() -- line: 126
            -- upvalues: p11 (copy), Model (copy), NumberValue (copy), connection (copy)
            connection:Disconnect()
            Model:ScaleTo(p11.Scale)
            NumberValue:Destroy()
        end)
        tween:Play()
        p10:PlaySound(p11)
        p10:Burst(p11)
    end,
    ApplyGate = function(p13, p14) -- ApplyGate | line: 136
        local Board = p13.Board

        if not Board then
            return
        end

        local v9 = p13:IsUnlocked()
        local v10 = Board.Model.Parent == Board.Home

        if not v9 or v10 then
            if not v9 and v10 then
                p13.Hidden[Board.World] = Board.Model
                Board.Model.Parent = nil
            end
        else
            p13.Hidden[Board.World] = nil
            Board.Model.Parent = Board.Home

            if p14 then
                p13:Reveal(Board)
            end
        end
    end,
    Bind = function(p15, p16) -- Bind | line: 156
        p15.Board = false

        local Interactable = p16:FindFirstChild("Interactable")

        if Interactable then
            local v11 = Interactable:FindFirstChild("LikeGoal") or p15.Hidden[p16.Name]

            if v11 and v11:IsA("Model") then
                local DisplayPart = v11:FindFirstChild("DisplayPart")
                local SurfaceGui = DisplayPart and DisplayPart:FindFirstChild("SurfaceGui")
                local v12, v13

                if SurfaceGui then
                    v13 = SurfaceGui:FindFirstChild("Goal")
                    v12 = SurfaceGui:FindFirstChild("Background")
                else
                    v12 = SurfaceGui
                    v13 = SurfaceGui
                end

                local Fill = v12 and v12:FindFirstChild("Fill")

                if v13 and v13:IsA("TextLabel") and Fill and Fill:IsA("GuiObject") then
                    p15.Board = {
                        World = p16.Name,
                        Model = v11,
                        Home = Interactable,
                        Scale = v11:GetScale(),
                        Label = v13,
                        LabelSize = v13.Size,
                        GoalText = SurfaceGui and SurfaceGui:FindFirstChild("GoalText"),
                        Fill = Fill,
                        Sound = DisplayPart and DisplayPart:FindFirstChildWhichIsA("Sound")
                    }
                    p15:ApplyGate(false)
                    p15:Render(false)
                else
                    warn(string.format("like_goal_incomplete: %s has no Goal label or Fill bar", v11:GetFullName()))
                end
            end
        end
    end,
    Init = function(p17) -- Init | line: 194
        p17.Controllers.Map:OnWorldReady(function(p18) -- line: 195
            -- upvalues: p17 (copy)
            p17:Bind(p18)
        end)
        workspace:GetAttributeChangedSignal("LikeGoalLikes"):Connect(function() -- line: 199
            -- upvalues: p17 (copy)
            p17:Render(true)
        end)
        workspace:GetAttributeChangedSignal("LikeGoalTarget"):Connect(function() -- line: 202
            -- upvalues: p17 (copy)
            p17:Render(true)
        end)
        workspace:GetAttributeChangedSignal("LikeGoalReached"):Connect(function() -- line: 205
            -- upvalues: p17 (copy)
            p17:Celebrate()
        end)
        p17.PlayerData:OnUpdate("Level", function() -- line: 209
            -- upvalues: p17 (copy)
            p17:ApplyGate(true)
        end)
    end
}
