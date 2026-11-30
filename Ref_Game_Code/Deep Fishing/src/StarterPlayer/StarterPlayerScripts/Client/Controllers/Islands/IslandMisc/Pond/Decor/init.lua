-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = table.freeze({})
local t1 = {
    Active = false,
    Suspended = false,
    Watching = false,
    Draining = false,
    World = false,
    Folder = false,
    Site = false,
    Source = false,
    Next = 1,
    Shown = v1,
    Pool = {},
    Queue = {},
    Scripts = {},
    Attached = {}
}

local function keep(p1, p2, p3) -- line: 21
    local v2 = p1[p2]

    if v2 then
        table.insert(v2, p3)
    else
        p1[p2] = { p3 }
    end
end

function t1.Script(p4, p5) -- line: 30
    local v3 = p4.Config.PondDecorConfig.Scripted[p5]

    if not v3 then
        return nil
    end

    local v4 = p4.Scripts[v3]

    if v4 then
        return v4
    end

    local v5 = script:FindFirstChild(v3)

    if v5 and v5:IsA("ModuleScript") then
        local v6 = require(v5)

        if not getmetatable(v6) then
            setmetatable(v6, {
                __index = p4
            })
        end

        p4.Scripts[v3] = v6

        return v6
    end

    return nil
end

function t1.Attach(p6, p7, p8) -- line: 51
    local v7 = p6:Script(p8.Name)

    if v7 then
        p6.Attached[p7] = v7
        v7:Set(p7, p8)
    end
end

function t1.Detach(p9, p10) -- line: 60
    local v8 = p9.Attached[p10]

    if v8 then
        p9.Attached[p10] = nil
        v8:Unset(p10)
    end
end

function t1.DetachAll(p11, p12) -- line: 69
    for _, v9 in pairs(p12) do
        for _, v10 in ipairs(v9) do
            p11:Detach(v10)
        end
    end
end

function t1.DestroyAll(p13, p14) -- line: 77
    for _, v11 in pairs(p14) do
        for _, v12 in ipairs(v11) do
            p13:Detach(v12)
            v12:Destroy()
        end
    end
end

function t1.DisplayFor(p15, p16) -- line: 86
    if not p16.Id then
        return nil
    end

    local v13 = tostring(p16.Id)

    if not p15:AtHome() then
        return p15.Shown[v13]
    end

    local v14 = p15.PlayerData:Get()
    local v15 = v14 and v14.PondDecoration
    local v16 = type(v15) == "table" and v15.Displays

    return if type(v16) == "table" then v16[v13] else nil
end

function t1.CurrentSource(p17) -- line: 100
    -- upvalues: v1 (copy)
    if p17:AtHome() then
        local v17 = p17.PlayerData:Get()
        local v18 = v17 and v17.PondDecoration

        return if type(v18) == "table" and type(v18.Layouts) == "table" then v18.Layouts[v18.Selected] or v1 else nil
    end

    local v20 = p17:PondData(p17:CurrentPond())
    local v21 = v20 and v20.Data

    return v21 and v21.Decoration or v1
end

function t1.Clear(p18) -- line: 114
    -- upvalues: v1 (copy)
    p18:DestroyAll(p18.Pool)
    p18.Pool = {}
    p18.Queue = {}
    p18.Next = 1
    p18.Source = false
    p18.Shown = v1
end

function t1.Render(p19, p20) -- line: 123
    -- upvalues: v1 (copy)
    if p19.Active and not p19.Suspended then
        local v22 = p19:CurrentSource()

        if v22 ~= nil and (v22 ~= p19.Source or p20) then
            local PondDecor = p19.Modules.Pond.PondDecor
            local v23 = v1
            local v24 = v22

            if type(v22) == "string" then
                v24, v23 = PondDecor.Decode(v22)
            end

            if type(v24) == "table" then
                p19.Source = v22
                p19.Shown = v23

                local Pool = p19.Pool
                local t3 = {}
                local t4 = {}
                local t5 = {}

                for _, v25 in ipairs(v24) do
                    if PondDecor.ValidEntry(v25) then
                        local v26 = PondDecor.Key(v25)
                        local v27 = Pool[v26]
                        local v28 = v27 and table.remove(v27)

                        if v28 then
                            local v29 = t3[v26]

                            if v29 then
                                table.insert(v29, v28)
                            else
                                t3[v26] = { v28 }
                            end

                            table.insert(t5, {
                                Model = v28,
                                Entry = v25
                            })
                        else
                            table.insert(t4, {
                                Key = v26,
                                Entry = PondDecor.Clean(v25)
                            })
                        end
                    end
                end

                p19:DestroyAll(Pool)
                p19.Pool = t3
                p19.Queue = t4
                p19.Next = 1

                for _, v30 in ipairs(t5) do
                    p19:Attach(v30.Model, v30.Entry)
                end

                p19:Drain()
            end
        end
    end
end

function t1.Drain(p21) -- line: 165
    if p21.Draining then
        return
    end

    p21.Draining = true
    task.spawn(function() -- line: 170
        -- upvalues: p21 (copy)
        local function v31() -- line: 171
            -- upvalues: p21 (copy)
            while p21.Active and not p21.Suspended and p21.Next <= #p21.Queue do
                local elapsed = os.clock()

                repeat
                    local v32 = p21.Queue[p21.Next]

                    p21.Next += 1
                    p21:Build(v32.Key, v32.Entry)
                until p21.Next > #p21.Queue or os.clock() - elapsed >= 0.004

                if p21.Next <= #p21.Queue then
                    task.wait()
                end
            end
        end

        local ok, result = pcall(v31)

        p21.Draining = false

        if not ok then
            p21.Source = false
            warn(string.format("[Decor] could not draw the pond layout: %s", (tostring(result))))
        end
    end)
end

function t1.Build(p22, p23, p24) -- line: 192
    local PondDecor = p22.Modules.Pond.PondDecor
    local v33 = PondDecor.EntryFootprint(p24, p22.Site)
    local v34 = v33 and PondDecor.Build(p24, v33)

    if not v34 then
        return
    end

    v34.Parent = p22.Folder

    local Pool = p22.Pool
    local v35 = Pool[p23]

    if v35 then
        table.insert(v35, v34)
    else
        Pool[p23] = { v34 }
    end

    p22:Attach(v34, p24)
end

function t1.EnsureWatch(p25) -- line: 203
    if p25.Watching then
        return
    end

    p25.Watching = true
    p25.PlayerData:OnUpdate("PondDecoration", function() -- line: 208
        -- upvalues: p25 (copy)
        if p25.Active then
            p25:Render(p25:AtHome())
        end
    end)
    p25:OnPondsChanged(function() -- line: 213
        -- upvalues: p25 (copy)
        if p25.Active then
            p25:Render()
        end
    end)
end

function t1.Lend(p26) -- line: 220
    local Pool = p26.Pool

    p26:DetachAll(Pool)
    p26.Suspended = true
    p26.Pool = {}
    p26.Queue = {}
    p26.Next = 1
    p26.Source = false

    return Pool
end

function t1.Resume(p27, p28) -- line: 231
    p27.Suspended = false

    if not p27.Active then
        p27:DestroyAll(p28 or {})

        return
    end

    for v36, v37 in pairs(p28 or {}) do
        for _, v38 in ipairs(v37) do
            local Pool = p27.Pool
            local v39 = Pool[v36]

            if v39 then
                table.insert(v39, v38)
            else
                Pool[v36] = { v38 }
            end
        end
    end

    p27:Render(true)
end

function t1.Start(p29, p30) -- line: 245
    p29:Stop()

    local Decoration = p30:FindFirstChild("Decoration")
    local Objects = Decoration and Decoration:FindFirstChild("Objects")
    local v40 = p29.Modules.Pond.PondDecor.Site(p30)

    if not (Objects and v40) then
        return
    end

    p29.Active = true
    p29.World = p30
    p29.Folder = Objects
    p29.Site = v40
    p29:EnsureWatch()
    p29:Render()
end

function t1.Stop(p31) -- line: 261
    p31.Active = false
    p31.Suspended = false
    p31:Clear()
    p31.World = false
    p31.Folder = false
    p31.Site = false
end

return t1
