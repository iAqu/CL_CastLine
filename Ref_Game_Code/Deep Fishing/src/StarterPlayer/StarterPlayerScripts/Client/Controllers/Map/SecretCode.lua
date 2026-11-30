-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = Color3.fromRGB(255, 215, 80)
local v2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.In)

return {
    Paint = function(p1, p2, p3) -- Paint | line: 23
        local SecretCodeConfig = p1.Config.SecretCodeConfig

        for _, child in ipairs(p2:GetChildren()) do
            local v4 = tonumber(string.match(child.Name, "%d+$"))
            local v5 = child:FindFirstChildWhichIsA("TextLabel", true)

            if v4 and v5 and not (v4 < 1) and not (SecretCodeConfig.Digits < v4) then
                v5.Text = SecretCodeConfig.Hint(p3, v4)
            end
        end
    end,
    Burst = function(p4, p5) -- Burst | line: 36
        -- upvalues: Debris (copy)
        local Part = Instance.new("Part")

        Part.Name = "SecretCodeBurst"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(1, 1, 1)
        Part.CFrame = p5.CFrame
        Part.Parent = workspace
        p4.Modules.VFX.ParticleVFX.Play(Part, p4.Modules.VFX.ParticleVFX.Effect("Boost"), 0.4)
        Debris:AddItem(Part, 5)
    end,
    Vanish = function(p6, p7) -- Vanish | line: 51
        -- upvalues: TweenService (copy), v1 (copy), v2 (copy), v3 (copy)
        local Children = p7:GetChildren()

        for v6, v7 in ipairs(Children) do
            task.delay((v6 - 1) * 0.25, function() -- line: 54
                -- upvalues: p6 (copy), v7 (copy), TweenService (copy), v1 (copy), v2 (copy), v3 (copy)
                if v7.Parent then
                    local v8 = v7:FindFirstChildWhichIsA("TextLabel", true)

                    if v8 then
                        TweenService:Create(v8, v2, {
                            TextColor3 = v1
                        }):Play()
                    end

                    task.wait(0.45)

                    if v7.Parent then
                        if v7:IsA("BasePart") then
                            p6:Burst(v7)
                            TweenService:Create(v7, v3, {
                                Transparency = 1
                            }):Play()
                        end

                        if v8 then
                            TweenService:Create(v8, v3, {
                                TextTransparency = 1
                            }):Play()

                            local UIStroke = v8:FindFirstChildWhichIsA("UIStroke")

                            if UIStroke then
                                TweenService:Create(UIStroke, v3, {
                                    Transparency = 1
                                }):Play()
                            end
                        end
                    end
                end
            end)
        end

        task.delay(math.max(#Children - 1, 0) * 0.25 + 0.45 + v3.Time, function() -- line: 81
            -- upvalues: p7 (copy)
            p7:Destroy()
        end)
    end,
    Celebrate = function(p8) -- Celebrate | line: 86
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            p8.Modules.VFX.ParticleVFX.Play(HumanoidRootPart, p8.Modules.VFX.ParticleVFX.Effect("LevelUp"), 0.6)
        end
    end,
    Init = function(p9) -- Init | line: 95
        local v10 = p9.PlayerData:Get()

        p9.Redeemed = v10 ~= nil and v10.SecretCodeRedeemed == true
        p9.Controllers.Map:OnWorldReady(function(p10) -- line: 103
            -- upvalues: p9 (copy)
            if p10.Name ~= p9.Config.SecretCodeConfig.World then
                return
            end

            local Interactable = p10:FindFirstChild("Interactable")
            local SecretCode = Interactable and Interactable:FindFirstChild("SecretCode")

            if SecretCode then
                p9.Folder = SecretCode

                if p9.Redeemed then
                    SecretCode:Destroy()
                else
                    local v12 = p9.PlayerData:Get()

                    p9:Paint(SecretCode, v12 and v12.SecretCode or "")
                end
            end
        end)
        p9.PlayerData:OnUpdate("SecretCode", function(p11) -- line: 122
            -- upvalues: p9 (copy)
            local Folder = p9.Folder

            if not p9.Redeemed and Folder and Folder.Parent then
                p9:Paint(Folder, p11 or "")
            end
        end)
        p9.PlayerData:OnUpdate("SecretCodeRedeemed", function(p12) -- line: 130
            -- upvalues: p9 (copy)
            if not p12 or p9.Redeemed then
                return
            end

            p9.Redeemed = true
            p9:Celebrate()

            local Folder = p9.Folder

            if Folder and Folder.Parent then
                if Folder:IsDescendantOf(workspace) then
                    p9:Vanish(Folder)
                else
                    Folder:Destroy()
                end
            end
        end)
    end
}
