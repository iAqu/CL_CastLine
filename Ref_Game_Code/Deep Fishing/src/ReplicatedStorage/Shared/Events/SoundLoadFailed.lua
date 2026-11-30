-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local AnalyticsService = game:GetService("AnalyticsService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local t1 = {}
local t2 = {
    Failed = "MusicLoadFailed",
    Recovered = "MusicLoadRecovered",
    Started = "MusicStarted"
}
local t3 = {
    Timeout = true,
    Error = true
}

local function validStatus(p1) -- line: 22
    -- upvalues: t3 (copy)
    if type(p1) ~= "string" then
        return false
    end

    if t3[p1] then
        return true
    end

    for _, v1 in ipairs(Enum.AssetFetchStatus:GetEnumItems()) do
        if v1.Name == p1 then
            return true
        end
    end

    return false
end

local function findPlaylist(p2) -- line: 39
    -- upvalues: SoundService (copy)
    local Music = SoundService:FindFirstChild("Music")

    if not Music then
        return nil
    end

    if p2 == Music.Name then
        return Music
    end

    local v2 = Music:FindFirstChild(p2)

    return if v2 and v2:IsA("Folder") then v2 else nil
end

function t1.Server(p3) -- line: 51
    -- upvalues: AnalyticsService (copy), Players (copy), RunService (copy), SoundService (copy), t2 (copy), validStatus (copy)
    local MusicConfig = p3.Config.MusicConfig
    local MB = MusicConfig.Labels(MusicConfig.MemoryBuckets, "MB")
    local s = MusicConfig.Labels(MusicConfig.StartBuckets, "s")
    local t4 = {}

    Players.PlayerRemoving:Connect(function(p4) -- line: 57
        -- upvalues: t4 (copy)
        t4[p4] = nil
    end)
    p3.Events.Server("SoundLoadFailed"):Connect(function(p5, p6, p7, p8, p9, p10) -- line: 61
        -- upvalues: MB (copy), s (copy), t4 (copy), AnalyticsService (copy), RunService (copy), SoundService (copy), t2 (copy), validStatus (copy)
        local v3 = type(p6) == "string" and t2[p6]

        if v3 and type(p7) == "string" and type(p8) == "string" and MB[p10] then
            local Music = SoundService:FindFirstChild("Music")

            if Music then
                if p7 ~= Music.Name then
                    Music = Music:FindFirstChild(p7)

                    if not Music or not Music:IsA("Folder") then
                        Music = nil
                    end
                end
            else
                Music = nil
            end

            if not Music then
                return
            end

            local v4 = p7
            local v5 = p6 == "Started"
            local v6, v7

            if v5 then
                v6 = s[p9]
            else
                local v8 = Music:FindFirstChild(p8)

                if not (v8 and v8:IsA("Sound") and validStatus(p9)) then
                    return
                end

                v7 = p7 .. "/" .. p8
                v4 = v7
            end

            if v5 and v6 or not v5 then
                if v5 then
                    v7 = p7
                end

                local v9 = t4[p5] or {}

                t4[p5] = v9

                local v10 = if p6 == "Started" then p6 else p6 .. ":" .. v7

                if not v9[v10] then
                    v9[v10] = true

                    local function v11() -- line: 92
                        -- upvalues: p5 (copy), p9 (copy), p10 (copy), v3 (copy), v4 (ref), AnalyticsService (copy)
                        AnalyticsService:LogCustomEvent(p5, v3, 1, {
                            [Enum.AnalyticsCustomFieldKeys.CustomField01.Name] = v4,
                            [Enum.AnalyticsCustomFieldKeys.CustomField02.Name] = p9,
                            [Enum.AnalyticsCustomFieldKeys.CustomField03.Name] = p10
                        })
                    end

                    local ok, result = pcall(v11)

                    if ok then
                        if RunService:IsStudio() then
                            print(string.format("[Music] %s: %s %s (%s, %s)", p5.Name, t2[p6], v4, p9, p10))
                        end
                    else
                        warn(string.format("[SoundLoadFailed] LogCustomEvent failed for %s: %s", v4, (tostring(result))))
                    end
                end
            end
        end
    end)
end

return t1
