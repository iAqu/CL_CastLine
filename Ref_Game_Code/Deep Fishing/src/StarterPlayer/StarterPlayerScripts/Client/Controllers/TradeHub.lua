-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local TeleportCover = require(ReplicatedStorage.Shared.Modules.UI.TeleportCover)
local t1 = {}

local function setTeleportGui(p1) -- line: 12
    -- upvalues: TeleportService (copy)
    local function v1() -- line: 13
        -- upvalues: p1 (copy), TeleportService (copy)
        TeleportService:SetTeleportGui(p1)
    end

    local ok, result = pcall(v1)

    if not ok then
        warn(string.format("TradeHub SetTeleportGui failed: %s", (tostring(result))))
    end
end

function t1.Leave(p2) -- line: 21
    -- upvalues: Players (copy), TeleportCover (copy), setTeleportGui (copy)
    if p2.CoverGui then
        return
    end

    local Teleporting = TeleportCover.Build(Players.LocalPlayer:WaitForChild("PlayerGui"), "Teleporting")

    p2.CoverGui = Teleporting
    setTeleportGui(Teleporting)
    TeleportCover.Cover(Teleporting)

    if p2.CoverGui == Teleporting then
        setTeleportGui(Teleporting)
        task.delay(90, function() -- line: 34
            -- upvalues: p2 (copy), Teleporting (copy)
            if p2.CoverGui == Teleporting then
                p2:Stay()
            end
        end)
    end
end

function t1.Stay(p3) -- line: 41
    -- upvalues: TeleportService (copy), TeleportCover (copy)
    local CoverGui = p3.CoverGui

    if not CoverGui then
        return
    end

    p3.CoverGui = nil

    local function v2() -- line: 47
        -- upvalues: TeleportService (copy)
        TeleportService:SetTeleportGui(nil)
    end

    pcall(v2)
    TeleportCover.Reveal(CoverGui)
end

function t1.Init(p4) -- line: 53
    p4.Events.Client("TradeHub"):Connect(function(p5) -- line: 54
        -- upvalues: p4 (copy)
        if p5 == "Leaving" then
            task.spawn(p4.Leave, p4)
        elseif p5 == "Failed" then
            task.spawn(p4.Stay, p4)
        end
    end)
end

return t1
