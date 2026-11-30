-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {}

local function root() -- line: 20
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage:WaitForChild("Prefabs")
end

local function search(p1) -- line: 24
    -- upvalues: ReplicatedStorage (copy)
    local Prefabs = ReplicatedStorage:WaitForChild("Prefabs")
    local v1 = Prefabs:FindFirstChild(p1)

    if v1 then
        return v1
    end

    for _, child in ipairs(Prefabs:GetChildren()) do
        if child:IsA("Folder") then
            local v2 = child:FindFirstChild(p1)

            if v2 then
                return v2
            end
        end
    end

    return nil
end

function t1.Get(p2, p3) -- line: 45
    -- upvalues: search (copy)
    local v3 = search(p2)

    if v3 then
        return v3
    end

    local v4 = os.clock() + (p3 or 10)
    local v5

    while true do
        if os.clock() < v4 then
            task.wait(0.05)
            v5 = search(p2)

            if v5 then
                break
            end

            continue
        end

        warn(string.format("prefab_folder_missing: %s", p2))

        return nil
    end

    return v5
end

setmetatable(t1, {
    __call = function(_, p5, p6) -- __call | line: 65
        -- upvalues: t1 (copy)
        return t1.Get(p5, p6)
    end
})

return t1
