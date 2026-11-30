local ServerScriptService = game:GetService("ServerScriptService")

local TrainingService = require(ServerScriptService.Services.TrainingService)

return function (context, player: Player?, amount: number)
    local strength, message = TrainingService:SetStrength(player or context.Executor, amount)
    if not strength then
        return message
    end

    return `Power set to {strength}.`
end

