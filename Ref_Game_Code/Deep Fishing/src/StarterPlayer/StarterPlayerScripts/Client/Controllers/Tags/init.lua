-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local t1 = {
    __client = true
}

function t1.InTransit(_, p2) -- line: 13
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local Replication = PlayerGui and PlayerGui:FindFirstChild("Replication")

    return Replication ~= nil and (p2:IsDescendantOf(Replication))
end

function t1.Init(p3) -- line: 19
    -- upvalues: Players (copy), RunService (copy), CollectionService (copy)
    for _, descendant in pairs(script:GetDescendants()) do
        if descendant:IsA("ModuleScript") then
            if descendant.Name:find("<UserId>") then
                descendant.Name = descendant.Name:gsub("<UserId>", Players.LocalPlayer.UserId)
            end

            RunService.Heartbeat:Wait()

            local v1 = require(descendant)

            v1.Tag = descendant.Name
            setmetatable(v1, {
                __index = p3
            })

            if rawget(v1, "Init") then
                task.spawn(v1.Init, v1)
            end

            local t3 = {}

            for _, v2 in pairs(CollectionService:GetTagged(v1.Tag)) do
                if p3:InTransit(v2) then
                    t3[v2] = true
                else
                    task.spawn(v1.OnAdded, v1, v2)
                end
            end

            CollectionService:GetInstanceAddedSignal(v1.Tag):Connect(function(p4) -- line: 50
                -- upvalues: p3 (copy), v1 (copy), t3 (copy)
                if p3:InTransit(p4) then
                    t3[p4] = true
                else
                    v1:OnAdded(p4)
                end
            end)
            CollectionService:GetInstanceRemovedSignal(v1.Tag):Connect(function(p5) -- line: 58
                -- upvalues: v1 (copy), t3 (copy)
                if t3[p5] then
                    t3[p5] = nil
                elseif v1.OnRemoved then
                    v1:OnRemoved(p5)
                end
            end)
        end
    end
end

return t1
