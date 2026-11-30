-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Init = function(p1) -- Init | line: 4
        p1.Controllers.Map:OnWorldReady(function(p2) -- line: 5
            -- upvalues: p1 (copy)
            if p2:FindFirstChild("BoatCollision") then
                return
            end

            local v1 = p1.Config.WorldsConfig.Get(p2.Name)

            if v1 then
                local Folder = Instance.new("Folder")

                Folder.Name = "BoatCollision"
                Folder.Parent = p2

                local v2 = p1.Prefabs:WaitForChild("World"):WaitForChild("BoatCollision"):FindFirstChild("Boat_Collision_" .. tostring(v1.WorldNumber))

                if v2 then
                    v2:Clone().Parent = Folder
                end
            end
        end)
    end
}
