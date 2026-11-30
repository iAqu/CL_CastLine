-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local SafeRequire = require(ReplicatedStorage.Shared.Utils.Common.SafeRequire)
local Exact = require(ReplicatedStorage.Shared.Modules.Time).Exact

return {
    OnWorldReady = function(p1, p2) -- OnWorldReady | line: 14
        return p1.Controllers.Islands:OnWorldReady(p2)
    end,
    FireWorldReady = function(p3, p4) -- FireWorldReady | line: 18
        p3.Controllers.Islands:FireWorldReady(p4)
    end,
    EnsureWorld = function(p5, p6) -- EnsureWorld | line: 22
        p5.Controllers.Islands:Ensure(p6)
    end,
    SpawnInWorld = function(p7) -- SpawnInWorld | line: 26
        p7.Controllers.Islands:Spawn()
    end,
    PreloadWhenDue = function(_, p9, p10) -- PreloadWhenDue | line: 30
        -- upvalues: ContentProvider (copy), BossEventConfig (copy), Exact (copy)
        task.delay(8, function() -- line: 31
            -- upvalues: p9 (copy), p10 (copy), ContentProvider (copy), BossEventConfig (copy), Exact (copy)
            while not BossEventConfig.PreloadDue(p9, Exact(), 90) do
                task.wait(5)
            end

            local v1 = p10()

            if not v1 then
                return
            end

            local function v2() -- line: 39
                -- upvalues: v1 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync({
                    v1
                })
            end

            local ok, result = pcall(v2)

            if not ok then
                warn(string.format("[%s] preload failed: %s", p9, (tostring(result))))
            end
        end)
    end,
    Init = function(p11) -- Init | line: 48
        -- upvalues: SafeRequire (copy)
        for _, child in pairs(script:GetChildren()) do
            if child:IsA("ModuleScript") then
                local v3 = SafeRequire(child)

                if v3 then
                    setmetatable(v3, {
                        __index = p11
                    })
                    p11[child.Name] = v3
                end
            end
        end

        for _, child in pairs(script:GetChildren()) do
            if child:IsA("ModuleScript") and rawget(p11, child.Name) and rawget(p11[child.Name], "Init") then
                task.spawn(p11[child.Name].Init, p11[child.Name])
            end
        end
    end
}
