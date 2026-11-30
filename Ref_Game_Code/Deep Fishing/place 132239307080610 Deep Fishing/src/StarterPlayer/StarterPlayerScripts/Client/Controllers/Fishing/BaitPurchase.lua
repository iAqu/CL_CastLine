-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {}
local WorldFolder = require(game.ReplicatedStorage.Shared.Modules.World.WorldFolder)

local function findNPC() -- line: 14
    -- upvalues: WorldFolder (copy)
    local v1 = WorldFolder.Path({ "Map", "NPC_Baits" })

    v1 = v1 and (v1.PrimaryPart or v1:FindFirstChild("HumanoidRootPart"))

    return if v1 and v1:IsA("BasePart") then v1 else nil
end

function t1.Fly(p1, p2, p3) -- line: 20
    -- upvalues: Players (copy), RunService (copy), findNPC (copy)
    local Character = p2.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v2 = findNPC()

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and v2 then
        local Bait = p1.Modules.World.PrefabFolder.Get("Bait")
        local v3 = Bait and Bait:FindFirstChild(p3)

        if not v3 then
            return
        end

        local clone = v3:Clone()
        local t2 = {}
        local t3 = {}

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanQuery = false
                descendant.CanTouch = false
                descendant.CastShadow = false
                table.insert(t2, descendant)
                t3[descendant] = descendant.Transparency
            end
        end

        if #t2 == 0 then
            clone:Destroy()
        else
            local _, BoundingBox = clone:GetBoundingBox()

            local function v4() -- line: 54
                -- upvalues: clone (copy), BoundingBox (copy)
                clone:ScaleTo(1.8 / math.max(BoundingBox.Magnitude, 0.1))
            end

            pcall(v4)
            clone:PivotTo(CFrame.new(v2.Position + Vector3.new(0, 2, 0)))
            clone.Parent = workspace

            if p2 == Players.LocalPlayer then
                p1.Modules.Sound.Play("Buy")
            end

            local v5 = v2.Position + Vector3.new(0, 2, 0)
            local v8 = Vector3.new(math.random(), math.random(), math.random()) * 9
            local elapsed = os.clock()
            local connection

            connection = RunService.RenderStepped:Connect(function() -- line: 68
                -- upvalues: p2 (copy), clone (copy), t2 (copy), t3 (copy), v5 (copy), v8 (copy), elapsed (copy), connection (ref)
                local Character = p2.Character
                local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if not HumanoidRootPart or not clone.Parent then
                    connection:Disconnect()
                    clone:Destroy()

                    return
                end

                local v10 = math.clamp((os.clock() - elapsed) / 0.55, 0, 1)
                local v14 = v5:Lerp(HumanoidRootPart.Position + Vector3.new(0, 1.5, 0), v10) + Vector3.new(0, math.sin(v10 * 3.141592653589793) * 6, 0)

                clone:PivotTo(CFrame.new(v14) * CFrame.Angles(v8.X * v10, v8.Y * v10, v8.Z * v10))

                if v10 > 0.75 then
                    local v15 = (v10 - 0.75) / 0.25

                    for _, v16 in ipairs(t2) do
                        v16.Transparency = t3[v16] + (1 - t3[v16]) * v15
                    end
                end

                if v10 >= 1 then
                    connection:Disconnect()
                    clone:Destroy()
                end
            end)
        end
    end
end

function t1.Init(p4) -- line: 95
    p4.Events.Client("BaitPurchased"):Connect(function(p5, p6) -- line: 96
        -- upvalues: p4 (copy)
        if typeof(p5) == "Instance" and p5:IsA("Player") and type(p6) == "string" then
            p4:Fly(p5, p6)
        end
    end)
end

return t1
