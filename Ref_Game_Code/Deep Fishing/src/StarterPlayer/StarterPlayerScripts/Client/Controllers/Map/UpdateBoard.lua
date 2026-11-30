-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local SocialService = game:GetService("SocialService")

return {
    Boards = {},
    ConfigData = {},
    DefaultImages = setmetatable({}, {
        __mode = "k"
    }),
    FetchEvent = function(p1) -- FetchEvent | line: 30
        -- upvalues: SocialService (copy)
        local GetExperienceEventAsync = SocialService.GetExperienceEventAsync
        local EventId = p1.Config.EventId
        local ok, result = pcall(GetExperienceEventAsync, SocialService, EventId)

        return if ok then result else nil
    end,
    ToUnix = function(_, p3) -- ToUnix | line: 38
        return if p3 then DateTime.fromUniversalTime(p3.Year, p3.Month, p3.Day, p3.Hour, p3.Minute, p3.Second, p3.Millisecond).UnixTimestamp else nil
    end,
    IsRegistered = function(_, p5) -- IsRegistered | line: 53
        return p5.UserRsvpStatus == Enum.RsvpStatus.Going
    end,
    Trigger = function(p6) -- Trigger | line: 59
        p6.UI:Get("Header"):PromptEventRsvp()
        p6:Refresh()
    end,
    Clear = function(p7) -- Clear | line: 64
        for _, v1 in ipairs(p7.Boards) do
            if v1.Prompt then
                v1.Prompt.Clear()
            end
        end

        p7.Boards = {}
    end,
    Compose = function(p8, p9) -- Compose | line: 73
        local TimerAttachment = p9:FindFirstChild("TimerAttachment")
        local StatusAttachment = p9:FindFirstChild("StatusAttachment")
        local ProximityAttachment = p9:FindFirstChild("ProximityAttachment")
        local Display = p9:FindFirstChild("Display")
        local BillboardGui = TimerAttachment and TimerAttachment:FindFirstChild("BillboardGui")
        local BillboardGui2 = StatusAttachment and StatusAttachment:FindFirstChild("BillboardGui")
        local v2 = Display and Display:FindFirstChild("SurfaceGui")
        local TextLabel = BillboardGui and BillboardGui:FindFirstChild("TextLabel")
        local TextLabel2 = v2 and v2:FindFirstChild("TextLabel")
        local ImageLabel = v2 and v2:FindFirstChild("ImageLabel")

        if ImageLabel and p8.DefaultImages[ImageLabel] == nil then
            p8.DefaultImages[ImageLabel] = ImageLabel.Image
        end

        if BillboardGui and TextLabel and ProximityAttachment then
            return {
                Board = p9,
                TimerBillboard = BillboardGui,
                TimerLabel = TextLabel,
                StatusBillboard = BillboardGui2,
                DisplayLabel = TextLabel2,
                DisplayImage = ImageLabel,
                Prompt = p8.Modules.Interaction.Proximity.Create(function() -- line: 108
                    -- upvalues: p8 (copy)
                    p8:Trigger()
                end, {
                    Name = "EventRsvpProximity",
                    MaxActivationDistance = 10,
                    ActionText = "Register",
                    Parent = ProximityAttachment,
                    HighlightParent = p9
                })
            }
        end

        warn(string.format("update_board_incomplete: %s has no countdown billboard or no prompt anchor", p9:GetFullName()))

        return nil
    end,
    Bind = function(p10, p11) -- Bind | line: 123
        p10:Clear()

        local Interactable = p11:FindFirstChild("Interactable")

        if Interactable then
            for _, child in ipairs(Interactable:GetChildren()) do
                if child.Name == "UpdateBoard" then
                    local v4 = p10:Compose(child)

                    if v4 then
                        table.insert(p10.Boards, v4)
                    end
                end
            end

            p10:Render()
        end
    end,
    Apply = function(p12, p13, p14, p15) -- Apply | line: 145
        p13.TimerBillboard.Enabled = p14

        if p13.DisplayLabel then
            p13.DisplayLabel.Visible = p14
        end

        if p13.StatusBillboard then
            p13.StatusBillboard.Enabled = p14 and p15
        end

        if p13.Prompt and p13.Prompt.Instance and p14 ~= p13.Visible then
            p12.Modules.Interaction.Proximity.SetEnabled(p13.Prompt.Instance, p14)
        end

        p13.Visible = p14
    end,
    ApplyImage = function(p16, p17, p18) -- ApplyImage | line: 164
        local DisplayImage = p17.DisplayImage

        if not DisplayImage then
            return
        end

        local v5 = if p18 then p16.ConfigData[p18] else nil
        local v6 = if type(v5) ~= "number" or not (v5 > 0) then p16.DefaultImages[DisplayImage] else string.format("rbxassetid://%d", v5)

        if DisplayImage.Image ~= v6 then
            DisplayImage.Image = v6
        end
    end,
    RenderHeader = function(p19, p20) -- RenderHeader | line: 190
        -- upvalues: Time (copy)
        p19.Controllers.Hud.AdminAbuseTimer:Render(p20)

        local Header = p19.UI:Get("Header")

        if Header and Header.SetUpdateCountdown then
            if p20 then
                local v7 = p20 - Time.Now()

                if v7 > 0 then
                    Header:SetUpdateCountdown(v7 <= 21600 and "Countdown" or "Hidden", v7)
                elseif -v7 <= 300 then
                    Header:SetUpdateCountdown("Live")
                else
                    Header:SetUpdateCountdown("Hidden")
                end
            else
                Header:SetUpdateCountdown("Hidden")
            end
        end
    end,
    Render = function(p21) -- Render | line: 214
        -- upvalues: Time (copy)
        local Event = p21.Event

        if not Event or Event.HasEnded then
            p21:RenderHeader(nil)

            for _, v16 in ipairs(p21.Boards) do
                p21:Apply(v16, false, false)
                p21:ApplyImage(v16, nil)
            end
        else
            local v10 = p21:ToUnix(Event.StartTime)

            p21:RenderHeader(v10)

            local v8 = if v10 then v10 - Time.Now() else 0
            local v11 = not Event.HasStarted and v8 > 0
            local v12 = string.format("Event: %s", Event.Title)
            local v13 = if p21:IsRegistered(Event) then "Registered" else "Register"
            local v14 = if v11 then p21.Utils.Common.Elapsed(v8, "Full") else string.format("Event %s is now", Event.Title)

            for _, v15 in ipairs(p21.Boards) do
                p21:Apply(v15, true, v11)
                p21:ApplyImage(v15, v11 and "Event_Image_Id_Upcoming" or "Event_Image_Id_Active")

                if v15.DisplayLabel then
                    v15.DisplayLabel.Text = v12
                end

                v15.TimerLabel.Text = v14

                if v15.Prompt and v15.Prompt.Instance then
                    v15.Prompt.Instance.ActionText = v13
                end
            end
        end
    end,
    Refresh = function(p22) -- Refresh | line: 250
        p22.Event = p22:FetchEvent()
        p22:Render()
    end,
    Init = function(p23) -- Init | line: 255
        p23.Controllers.Map:OnWorldReady(function(p24) -- line: 256
            -- upvalues: p23 (copy)
            p23:Bind(p24)
        end)

        local Replica = p23.Controllers.Replica

        Replica.RequestData()
        Replica.OnNew("Configs", function(p25) -- line: 262
            -- upvalues: p23 (copy)
            p23.ConfigData = p25.Data
            p23:Render()
        end)
        task.spawn(function() -- line: 267
            -- upvalues: p23 (copy)
            while true do
                p23:Refresh()
                task.wait(60)
            end
        end)
        task.spawn(function() -- line: 274
            -- upvalues: p23 (copy)
            while true do
                task.wait(1)
                p23:Render()
            end
        end)
    end
}
