-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)

return {
    BuildSet = function(p1) -- BuildSet | line: 50
        local Teleport = workspace:FindFirstChild("Teleport")

        if Teleport then
            Teleport:Destroy()
        end

        local Cutscene = p1.Modules.World.PrefabFolder.Get("Cutscene")

        if not Cutscene then
            return
        end

        local clone = Cutscene.Teleport:Clone()

        clone.Name = "Teleport"

        local Boat = clone:FindFirstChild("Boat")
        local Seat = Boat and Boat:FindFirstChild("Seat")

        if Seat then
            Seat.Anchored = true
        end

        local ScreenGui = clone:FindFirstChild("ScreenGui")

        if ScreenGui then
            ScreenGui:Destroy()
        end

        local CameraPart = clone:FindFirstChild("CameraPart")

        if CameraPart then
            CameraPart.CanCollide = false
            CameraPart.CanQuery = false
            CameraPart.CanTouch = false
        end

        clone.Parent = workspace

        return clone
    end,
    EmitSharkShadows = function(_, p3) -- EmitSharkShadows | line: 91
        local Shark_Shadows = p3:FindFirstChild("Shark_Shadows")
        local ParticleEmitter = Shark_Shadows and Shark_Shadows:FindFirstChildOfClass("ParticleEmitter")

        if ParticleEmitter then
            ParticleEmitter:Emit(3)
        end
    end,
    GiveRod = function(p4, p5) -- GiveRod | line: 104
        local v2 = p4.PlayerData:Get()
        local v3 = v2 and v2.RodEquipped

        if v3 then
            local function v4() -- line: 110
                -- upvalues: p4 (copy), p5 (copy), v2 (copy), v3 (copy)
                local Shown = p4.Content.Item.Skin:GetShown(v2)
                local v5 = if Shown then p4.Content.Item.Skin:GetInstance(Shown) else nil

                p4.Content.Item.Rod.BuildBackModel(p5, v3, v5)
            end

            pcall(v4)
        end
    end,
    SeatRider = function(_, p7, p8, p9) -- SeatRider | line: 120
        local HumanoidRootPart = p7:FindFirstChild("HumanoidRootPart")

        if not HumanoidRootPart then
            return
        end

        task.wait()

        local function v6() -- line: 128
            -- upvalues: p8 (copy), p9 (copy)
            p9:Sit(p8)
        end

        pcall(v6)

        if p8.SeatPart == p9 then
            return
        end

        local SeatWeld = p9:FindFirstChild("SeatWeld")

        if SeatWeld then
            SeatWeld:Destroy()
        end

        local Weld = Instance.new("Weld")

        Weld.Name = "SeatWeld"
        Weld.Part0 = p9
        Weld.Part1 = HumanoidRootPart
        Weld.C0 = CFrame.new(0, p9.Size.Y / 2 + HumanoidRootPart.Size.Y / 2, 0)
        Weld.C1 = CFrame.new()
        Weld.Parent = p9
    end,
    PlaySitAnimation = function(p10, p11) -- PlaySitAnimation | line: 150
        local Animations = p10.Modules.World.PrefabFolder.Get("Animations")
        local SitAnim = Animations and Animations:FindFirstChild("SitAnim")

        if not SitAnim then
            return
        end

        local Animator = p11:FindFirstChildOfClass("Animator")
        local Animator2 = Animator

        if not Animator then
            local Animator = Instance.new("Animator")

            Animator2 = Animator
            Animator.Parent = p11
        end

        local function v7() -- line: 161
            -- upvalues: SitAnim (copy), Animator2 (ref)
            return Animator2:LoadAnimation(SitAnim)
        end

        local ok, result = pcall(v7)

        if not (ok and result) then
            return
        end

        result.Looped = true
        result:Play()
        p10.SitTrack = result
    end,
    SpawnRider = function(p12, p13) -- SpawnRider | line: 172
        local AvatarModel = p12.Cutscene:GetAvatarModel()

        if not AvatarModel then
            return nil
        end

        local Boat = p13:FindFirstChild("Boat")
        local Seat = Boat and Boat:FindFirstChild("Seat")

        AvatarModel.Name = "Rider"

        if Seat then
            AvatarModel:PivotTo(Seat.CFrame * CFrame.new(0, 3, 0))
        end

        AvatarModel.Parent = p13
        p12:GiveRod(AvatarModel)

        local Humanoid = AvatarModel:FindFirstChildOfClass("Humanoid")

        if Humanoid and Seat then
            p12:SeatRider(AvatarModel, Humanoid, Seat)
            p12:PlaySitAnimation(Humanoid)
        end

        return AvatarModel
    end,
    ShowTravelText = function(p14) -- ShowTravelText | line: 201
        -- upvalues: HideAll (copy), v1 (copy)
        p14:StopTravelText()

        local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local Cutscene = p14.Modules.World.PrefabFolder.Get("Cutscene")
        local v8 = Cutscene and Cutscene.Teleport:FindFirstChild("ScreenGui")

        if not (PlayerGui and v8) then
            return
        end

        local World = p14.Cutscene.World
        local v9 = p14.Config.WorldsConfig.DisplayNameOf(World)

        if not v9 then
            v9 = tostring(World or "?")
        end

        local clone = v8:Clone()

        clone.Name = "CutsceneTravelText"
        clone.DisplayOrder = 999000

        local TextLabel = clone:FindFirstChild("TextLabel")

        if not TextLabel then
            clone:Destroy()

            return
        end

        local v11 = string.format("On your way to %s", v9)

        TextLabel.Text = v11
        TextLabel.FontFace = v1
        TextLabel.MaxVisibleGraphemes = 0
        p14.TravelGui = clone
        clone.Parent = PlayerGui
        HideAll.Keep(clone)

        local n1 = 0
        local n2 = 0

        for _ in utf8.graphemes(v11) do
            n2 += 1
            n1 = n2
        end

        p14.TravelThread = task.spawn(function() -- line: 236
            -- upvalues: clone (copy), TextLabel (copy), n1 (ref)
            task.wait(0.5)

            for i = 1, n1 do
                if not clone.Parent then
                    return
                end

                TextLabel.MaxVisibleGraphemes = i
                task.wait(0.05)
            end
        end)
    end,
    StopTravelText = function(p15) -- StopTravelText | line: 248
        if p15.TravelThread then
            task.cancel(p15.TravelThread)
            p15.TravelThread = nil
        end

        if p15.TravelGui then
            p15.TravelGui:Destroy()
            p15.TravelGui = nil
        end
    end,
    StartBoatFloat = function(p16, p17) -- StartBoatFloat | line: 264
        -- upvalues: RunService (copy)
        p16:StopBoatFloat()

        local Boat = p17:FindFirstChild("Boat")

        if Boat and Boat:IsA("Model") then
            local Pivot = Boat:GetPivot()
            local elapsed = os.clock()

            p16.BoatConn = RunService.RenderStepped:Connect(function() -- line: 272
                -- upvalues: Boat (copy), Pivot (copy), elapsed (copy)
                if Boat.Parent then
                    local v14 = os.clock() - elapsed
                    local v16 = math.sin(v14 * 1.4) * 0.35
                    local v19 = math.rad(math.sin(v14 * 0.9) * 2.5)
                    local v22 = math.rad(math.cos(v14 * 1.15) * 1.5)

                    Boat:PivotTo(Pivot * CFrame.new(0, v16, 0) * CFrame.Angles(v22, 0, v19))
                end
            end)
        end
    end,
    StopBoatFloat = function(p18) -- StopBoatFloat | line: 284
        if p18.BoatConn then
            p18.BoatConn:Disconnect()
            p18.BoatConn = nil
        end
    end,
    StartWaterFlow = function(p19, p20) -- StartWaterFlow | line: 293
        -- upvalues: RunService (copy)
        p19:StopWaterFlow()

        local Water = p20:FindFirstChild("Water")
        local Layer3 = Water and Water:FindFirstChild("Layer3")
        local TextureTop = Layer3 and Layer3:FindFirstChild("TextureTop")

        if TextureTop and TextureTop:IsA("Texture") then
            local Boat = p20:FindFirstChild("Boat")
            local v23 = if Boat then Boat:GetPivot().LookVector else Vector3.new(0, 0, 1)
            local v24 = Layer3.CFrame:VectorToObjectSpace(v23)
            local X, Z = v24.X, v24.Z
            local OffsetStudsU, OffsetStudsV = TextureTop.OffsetStudsU, TextureTop.OffsetStudsV
            local elapsed = os.clock()

            p19.WaterConn = RunService.RenderStepped:Connect(function() -- line: 311
                -- upvalues: TextureTop (copy), X (copy), Z (copy), OffsetStudsU (copy), OffsetStudsV (copy), elapsed (copy)
                if TextureTop.Parent then
                    local v25 = (os.clock() - elapsed) * 6

                    TextureTop.OffsetStudsU = OffsetStudsU - X * v25
                    TextureTop.OffsetStudsV = OffsetStudsV - Z * v25
                end
            end)
        end
    end,
    StopWaterFlow = function(p21) -- StopWaterFlow | line: 321
        if p21.WaterConn then
            p21.WaterConn:Disconnect()
            p21.WaterConn = nil
        end
    end,
    Build = function(p22) -- Build | line: 330
        local v26 = p22:BuildSet()

        p22.Set = v26
        p22:ShowTravelText()
        p22:EmitSharkShadows(v26)
        p22.Rider = p22:SpawnRider(v26)
        p22:StartBoatFloat(v26)
        p22:StartWaterFlow(v26)

        return v26
    end,
    Teardown = function(p23) -- Teardown | line: 342
        if p23.SitTrack then
            p23.SitTrack:Stop()
            p23.SitTrack = nil
        end

        p23:StopTravelText()
        p23:StopBoatFloat()
        p23:StopWaterFlow()

        if p23.Set then
            p23.Set:Destroy()
            p23.Set = nil
        end

        p23.Rider = nil
    end
}
