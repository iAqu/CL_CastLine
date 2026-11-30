-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Codes = {
        no_rod_equipped = "blocked",
        no_profile = "blocked",
        no_rod_attachment = "blocked",
        no_throw_area = "blocked",
        server_timeout = "blocked",
        left_area_on_release = "blocked",
        started_no_bait = "blocked",
        no_animator = "degraded",
        anim_missing = "degraded",
        anim_dead = "degraded",
        no_hook_steps = "degraded",
        not_in_area = "refused",
        no_rod = "refused",
        rod_mismatch = "refused",
        already_active = "refused",
        ui_open = "refused",
        no_character = "refused",
        not_charging = "refused",
        bad_payload = "refused",
        recast_locked = "refused",
        boat_moving = "refused",
        swimming = "refused",
        cutscene = "refused",
        bag_full = "refused",
        wrong_rod = "refused",
        trading = "refused"
    }
}
local t2 = {}

local function verbose() -- line: 42
    return workspace:GetAttribute("ThrowTrace") == true
end

function t1.Report(p1, p2, p3) -- line: 46
    -- upvalues: t1 (copy), t2 (copy)
    local v1 = t1.Codes[p2]

    if not v1 or v1 == "refused" and workspace:GetAttribute("ThrowTrace") ~= true then
        return
    end

    local v3 = string.format("%s/%s/%s", p1, p2, (tostring(p3 and p3.Key)))
    local elapsed = os.clock()

    if t2[v3] and elapsed - t2[v3] < 10 then
        return
    end

    for v4, v5 in t2 do
        if elapsed - v5 >= 10 then
            t2[v4] = nil
        end
    end

    t2[v3] = elapsed

    local v6 = p3 and p3.Detail

    warn(string.format("[Throw] %s %s stage=%s%s", p1, v1, p2, if v6 then " detail=" .. tostring(v6) else ""))
end

return t1
