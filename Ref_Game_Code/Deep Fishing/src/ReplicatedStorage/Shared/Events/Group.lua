-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")
local t1 = {}
local t2 = {
    Type = "Summon",
    Name = "Glacier Heart",
    Amount = 1
}

local function isInGroup(p1, p2) -- line: 23
    -- upvalues: GroupService (copy)
    local function v1() -- line: 24
        -- upvalues: p2 (copy), GroupService (copy)
        return GroupService:GetGroupsAsync(p2.UserId)
    end

    local ok, result = pcall(v1)

    if not ok or type(result) ~= "table" then
        local IsInGroupAsync = p2.IsInGroupAsync
        local GroupId = p1.Config.GroupId
        local ok, result = pcall(IsInGroupAsync, p2, GroupId)

        return ok and result == true
    end

    for _, v2 in ipairs(result) do
        if v2.Id == p1.Config.GroupId then
            return true
        end
    end

    return false
end

local function navBars() -- line: 47
    -- upvalues: Players (copy)
    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD", 30)

    if not v3 then
        return {}
    end

    local t3 = {}
    local v4 = v3:WaitForChild("Header", 30)
    local v5 = v4 and v4:WaitForChild("Container", 30)
    local v6 = v5 and v5:WaitForChild("Buttons", 30)

    if v6 then
        table.insert(t3, v6)
    end

    local v7 = v3:WaitForChild("Left", 30)
    local v8 = v7 and v7:WaitForChild("ButtonsMobile", 30)

    if v8 then
        table.insert(t3, v8)
    end

    return t3
end

local function removeReward(p3) -- line: 76
    local Interactable = p3:FindFirstChild("Interactable")
    local GroupReward = Interactable and Interactable:FindFirstChild("GroupReward")

    if not GroupReward then
        return
    end

    local Reference = GroupReward:FindFirstChild("Reference")

    if Reference and Reference:IsA("ObjectValue") and Reference.Value then
        Reference.Value:Destroy()
    end

    GroupReward:Destroy()
end

local function rewardButton(p4) -- line: 90
    local Content = p4:FindFirstChild("Content")
    local GroupReward = Content and Content:FindFirstChild("GroupReward")

    return if GroupReward and GroupReward:IsA("GuiObject") then GroupReward else nil
end

function t1.Client(p5) -- line: 96
    -- upvalues: GroupService (copy), navBars (copy), removeReward (copy)
    local v9 = false

    local function onRewardClaimed() -- line: 103
        -- upvalues: p5 (copy), v9 (ref), navBars (copy), removeReward (copy)
        if v9 then
            return
        end

        v9 = true
        task.spawn(function() -- line: 110
            -- upvalues: p5 (copy), removeReward (copy)
            local v10 = p5.Modules.World.WorldFolder.Get(30)

            if v10 then
                removeReward(v10)
            end
        end)
        task.spawn(function() -- line: 116
            -- upvalues: navBars (copy)
            for _, v11 in ipairs((navBars())) do
                local Content = v11:FindFirstChild("Content")
                local GroupReward = Content and Content:FindFirstChild("GroupReward")

                if not (GroupReward and GroupReward:IsA("GuiObject")) then
                    GroupReward = nil
                end

                if GroupReward then
                    GroupReward.Visible = false
                end
            end
        end)
    end

    p5.Controllers.Map:OnWorldReady(function(p6) -- line: 130
        -- upvalues: p5 (copy), removeReward (copy)
        local v12 = p5.PlayerData:Get()

        if v12 and v12.IsGroupRewardClaimed then
            removeReward(p6)
        end
    end)
    p5.PlayerData:OnUpdate("IsGroupRewardClaimed", function(p7) -- line: 137
        -- upvalues: onRewardClaimed (copy)
        if p7 then
            onRewardClaimed()
        end
    end)
    task.spawn(function() -- line: 142
        -- upvalues: p5 (copy), v9 (ref), onRewardClaimed (copy), navBars (copy)
        local v13 = os.clock() + 30

        while true do
            if os.clock() < v13 then
                local v14 = p5.PlayerData:Get()

                if not v14 or v14.IsGroupRewardClaimed == nil then
                    task.wait(0.25)
                    continue
                end

                if v14.IsGroupRewardClaimed then
                    onRewardClaimed()
                elseif not v14.IsInGroup then
                    for _, v15 in ipairs((navBars())) do
                        local Content = v15:FindFirstChild("Content")
                        local GroupReward = Content and Content:FindFirstChild("GroupReward")

                        if not (GroupReward and GroupReward:IsA("GuiObject")) then
                            GroupReward = nil
                        end

                        if GroupReward and not v9 then
                            GroupReward.Visible = true
                        end
                    end
                end

                return
            end

            break
        end
    end)
    p5.Events.Client("GroupReward"):Connect(function() -- line: 179
        -- upvalues: p5 (copy), GroupService (copy)
        local PromptJoinAsync = GroupService.PromptJoinAsync
        local GroupId = p5.Config.GroupId

        if pcall(PromptJoinAsync, GroupService, GroupId) then
            p5.Events.Client("IsInGroupAsync"):Fire(true)
        end
    end)
end

function t1.Server(p8) -- line: 200
    -- upvalues: Players (copy), t2 (copy), isInGroup (copy)
    p8.Events.Server("GroupReward"):Connect(function(p9) -- line: 201
        -- upvalues: p8 (copy), t2 (copy)
        local Profile = p8.Server.ProfileStore:GetProfile(p9)

        if Profile then
            if Profile.Data.IsInGroup then
                if not Profile.Data.IsGroupRewardClaimed then
                    Profile.Data.IsGroupRewardClaimed = true
                    Profile:Replicate({
                        IsGroupRewardClaimed = true
                    })
                    p8.Server.Controllers.Economy.Reward:Grand(p9, table.clone(t2))
                    p8.Utils.Messaging.Notification({
                        Style = "Reward",
                        Sound = "Magic_Logo",
                        Player = p9,
                        Text = "Group Reward: <font color=\"#78EB78\">+" .. t2.Amount .. "</font> " .. t2.Name .. "!"
                    })
                end
            else
                p8.Events.Server("GroupReward"):Fire(true, p9)
            end
        end
    end)

    local t4 = {}

    Players.PlayerRemoving:Connect(function(p10) -- line: 233
        -- upvalues: t4 (copy)
        t4[p10] = nil
    end)
    p8.Events.Server("IsInGroupAsync"):Connect(function(p11) -- line: 237
        -- upvalues: p8 (copy), t4 (copy), isInGroup (copy)
        local Profile = p8.Server.ProfileStore:GetProfile(p11)

        if not Profile or Profile.Data.IsInGroup or t4[p11] then
            return
        end

        t4[p11] = true
        task.spawn(function() -- line: 247
            -- upvalues: p11 (copy), Profile (copy), p8 (copy), t4 (copy), isInGroup (copy)
            for i = 1, 6 do
                if not p11.Parent then
                    break
                end

                if isInGroup(p8, p11) then
                    Profile.Data.IsInGroup = true

                    if Profile._player_object then
                        Profile._player_object:SetAttribute("IsInGroup", true)
                    end

                    Profile:Replicate({
                        IsInGroup = true
                    })
                    break
                end

                if i < 6 then
                    task.wait(2)
                end
            end

            t4[p11] = nil
        end)
    end)
end

return t1
