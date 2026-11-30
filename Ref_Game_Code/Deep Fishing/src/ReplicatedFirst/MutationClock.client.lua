-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Mutation = game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Modules"):WaitForChild("Items"):WaitForChild("Mutation")

local function now() -- line: 9
    local ServerTimeNow = workspace:GetServerTimeNow()

    if ServerTimeNow < 1E+09 then
        ServerTimeNow = DateTime.now().UnixTimestampMillis / 1000
    end

    return (math.round(ServerTimeNow))
end

local function mirror() -- line: 17
    -- upvalues: Mutation (copy)
    local ServerTimeNow = workspace:GetServerTimeNow()

    if ServerTimeNow < 1E+09 then
        ServerTimeNow = DateTime.now().UnixTimestampMillis / 1000
    end

    local v1 = math.round(ServerTimeNow)

    for v2, v3 in pairs(Mutation:GetAttributes()) do
        if type(v3) == "number" and string.sub(v2, -2) == "At" then
            local v4 = if v3 > 0 then v3 - v1 else v1 + v3
            local v5 = string.sub(v2, 1, -3)

            if Mutation:GetAttribute(v5) ~= v4 then
                Mutation:SetAttribute(v5, v4)
            end
        end
    end
end

while true do
    mirror()
    task.wait(0.25)
end
