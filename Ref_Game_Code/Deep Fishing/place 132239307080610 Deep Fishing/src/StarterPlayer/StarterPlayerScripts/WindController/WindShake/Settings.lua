-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local _ = {
    WindPower = "number",
    WindSpeed = "number",
    WindDirection = "Vector3",
    PivotOffset = "CFrame"
}

return {
    new = function(p1) -- new | line: 10
        local WindPower = p1:GetAttribute("WindPower")
        local WindPower2 = WindPower
        local WindSpeed = p1:GetAttribute("WindSpeed")
        local WindSpeed2 = WindSpeed
        local WindDirection = p1:GetAttribute("WindDirection")
        local WindDirection2 = WindDirection
        local t2 = {}

        t2.WindPower = if typeof(WindPower) == "number" then WindPower else nil
        t2.WindSpeed = if typeof(WindSpeed) == "number" then WindSpeed else nil
        t2.WindDirection = if typeof(WindDirection) ~= "Vector3" then nil elseif WindDirection.Magnitude > 0 then WindDirection.Unit else Vector3.new(0, 0, 0)
        t2.PivotOffset = if p1:IsA("BasePart") then p1.PivotOffset else nil
        t2.PivotOffsetInverse = if typeof(t2.PivotOffset) == "CFrame" then t2.PivotOffset:Inverse() else nil

        local connection = p1:GetAttributeChangedSignal("WindPower"):Connect(function() -- line: 30
            -- upvalues: p1 (copy), t2 (copy), WindPower2 (ref)
            WindPower2 = p1:GetAttribute("WindPower")
            t2.WindPower = if typeof(WindPower2) == "number" then WindPower2 else nil
        end)
        local connection2 = p1:GetAttributeChangedSignal("WindSpeed"):Connect(function() -- line: 35
            -- upvalues: p1 (copy), t2 (copy), WindSpeed2 (ref)
            WindSpeed2 = p1:GetAttribute("WindSpeed")
            t2.WindSpeed = if typeof(WindSpeed2) == "number" then WindSpeed2 else nil
        end)
        local connection3 = p1:GetAttributeChangedSignal("WindDirection"):Connect(function() -- line: 40
            -- upvalues: p1 (copy), t2 (copy), WindDirection2 (ref)
            WindDirection2 = p1:GetAttribute("WindDirection")
            t2.WindDirection = if typeof(WindDirection2) ~= "Vector3" then nil elseif WindDirection2.Magnitude > 0 then WindDirection2.Unit else Vector3.new(0, 0, 0)
        end)
        local connection4 = if p1:IsA("BasePart") then p1:GetPropertyChangedSignal("PivotOffset"):Connect(function() -- line: 49
            -- upvalues: p1 (copy), t2 (copy)
            t2.PivotOffset = p1.PivotOffset
            t2.PivotOffsetInverse = t2.PivotOffset:Inverse()
        end) else nil

        function t2.Destroy(_) -- line: 57
            -- upvalues: t2 (copy), connection (copy), connection2 (copy), connection3 (copy), connection4 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()

            if connection4 then
                connection4:Disconnect()
            end

            table.clear(t2)
        end

        return t2
    end
}
