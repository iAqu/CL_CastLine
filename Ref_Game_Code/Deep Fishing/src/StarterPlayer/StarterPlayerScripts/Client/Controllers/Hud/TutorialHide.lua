-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Tutorial = require(ReplicatedStorage.Shared.Events.Tutorial)

return {
    Changed = Instance.new("BindableEvent"),
    Hides = function(p1, p2) -- Hides | line: 40
        if p1.Released == false then
            return (p2:HasTag("TutorialHide"))
        end

        return false
    end,
    Played = function(p3) -- Played | line: 46
        local elapsed = os.clock()

        return (math.max(p3.PlayedBase + (elapsed - p3.PlayedAt), elapsed - p3.StartedAt))
    end,
    Anchor = function(p4) -- Anchor | line: 51
        local v3 = p4.PlayerData:Get()
        local v4 = v3 and v3.Stats
        local v6 = tonumber(v4 and v4.SecondsPlayed)

        if v6 and v6 ~= p4.PlayedBase then
            p4.PlayedBase = v6
            p4.PlayedAt = os.clock()
        end
    end,
    ReleaseReason = function(p5) -- ReleaseReason | line: 62
        -- upvalues: Tutorial (copy)
        local v7 = p5.PlayerData:Get()

        if not v7 then
            return "NoData"
        end

        if Tutorial.IsDone(v7.Tutorial) then
            return "TutorialDone"
        end

        return if p5:Played() >= 300 then "Playtime" else nil
    end,
    Hide = function(p6, p7) -- Hide | line: 76
        if p6.Released or not (p7:IsA("GuiObject") or p7:IsA("LayerCollector")) or not p7:IsDescendantOf(p6.PlayerGui) then
            return
        end

        local v8 = p6.Scales[p7]

        if v8 and v8.Parent == p7 then
            return
        end

        local UIScale = Instance.new("UIScale")

        UIScale.Name = "TutorialHideScale"
        UIScale.Scale = 0
        UIScale:AddTag("TutorialHideScale")
        UIScale.Parent = p7

        for _, child in ipairs(p7:GetChildren()) do
            if child ~= UIScale and child:IsA("UIScale") and not child:HasTag("TutorialHideScale") then
                child.Parent = UIScale
                child.Parent = p7
            end
        end

        p6.Scales[p7] = UIScale
    end,
    Release = function(p8, p9) -- Release | line: 102
        -- upvalues: CollectionService (copy)
        if p8.Released then
            return
        end

        p8.Released = true
        p8.ReleasedBecause = p9
        CollectionService:GetInstanceAddedSignal("TutorialHideScale"):Connect(function(p10) -- line: 109
            task.defer(p10.Destroy, p10)
        end)

        for _, v9 in ipairs(CollectionService:GetTagged("TutorialHideScale")) do
            local Destroy = v9.Destroy

            pcall(Destroy, v9)
        end

        table.clear(p8.Scales)
        p8.Changed:Fire()
    end,
    Step = function(p11) -- Step | line: 119
        -- upvalues: CollectionService (copy)
        local v10 = p11:ReleaseReason()

        if v10 then
            p11:Release(v10)
        else
            for _, v11 in ipairs(CollectionService:GetTagged("TutorialHide")) do
                p11:Hide(v11)
            end
        end
    end,
    Guard = function(p12, p13) -- Guard | line: 130
        if not p12.Released then
            local ok, result = pcall(p13)

            if not ok then
                warn(string.format("TutorialHide: %s -- showing every tagged element", (tostring(result))))
                p12:Release("Error")
            end
        end
    end,
    Init = function(p14) -- Init | line: 141
        -- upvalues: CollectionService (copy), Players (copy)
        p14.Released = false
        p14.ReleasedBecause = nil
        p14.Scales = setmetatable({}, {
            __mode = "k"
        })
        p14.StartedAt = os.clock()
        p14.PlayedBase = 0
        p14.PlayedAt = p14.StartedAt
        p14:Guard(function() -- line: 149
            -- upvalues: p14 (copy), CollectionService (copy), Players (copy)
            p14.PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
            p14:Anchor()
            p14.PlayerData:OnUpdate("Stats", function() -- line: 153
                -- upvalues: p14 (copy)
                p14:Guard(function() -- line: 154
                    -- upvalues: p14 (copy)
                    p14:Anchor()
                end)
            end)
            p14.PlayerData:OnUpdate("Tutorial", function() -- line: 158
                -- upvalues: p14 (copy)
                p14:Guard(function() -- line: 159
                    -- upvalues: p14 (copy)
                    p14:Step()
                end)
            end)
            CollectionService:GetInstanceAddedSignal("TutorialHide"):Connect(function() -- line: 163
                -- upvalues: p14 (copy)
                p14:Guard(function() -- line: 164
                    -- upvalues: p14 (copy)
                    p14:Step()
                end)
            end)
            p14:Step()
        end)
        p14.Changed:Fire()
        task.spawn(function() -- line: 173
            -- upvalues: p14 (copy)
            while not p14.Released do
                task.wait(1)
                p14:Guard(function() -- line: 176
                    -- upvalues: p14 (copy)
                    p14:Step()
                end)
            end
        end)
    end
}
