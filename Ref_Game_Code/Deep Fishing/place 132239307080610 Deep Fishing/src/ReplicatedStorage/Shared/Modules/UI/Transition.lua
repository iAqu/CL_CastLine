-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = Color3.new(0, 0, 0)

return {
    Build = function(p1) -- Build | line: 17
        -- upvalues: Players (copy), v1 (copy)
        if p1.Gui and p1.Gui.Parent then
            return p1.Gui
        end

        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Name = "Transition"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.DisplayOrder = 1E+06
        ScreenGui.Enabled = false
        ScreenGui.Parent = PlayerGui
        p1.Squares = {}

        for i = 0, 4 do
            for j = 0, 7 do
                local Frame = Instance.new("Frame")

                Frame.Name = string.format("Square_%d_%d", j, i)
                Frame.BorderSizePixel = 0
                Frame.BackgroundColor3 = v1
                Frame.BackgroundTransparency = 1
                Frame.Size = UDim2.fromScale(0.127, 0.202)
                Frame.Position = UDim2.fromScale(j / 8, i / 5)
                Frame.Parent = ScreenGui
                table.insert(p1.Squares, {
                    Frame = Frame,
                    Band = j + i
                })
            end
        end

        p1.Gui = ScreenGui

        return ScreenGui
    end,
    Fade = function(p2, p3, p4) -- Fade | line: 53
        -- upvalues: TweenService (copy)
        p2:Build()

        for _, v2 in ipairs(p2.Squares) do
            local v3 = if p4 then 11 - v2.Band else v2.Band

            task.delay(v3 * 0.035, function() -- line: 58
                -- upvalues: p3 (copy), v2 (copy), TweenService (copy)
                TweenService:Create(v2.Frame, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = p3
                }):Play()
            end)
        end

        task.wait(0.605)
    end,
    In = function(p5) -- In | line: 70
        p5:Build()
        p5.Gui.Enabled = true
        p5:Fade(0, false)
    end,
    Out = function(p6) -- Out | line: 77
        p6:Build()
        p6:Fade(1, true)
        p6.Gui.Enabled = false
    end
}
