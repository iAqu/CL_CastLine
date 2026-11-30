-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    Tag = script.Name
}

function t1.OnAdded(p1, p2) -- line: 23
    -- upvalues: Players (copy)
    if not p2:IsA("ProximityPrompt") then
        warn(string.format("trigger_product_not_a_prompt: %s", p2:GetFullName()))

        return
    end

    local Product = p2:GetAttribute("Product")

    if type(Product) ~= "string" or Product == "" then
        warn(string.format("trigger_product_missing_attribute: %s", p2:GetFullName()))
    else
        p1.Modules.Interaction.Proximity.Register(p2)

        if p2:GetAttribute("HidePrice") ~= true then
            task.spawn(function() -- line: 43
                -- upvalues: p1 (copy), p2 (copy), Product (copy)
                p2.ObjectText = p1.Services.Monetization.Prices.GetAsText({
                    Name = Product
                }, "")
            end)
        end

        p2.Triggered:Connect(function(p3) -- line: 48
            -- upvalues: p1 (copy), Product (copy), Players (copy)
            if p3 == Players.LocalPlayer then
                p1.Services.Monetization:Prompt({
                    Name = Product
                })
            end
        end)
    end
end

function t1.OnRemoved(_, _) -- line: 56
end

function t1.Init(_) -- line: 60
end

return t1
