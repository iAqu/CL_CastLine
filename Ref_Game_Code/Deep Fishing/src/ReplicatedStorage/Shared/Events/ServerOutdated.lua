-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local MarketplaceService = game:GetService("MarketplaceService")
local t1 = {}

local function GetPlaceUpdated() -- line: 7
    -- upvalues: MarketplaceService (copy)
    local function v1() -- line: 8
        -- upvalues: MarketplaceService (copy)
        return MarketplaceService:GetProductInfo(game.PlaceId)
    end

    local ok, result = pcall(v1)

    return if ok then result.Updated else nil
end

function t1.Server(p1) -- line: 17
    -- upvalues: MarketplaceService (copy)
    local v2 = p1.Events.Server(script.Name)
    local v3 = false

    v2:Connect(function(p2) -- line: 21
        -- upvalues: v2 (copy), v3 (ref)
        if v3 then
            v2:Fire(true, p2)
        end
    end)
    task.spawn(function() -- line: 28
        -- upvalues: v2 (copy), v3 (ref), MarketplaceService (copy)
        local function v4() -- line: 8
            -- upvalues: MarketplaceService (copy)
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end

        local ok, result = pcall(v4)
        local Updated = if ok then result.Updated else nil

        while true do
            task.wait(300)

            local function v5() -- line: 8
                -- upvalues: MarketplaceService (copy)
                return MarketplaceService:GetProductInfo(game.PlaceId)
            end

            local ok, result = pcall(v5)
            local Updated2 = if ok then result.Updated else nil

            if not Updated then
                Updated = Updated2
                continue
            end

            if not Updated2 then
                continue
            end

            if Updated2 ~= Updated then
                break
            end
        end

        v3 = true
        v2:Fires(true)
    end)
end

return t1
