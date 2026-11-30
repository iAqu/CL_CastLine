-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PetConfig = require(ReplicatedStorage.Shared.Config.PetConfig)
local Item = ReplicatedStorage.Shared.Content.Item
local t1 = {}
local t2 = {
    ["Potion/Luck"] = "Luck Potion",
    ["ThrowCharge/More Fish"] = "Spawn More Fish"
}

local function asset(p1) -- line: 19
    if p1 == nil then
        return nil
    end

    local v1 = tostring(p1)

    if string.match(v1, "^%d+$") then
        return "rbxassetid://" .. v1
    end

    return if string.match(v1, "%d") then v1 else nil
end

local function describe(p2, p3) -- line: 30
    -- upvalues: PetConfig (copy), Item (copy), t2 (copy)
    if p2.Type == "Egg" then
        local v2 = PetConfig.EggOfItem(p2.Name)
        local v3, v4

        if v2 then
            if p3 then
                local CardIcon = v2.CardIcon

                if CardIcon then
                    v3 = CardIcon
                    v4 = true
                else
                    v4 = false
                end
            else
                v4 = false
            end
        else
            v3 = v2
            v4 = true
        end

        if not v4 then
            v3 = v2.Icon
        end

        local v5

        if v3 ~= nil then
            v5 = tostring(v3)

            if string.match(v5, "^%d+$") then
                v5 = "rbxassetid://" .. v5
            elseif not string.match(v5, "%d") then
                v5 = nil
            end
        end

        return v5, v2 and v2.DisplayName or p2.Name
    end

    local v6 = Item:FindFirstChild(p2.Type)
    local v7

    if v6 and v6:IsA("ModuleScript") then
        local _require = require
        local ok, result = pcall(_require, v6)

        if ok then
            ok = type(result) == "table" and result.Items
        end

        local v8 = ok and ok[p2.Name]

        v8 = v8 and v8.Icons and v8.Icons.Default

        if v8 ~= nil then
            v7 = tostring(v8)

            if string.match(v7, "^%d+$") then
                v7 = "rbxassetid://" .. v7
            elseif not string.match(v7, "%d") then
                v7 = nil
            end
        end
    end

    return v7, t2[p2.Type .. "/" .. p2.Name] or p2.Name
end

function t1.Paint(p4, p5, p6) -- line: 47
    -- upvalues: describe (copy)
    local v9 = p4 and p4:FindFirstChild("Loot", true)

    if v9 then
        for v10, v11 in ipairs(p5) do
            local v12 = v9:FindFirstChild("Loot" .. v10)

            if v12 then
                local v13, v14 = describe(v11, p6)
                local Icon = v12:FindFirstChild("Icon")

                if v13 and Icon and Icon:IsA("ImageLabel") then
                    Icon.Image = v13
                end

                local ItemName = v12:FindFirstChild("ItemName")

                if ItemName and ItemName:IsA("TextLabel") then
                    ItemName.Text = v14
                end

                local Amount = v12:FindFirstChild("Amount")

                if Amount and Amount:IsA("TextLabel") then
                    Amount.Text = "x" .. tostring(v11.Amount or 1)
                end
            end
        end
    end
end

return t1
