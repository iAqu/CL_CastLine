-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Settings = require(script.Settings)
local VectorMap = require(script.VectorMap)
local _ = {
    WindDirection = Vector3.new(0.5, 0, 0.5),
    WindSpeed = 20,
    WindPower = 0.5
}
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent2 = Instance.new("BindableEvent")
local BindableEvent3 = Instance.new("BindableEvent")
local BindableEvent4 = Instance.new("BindableEvent")
local BindableEvent5 = Instance.new("BindableEvent")
local t1 = {
    RenderDistance = 150,
    MaxRefreshRate = 0.016666666666666666,
    Handled = 0,
    Active = 0,
    SharedSettings = Settings.new(script),
    ObjectMetadata = {},
    VectorMap = VectorMap.new(),
    _partList = table.create(500),
    _cframeList = table.create(500),
    ObjectShakeAdded = BindableEvent.Event,
    ObjectShakeRemoved = BindableEvent2.Event,
    ObjectShakeUpdated = BindableEvent3.Event,
    Paused = BindableEvent4.Event,
    Resumed = BindableEvent5.Event,
    Connect = function(p1, p2, p3) -- Connect | line: 62
        local v1 = p1[p2]

        assert(typeof(v1) == "function", "Unknown function: " .. p2)

        return p3:Connect(function(...) -- line: 66
            -- upvalues: p1 (copy), v1 (copy)
            return v1(p1, ...)
        end)
    end,
    AddObjectShake = function(p4, p5, p6) -- AddObjectShake | line: 71
        -- upvalues: Settings (copy), BindableEvent (copy)
        if typeof(p5) ~= "Instance" or not p5:IsA("BasePart") and not p5:IsA("Bone") then
            return
        end

        local ObjectMetadata = p4.ObjectMetadata

        if not ObjectMetadata[p5] then
            p4.Handled += 1
            ObjectMetadata[p5] = {
                ChunkKey = p4.VectorMap:AddObject(if p5:IsA("Bone") then p5.WorldPosition else p5.Position, p5),
                Settings = Settings.new(p5),
                Seed = math.random(5000) * 0.32,
                Origin = if p5:IsA("Bone") then p5.WorldCFrame else p5.CFrame,
                LastUpdate = os.clock()
            }

            if p6 then
                p4:UpdateObjectSettings(p5, p6)
            end

            BindableEvent:Fire(p5)
        end
    end
}

function t1.RemoveObjectShake(p7, p8) -- line: 107
    -- upvalues: BindableEvent2 (copy)
    if typeof(p8) ~= "Instance" then
        return
    end

    local ObjectMetadata = p7.ObjectMetadata
    local v4 = ObjectMetadata[p8]

    if v4 then
        p7.Handled -= 1
        ObjectMetadata[p8] = nil
        v4.Settings:Destroy()
        p7.VectorMap:RemoveObject(v4.ChunkKey, p8)

        if p8:IsA("BasePart") then
            p8.CFrame = v4.Origin
        elseif p8:IsA("Bone") then
            p8.WorldCFrame = v4.Origin
        end
    end

    BindableEvent2:Fire(p8)
end

function t1.Update(p9, p10) -- line: 131
    if p9.Handled == 0 then
        p9.Active = 0
    else
        debug.profilebegin("WindShake")

        local n1 = 0

        debug.profilebegin("Update")

        local elapsed = os.clock()
        local v5 = p10 * 3
        local v7 = math.min(1, p10 * 5)
        local n2 = 0
        local _partList, _cframeList = p9._partList, p9._cframeList

        table.clear(_partList)
        table.clear(_cframeList)

        local ObjectMetadata = p9.ObjectMetadata
        local CurrentCamera = workspace.CurrentCamera
        local CFramePosition = CurrentCamera.CFrame.Position
        local RenderDistance, MaxRefreshRate, SharedSettings = p9.RenderDistance, p9.MaxRefreshRate, p9.SharedSettings
        local WindPower, WindSpeed, WindDirection = SharedSettings.WindPower, SharedSettings.WindSpeed, SharedSettings.WindDirection

        p9.VectorMap:ForEachObjectInView(CurrentCamera, RenderDistance, function(p11, p12) -- line: 166
            -- upvalues: n1 (ref), elapsed (copy), v5 (copy), v7 (copy), n2 (ref), _partList (copy), _cframeList (copy), ObjectMetadata (copy), CFramePosition (copy), RenderDistance (copy), MaxRefreshRate (copy), WindPower (copy), WindSpeed (copy), WindDirection (copy)
            local v8 = ObjectMetadata[p12]
            local v9 = v8.LastUpdate or 0
            local v10 = p11 == "Bone"
            local v11 = if v10 then p12.WorldCFrame else p12.CFrame
            local v12 = (CFramePosition - v11.Position).Magnitude / RenderDistance
            local v13 = v12 * v12
            local v14 = 1 / math.random(60, 120)

            if v5 * v13 + MaxRefreshRate >= elapsed - v9 + v14 then
                return
            end

            v8.LastUpdate = elapsed
            n1 += 1

            local Settings = v8.Settings
            local v15 = Settings.WindDirection or WindDirection

            if not (v15.Magnitude < 1E-05) then
                local v16 = (Settings.WindPower or WindPower) * 0.2

                if not (v16 < 1E-05) then
                    local v17 = elapsed * ((Settings.WindSpeed or WindSpeed) * 0.08)

                    if not (v17 < 1E-05) then
                        local Seed = v8.Seed
                        local v18 = (math.noise(v17, 0, Seed) + 0.4) * v16
                        local v20 = math.clamp(v7 + v13, 0.1, 0.5)
                        local v21 = v16 / 3
                        local v22 = v8.Origin * (Settings.PivotOffset or CFrame.identity)
                        local v23 = v22:VectorToObjectSpace(v15)

                        if v10 then
                            p12.Transform = p12.Transform:Lerp(CFrame.fromAxisAngle(v23:Cross((Vector3.new(0, 1, 0))), -v18) * CFrame.Angles(math.noise(Seed, 0, v17) * v21, math.noise(Seed, v17, 0) * v21, math.noise(v17, Seed, 0) * v21) + v23 * v18 * v16, v20)
                        else
                            n2 += 1
                            _partList[n2] = p12
                            _cframeList[n2] = v11:Lerp(v22 * CFrame.fromAxisAngle(v23:Cross((Vector3.new(0, 1, 0))), -v18) * CFrame.Angles(math.noise(Seed, 0, v17) * v21, math.noise(Seed, v17, 0) * v21, math.noise(v17, Seed, 0) * v21) * (Settings.PivotOffsetInverse or CFrame.identity) + v15 * v18 * (v16 * 2), v20)
                        end
                    end
                end
            end
        end)
        p9.Active = n1
        debug.profileend()

        if n2 > 0 then
            workspace:BulkMoveTo(_partList, _cframeList, Enum.BulkMoveMode.FireCFrameChanged)
        end

        debug.profileend()
    end
end

function t1.Pause(p13) -- line: 254
    -- upvalues: BindableEvent4 (copy)
    if p13.UpdateConnection then
        p13.UpdateConnection:Disconnect()
        p13.UpdateConnection = nil
    end

    p13.Active = 0
    p13.Running = false
    BindableEvent4:Fire()
end

function t1.Resume(p14) -- line: 266
    -- upvalues: RunService (copy), BindableEvent5 (copy)
    if p14.Running then
        return
    end

    p14.Running = true
    p14.UpdateConnection = p14:Connect("Update", RunService.Heartbeat)
    BindableEvent5:Fire()
end

function t1.Init(p15, p16) -- line: 279
    -- upvalues: CollectionService (copy)
    if p15.Initialized then
        return
    end

    local WindPower = script:GetAttribute("WindPower")
    local WindSpeed = script:GetAttribute("WindSpeed")
    local WindDirection = script:GetAttribute("WindDirection")

    if typeof(WindPower) ~= "number" then
        script:SetAttribute("WindPower", 0.5)
    end

    if typeof(WindSpeed) ~= "number" then
        script:SetAttribute("WindSpeed", 20)
    end

    if typeof(WindDirection) ~= "Vector3" then
        script:SetAttribute("WindDirection", (Vector3.new(0.5, 0, 0.5)))
    end

    p15:Cleanup()
    p15.Initialized = true
    p15.AddedConnection = p15:Connect("AddObjectShake", (CollectionService:GetInstanceAddedSignal("WindShake")))
    p15.RemovedConnection = p15:Connect("RemoveObjectShake", (CollectionService:GetInstanceRemovedSignal("WindShake")))

    for _, v25 in CollectionService:GetTagged("WindShake") do
        p15:AddObjectShake(v25)
    end

    if p16 and p16.MatchWorkspaceWind then
        p15:MatchWorkspaceWind()
        p15.WorkspaceWindConnection = workspace:GetPropertyChangedSignal("GlobalWind"):Connect(function() -- line: 319
            -- upvalues: p15 (copy)
            p15:MatchWorkspaceWind()
        end)
    end

    p15:Resume()
end

function t1.Cleanup(p17) -- line: 328
    if p17.Initialized then
        p17:Pause()

        if p17.AddedConnection then
            p17.AddedConnection:Disconnect()
            p17.AddedConnection = nil
        end

        if p17.RemovedConnection then
            p17.RemovedConnection:Disconnect()
            p17.RemovedConnection = nil
        end

        if p17.WorkspaceWindConnection then
            p17.WorkspaceWindConnection:Disconnect()
            p17.WorkspaceWindConnection = nil
        end

        table.clear(p17.ObjectMetadata)
        p17.VectorMap:ClearAll()
        p17.Handled = 0
        p17.Active = 0
        p17.Initialized = false
    end
end

function t1.UpdateObjectSettings(p18, p19, p20) -- line: 358
    -- upvalues: BindableEvent3 (copy)
    if typeof(p19) == "Instance" and typeof(p20) == "table" and (p18.ObjectMetadata[p19] or p19 == script) then
        for v26, v27 in p20 do
            p19:SetAttribute(v26, v27)
        end

        BindableEvent3:Fire(p19)
    end
end

function t1.UpdateAllObjectSettings(p21, p22) -- line: 378
    -- upvalues: BindableEvent3 (copy)
    if typeof(p22) ~= "table" then
        return
    end

    for v28, _ in p21.ObjectMetadata do
        for v29, v30 in p22 do
            v28:SetAttribute(v29, v30)
        end

        BindableEvent3:Fire(v28)
    end
end

function t1.SetDefaultSettings(p23, p24) -- line: 391
    p23:UpdateObjectSettings(script, p24)
end

function t1.MatchWorkspaceWind(p25) -- line: 395
    local GlobalWind = workspace.GlobalWind
    local Unit, Magnitude = GlobalWind.Unit, GlobalWind.Magnitude
    local v31, v32

    if Magnitude > 0 then
        v32 = if Magnitude > 1 then math.log10(Magnitude) + 0.2 else 0.3
        v31 = if Magnitude < 100 then Magnitude * 1.2 + 5 else 125
    else
        v31 = 0
        v32 = 0
    end

    p25:SetDefaultSettings({
        WindDirection = Unit,
        WindSpeed = v31,
        WindPower = v32
    })
end

return t1
