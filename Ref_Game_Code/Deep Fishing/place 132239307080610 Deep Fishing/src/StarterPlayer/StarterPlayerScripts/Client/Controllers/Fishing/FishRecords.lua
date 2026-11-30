-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Get = function(p1, p2) -- Get | line: 5
        return p1.Cache[p2]
    end,
    Deliver = function(p3, p4, p5) -- Deliver | line: 9
        p3.Cache[p4] = p5

        local v1 = p3.Waiting[p4]

        p3.Waiting[p4] = nil

        for _, v2 in ipairs(v1 or {}) do
            task.spawn(v2, p5, p4)
        end
    end,
    Request = function(p6, p7, p8) -- Request | line: 18
        if type(p7) ~= "string" then
            return
        end

        local v3 = p6.Cache[p7]

        if v3 ~= nil then
            if p8 then
                task.spawn(p8, v3, p7)
            end
        else
            local v4 = p6.Waiting[p7]

            if v4 then
                if p8 then
                    table.insert(v4, p8)
                end
            else
                p6.Waiting[p7] = if p8 then { p8 } else {}
                p6.Events.Client("FishRecords"):Fire(true, p7)
                task.delay(12, function() -- line: 42
                    -- upvalues: p6 (copy), p7 (copy)
                    if p6.Waiting[p7] then
                        p6:Deliver(p7, false)
                        p6.Cache[p7] = nil
                    end
                end)
            end
        end
    end,
    Init = function(p9) -- Init | line: 50
        p9.Cache = {}
        p9.Waiting = {}
        p9.Events.Client("FishRecords"):Connect(function(p10, p11) -- line: 54
            -- upvalues: p9 (copy)
            if type(p10) == "string" then
                p9:Deliver(p10, type(p11) == "table" and p11)
            end
        end)
    end
}
