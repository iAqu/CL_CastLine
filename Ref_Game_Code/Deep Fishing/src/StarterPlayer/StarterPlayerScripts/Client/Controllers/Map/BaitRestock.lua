-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local v1 = Color3.fromRGB(120, 255, 170)

return {
    Pulse = function(p1) -- Pulse | line: 15
        -- upvalues: TweenService (copy), Debris (copy), v1 (copy)
        local v2 = p1.Modules.World.WorldFolder.Path({ "Map", "NPC_Baits" })

        if not v2 then
            return
        end

        local RestockPulse = v2:FindFirstChild("RestockPulse")

        if RestockPulse then
            RestockPulse:Destroy()
        end

        local Highlight = Instance.new("Highlight")

        Highlight.Name = "RestockPulse"
        Highlight.FillColor = v1
        Highlight.OutlineColor = v1
        Highlight.FillTransparency = 1
        Highlight.OutlineTransparency = 1
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        Highlight.Adornee = v2
        Highlight.Parent = v2
        TweenService:Create(Highlight, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 0.55,
            OutlineTransparency = 0
        }):Play()
        task.delay(0.35, function() -- line: 42
            -- upvalues: Highlight (copy), TweenService (copy)
            if Highlight.Parent then
                TweenService:Create(Highlight, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play()
            end
        end)
        Debris:AddItem(Highlight, 1.35)
    end,
    Init = function(p2) -- Init | line: 55
        p2.PlayerData:OnUpdate("BaitShop", function() -- line: 56
            -- upvalues: p2 (copy)
            local BaitShop = p2.PlayerData:Get().BaitShop
            local ExpireTimestamp = BaitShop and BaitShop.ExpireTimestamp or 0

            if p2.LastExpire ~= nil then
                if ExpireTimestamp ~= p2.LastExpire then
                    p2.LastExpire = ExpireTimestamp
                    p2:Pulse()
                end
            else
                p2.LastExpire = ExpireTimestamp
            end
        end)
    end
}
