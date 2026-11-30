-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local NotificationConfig = require(ReplicatedStorage.Shared.Config.NotificationConfig)
local n1 = 0
local self = setmetatable({}, {
    __mode = "k"
})
local v2 = false
local t1 = {}

function t1.NextOrder() -- line: 22
    -- upvalues: n1 (ref)
    n1 += 1

    return n1
end

function t1.Preset(p1) -- line: 27
    -- upvalues: NotificationConfig (copy)
    return NotificationConfig.Styles[p1 or "Default"] or NotificationConfig.Styles.Default
end

function t1.Resolve(p2) -- line: 31
    -- upvalues: NotificationConfig (copy), t1 (copy)
    local v3 = t1.Preset(p2.Style)

    return p2.TextColor3 or v3.Text, NotificationConfig.Stroke
end

function t1.Apply(p3, p4) -- line: 36
    -- upvalues: t1 (copy)
    local v4, v5 = t1.Resolve(p4)

    p3.TextColor3 = v4

    local UIStroke = p3:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Color = v5
    end
end

function t1.Wrap(p5, p6) -- line: 45
    -- upvalues: t1 (copy)
    if t1.Preset(p6.Style).Rainbow then
        return "<rainbow>" .. p5 .. "</rainbow>"
    end

    return p5
end

local function rainbowSpan(p7, p8) -- line: 52
    -- upvalues: NotificationConfig (copy)
    local t4 = {}
    local v6 = #p7
    local n2 = 0
    local n3 = 0
    local n4 = 1

    while n4 <= v6 do
        local v7, v8, v9

        if string.sub(p7, n4, n4) == "<" then
            v7 = string.find(p7, ">", n4, true)

            if v7 then
                v9 = true
            else
                v8 = string.find(p7, "<", n4 + 1, true) or v6 + 1
                v9 = false
            end
        else
            v8 = string.find(p7, "<", n4 + 1, true) or v6 + 1
            v9 = false
        end

        if v9 then
            local v10 = string.sub(p7, n4, v7)

            if string.match(v10, "^</%s*font") then
                n3 = math.max(0, n3 - 1)
            elseif string.match(v10, "^<%s*font") then
                n3 += 1
            end

            table.insert(t4, v10)
            n4 = v7 + 1
        else
            local v13 = string.sub(p7, n4, v8 - 1)

            n4 = v8

            for v14, v15 in utf8.graphemes(v13) do
                local v16 = string.sub(v13, v14, v15)

                if n3 > 0 or string.match(v16, "^%s$") then
                    table.insert(t4, v16)
                else
                    local v17 = (p8 - n2 * NotificationConfig.RAINBOW_SPREAD) % 1
                    local v18 = Color3.fromHSV(v17, NotificationConfig.RAINBOW_SATURATION, NotificationConfig.RAINBOW_VALUE)

                    table.insert(t4, string.format("<font color=\"#%s\">%s</font>", v18:ToHex(), v16))
                    n2 += 1
                end
            end
        end
    end

    return table.concat(t4)
end

function t1.Render(p9, p10) -- line: 94
    -- upvalues: NotificationConfig (copy), rainbowSpan (copy)
    if not string.find(p9, "<rainbow>", 1, true) then
        return p9
    end

    local v20 = p10 * NotificationConfig.RAINBOW_SPEED

    return (string.gsub(p9, "<rainbow>(.-)</rainbow>", function(p11) -- line: 99
        -- upvalues: v20 (copy), rainbowSpan (copy)
        return rainbowSpan(p11, v20)
    end))
end

function t1.Plain(p12) -- line: 104
    return (string.gsub(p12, "<[^>]*>", ""))
end

local function step() -- line: 108
    -- upvalues: NotificationConfig (copy), t1 (copy), self (copy), v2 (ref)
    while next(self) do
        task.wait(1 / NotificationConfig.RAINBOW_RATE)

        local elapsed = os.clock()

        for v21, v22 in pairs(self) do
            if v21.Parent then
                v21.Text = t1.Render(v22, elapsed)
            else
                self[v21] = nil
            end
        end
    end

    v2 = false
end

function t1.Paint(p13, p14) -- line: 123
    -- upvalues: t1 (copy), self (copy), v2 (ref), step (copy)
    p13.Text = t1.Render(p14, os.clock())

    if string.find(p14, "<rainbow>", 1, true) then
        self[p13] = p14

        if not v2 then
            v2 = true
            task.spawn(step)
        end
    else
        self[p13] = nil
    end
end

function t1.Shake(p15, p16) -- line: 136
    -- upvalues: TweenService (copy), NotificationConfig (copy), t1 (copy)
    if t1.Preset(p16.Style).Shake then
        task.spawn(function() -- line: 140
            -- upvalues: p15 (copy), TweenService (copy), NotificationConfig (copy)
            local v23 = TweenInfo.new(NotificationConfig.SHAKE_STEP_TIME, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

            for i = 1, NotificationConfig.SHAKE_STEPS do
                if not p15.Parent then
                    return
                end

                local v24 = 1 - (i - 1) / NotificationConfig.SHAKE_STEPS

                TweenService:Create(p15, v23, {
                    Rotation = NotificationConfig.SHAKE_ANGLE * v24 * (if i % 2 == 1 then -1 else 1)
                }):Play()
                task.wait(NotificationConfig.SHAKE_STEP_TIME)
            end

            if p15.Parent then
                TweenService:Create(p15, v23, {
                    Rotation = 0
                }):Play()
            end
        end)
    end
end

function t1.Tokenize(p17) -- line: 157
    local t5 = {}
    local v26 = #p17
    local n5 = 1

    while n5 <= v26 do
        if string.sub(p17, n5, n5) == "<" then
            local v27 = string.find(p17, ">", n5, true)

            if v27 then
                table.insert(t5, {
                    Tag = true,
                    Text = string.sub(p17, n5, v27)
                })
                n5 = v27 + 1
                continue
            end

            local v28 = string.sub(p17, n5)

            for v29, v30 in utf8.graphemes(v28) do
                table.insert(t5, {
                    Tag = false,
                    Text = string.sub(v28, v29, v30)
                })
            end

            return t5
        end

        local v31 = string.find(p17, "<", n5, true) or v26 + 1
        local v33 = string.sub(p17, n5, v31 - 1)

        n5 = v31

        for v34, v35 in utf8.graphemes(v33) do
            table.insert(t5, {
                Tag = false,
                Text = string.sub(v33, v34, v35)
            })
        end
    end

    return t5
end

function t1.CountVisible(p18) -- line: 187
    local n6 = 0

    for _, v36 in ipairs(p18) do
        if not v36.Tag then
            n6 += 1
        end
    end

    return n6
end

function t1.Reveal(p19, p20, p21) -- line: 197
    local t9 = {}
    local t10 = {}
    local n7 = 0

    for _, v37 in ipairs(p19) do
        if v37.Tag then
            local v38 = string.match(v37.Text, "^</%s*(%a[%w]*)")

            if v38 then
                for i = #t10, 1, -1 do
                    if t10[i] == v38 then
                        table.remove(t10, i)
                        break
                    end
                end
            elseif not string.find(v37.Text, "/>", 1, true) then
                local v39 = string.match(v37.Text, "^<%s*(%a[%w]*)")

                if v39 then
                    table.insert(t10, v39)
                end
            end

            table.insert(t9, v37.Text)
        else
            if p20 <= n7 then
                break
            end

            table.insert(t9, v37.Text)
            n7 += 1
        end
    end

    table.insert(t9, p21)

    for i = #t10, 1, -1 do
        table.insert(t9, string.format("</%s>", t10[i]))
    end

    return table.concat(t9)
end

return t1
