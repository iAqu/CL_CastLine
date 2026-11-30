-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Debris = game:GetService("Debris")
local t1 = {
    _registry = {},
    _hideDepth = 0,
    _frames = {},
    _objectColors = {}
}

function t1.RegisterFrame(p1, p2) -- line: 19
    -- upvalues: t1 (copy)
    t1._frames[p1] = p2

    local v1, ObjectText

    if p2 then
        v1 = t1._objectColors[p1]

        if v1 then
            local Content = p2:FindFirstChild("Content")

            ObjectText = Content and Content:FindFirstChild("ObjectText")

            if ObjectText then
                ObjectText.TextColor3 = v1
            end
        end
    end
end

function t1.Create(p3, p4) -- line: 33
    -- upvalues: Debris (copy), t1 (copy)
    if p4.Parent then
        local t2 = {}
        local t3 = t2

        t2.Instance = Instance.new("ProximityPrompt")
        t2.Instance.RequiresLineOfSight = false
        t2.Instance.MaxActivationDistance = 5
        t2.Instance.Style = Enum.ProximityPromptStyle.Custom
        t2.Highlight = nil

        for v2, v3 in pairs(p4) do
            if v2 == "HighlightParent" then
                t2.HighlightParent = v3
            else
                t2.Instance[v2] = v3
            end
        end

        t2.Connections = {}

        t3.Clear = function() -- line: 58
            -- upvalues: p3 (ref), t3 (ref), Debris (copy), t1 (copy)
            if not t3 then
                return
            end

            t1._registry[t3.Instance] = nil
            t1._frames[t3.Instance] = nil
            t1._objectColors[t3.Instance] = nil

            for _, v5 in pairs(t3.Connections) do
                if v5.Connected then
                    v5:Disconnect()
                end
            end

            if t3.Highlight then
                Debris:AddItem(t3.Highlight, 0)
            end

            Debris:AddItem(t3.Instance, 0)
            p3 = nil

            if t3.Instance then
                t1._registry[t3.Instance] = nil
            end

            for _, _ in pairs(t3) do
            end

            t3 = nil
        end

        t3.SetObjectColor = function(p5) -- line: 91
            -- upvalues: t3 (ref), t1 (copy)
            t1._objectColors[t3.Instance] = p5

            local v7 = t1._frames[t3.Instance]

            if not v7 then
                return
            end

            local Content = v7:FindFirstChild("Content")
            local ObjectText = Content and Content:FindFirstChild("ObjectText")

            if ObjectText then
                ObjectText.TextColor3 = p5
            end
        end

        t3.CreateHighlight = function() -- line: 103
            -- upvalues: p4 (copy), t3 (ref)
            local HighlightParent = t3.HighlightParent

            if not HighlightParent then
                HighlightParent = if p4.Parent:IsA("Model") then p4.Parent else nil
            end

            local v9 = HighlightParent

            if not HighlightParent then
                local Parent = if p4.Parent and p4.Parent:IsA("Attachment") then p4.Parent else nil

                if Parent and Parent.Parent and Parent.Parent:IsA("Model") then
                    v9 = Parent.Parent
                end
            end

            if not v9 then
                return nil
            end

            local Highlight = Instance.new("Highlight")

            Highlight.Name = "Highlight_Proximity"
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.FillTransparency = 1
            Highlight.Enabled = false
            Highlight.Parent = v9

            return Highlight
        end

        table.insert(t3.Connections, t3.Instance.Triggered:Connect(function(p6) -- line: 124
            -- upvalues: p3 (ref), t3 (ref)
            p3({
                Instance = t3.Instance,
                Player = p6,
                Clear = t3.Clear
            })
        end))
        table.insert(t3.Connections, t3.Instance.PromptShown:Connect(function() -- line: 134
            -- upvalues: t3 (ref)
            if t3 and t3.Highlight then
                t3.Highlight.Enabled = true
            end
        end))
        table.insert(t3.Connections, t3.Instance.PromptHidden:Connect(function() -- line: 142
            -- upvalues: t3 (ref)
            if t3 and t3.Highlight then
                t3.Highlight.Enabled = false
            end
        end))
        table.insert(t3.Connections, t3.Instance.AncestryChanged:Connect(function(_, p8) -- line: 150
            -- upvalues: t3 (ref)
            if t3 and not (p8 and t3.Instance) then
                t3.Clear()
            end
        end))

        if t3 and t3.CreateHighlight then
            local v14 = t3.CreateHighlight()

            t3.Highlight = v14

            if t3.Highlight then
                table.insert(t3.Connections, t3.Highlight.AncestryChanged:Connect(function(_, p10) -- line: 164
                    -- upvalues: t3 (ref)
                    if t3 and not p10 then
                        t3.Highlight = nil
                    end
                end))
            end
        end

        t1._registry[t3.Instance] = {
            wasEnabled = t3.Instance.Enabled
        }

        if t1._hideDepth > 0 then
            t3.Instance.Enabled = false
        end

        return t3
    end

    warn(debug.traceback("no parent provided"))

    return nil
end

function t1.Hide() -- line: 182
    -- upvalues: t1 (copy)
    t1._hideDepth += 1

    if t1._hideDepth == 1 then
        for v16, v17 in pairs(t1._registry) do
            v17.wasEnabled = v16.Enabled
            v16.Enabled = false
        end
    end
end

function t1.Register(p11) -- line: 194
    -- upvalues: t1 (copy)
    if t1._registry[p11] then
        return
    end

    t1._registry[p11] = {
        wasEnabled = p11.Enabled
    }

    if t1._hideDepth > 0 then
        p11.Enabled = false
    end

    p11.Destroying:Once(function() -- line: 202
        -- upvalues: p11 (copy), t1 (copy)
        t1._registry[p11] = nil
        t1._frames[p11] = nil
        t1._objectColors[p11] = nil
    end)
end

function t1.SetEnabled(p12, p13) -- line: 212
    -- upvalues: t1 (copy)
    local v18 = t1._registry[p12]

    if not (t1._hideDepth > 0) or not v18 then
        if p12.Enabled ~= p13 then
            p12.Enabled = p13
        end
    else
        v18.wasEnabled = p13
    end
end

function t1.Show() -- line: 223
    -- upvalues: t1 (copy)
    if t1._hideDepth <= 0 then
        t1._hideDepth = 0
    else
        t1._hideDepth -= 1

        if t1._hideDepth == 0 then
            for v19, v20 in pairs(t1._registry) do
                if v20.wasEnabled ~= nil then
                    v19.Enabled = v20.wasEnabled
                else
                    v19.Enabled = true
                end
            end
        end
    end
end

return t1
