-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Run = function(p1, p2) -- Run | line: 5
        local v1 = type(p2.Scene) == "string"
        local v2 = if v1 then type(p2.StartAt) == "number" else nil

        if v1 and v2 then
            p1.Controllers.Cutscene:Premiere(p2.Scene, p2.StartAt)
        end
    end
}
