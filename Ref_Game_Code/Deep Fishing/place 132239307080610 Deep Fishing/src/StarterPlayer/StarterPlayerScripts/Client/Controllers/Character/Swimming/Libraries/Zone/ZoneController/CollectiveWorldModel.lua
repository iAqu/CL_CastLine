-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local WorldModel
local RunService = game:GetService("RunService")

return {
    setupWorldModel = function(_) -- setupWorldModel | line: 8
        -- upvalues: WorldModel (ref), RunService (copy)
        if WorldModel then
            return WorldModel
        end

        local v1 = if RunService:IsClient() then "ReplicatedStorage" else "ServerStorage"

        WorldModel = Instance.new("WorldModel")
        WorldModel.Name = "ZonePlusWorldModel"

        local WorldModel2 = WorldModel

        WorldModel2.Parent = game:GetService(v1)

        return WorldModel
    end,
    _getCombinedResults = function(_, p3, ...) -- _getCombinedResults | line: 22
        -- upvalues: WorldModel (ref)
        local v2 = workspace[p3](workspace, ...)

        if WorldModel then
            local v3 = WorldModel[p3](WorldModel, ...)

            for _, v4 in pairs(v3) do
                table.insert(v2, v4)
            end
        end

        return v2
    end,
    GetPartBoundsInBox = function(p4, p5, p6, p7) -- GetPartBoundsInBox | line: 33
        return p4:_getCombinedResults("GetPartBoundsInBox", p5, p6, p7)
    end,
    GetPartBoundsInRadius = function(p8, p9, p10, p11) -- GetPartBoundsInRadius | line: 37
        return p8:_getCombinedResults("GetPartBoundsInRadius", p9, p10, p11)
    end,
    GetPartsInPart = function(p12, p13, p14) -- GetPartsInPart | line: 41
        return p12:_getCombinedResults("GetPartsInPart", p13, p14)
    end
}
