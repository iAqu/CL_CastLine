-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    LastArc = nil,
    Rng = Random.new(),
    Warned = false,
    Polish = function(p1) -- Polish | line: 16
        return p1.Config.PolishConfig.C15
    end,
    Spot = function(p2, p3, p4) -- Spot | line: 23
        local v1 = p2:Polish()
        local CurrentCamera = workspace.CurrentCamera
        local ArcFrom = p3.ArcFrom
        local v2 = p3.ActiveLanding or p3.ArcTo

        if CurrentCamera and ArcFrom and v2 then
            local v5 = Vector3.new(v2.X - ArcFrom.X, 0, v2.Z - ArcFrom.Z)

            if not (v5.Magnitude < 1) then
                local Unit = v5.Unit
                local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector
                local v6 = Vector3.new(LookVector.X, 0, LookVector.Z)

                if not (v6.Magnitude < 0.05) then
                    local Unit2 = v6.Unit
                    local v7 = Unit2:Cross((Vector3.new(0, 1, 0)))
                    local v8 = if LookVector.Y < -0.05 then math.min((p4.SurfaceY - CFramePosition.Y) / LookVector.Y, v1.MaxDistance) else v1.BeyondMin
                    local v13 = Vector3.new(CFramePosition.X, p4.SurfaceY, CFramePosition.Z) + Unit2 * math.max(v8 * math.sqrt(1 - LookVector.Y * LookVector.Y), 0)
                    local Rng = p2.Rng

                    for _ = 1, v1.Tries do
                        local v14 = v13 + Unit2 * Rng:NextNumber(v1.BeyondMin, v1.BeyondMax) + v7 * Rng:NextNumber(-v1.Across, v1.Across)
                        local v15, v16 = CurrentCamera:WorldToViewportPoint(v14)
                        local ViewportSize = CurrentCamera.ViewportSize
                        local EdgeMargin = v1.EdgeMargin

                        if v16 then
                            v16 = v15.X > ViewportSize.X * EdgeMargin and v15.X < ViewportSize.X * (1 - EdgeMargin) and v15.Y > ViewportSize.Y * EdgeMargin and v15.Y < ViewportSize.Y * (1 - EdgeMargin)
                        end

                        local v19 = Vector3.new(v14.X - ArcFrom.X, 0, v14.Z - ArcFrom.Z)
                        local v20 = (v19 - Unit * v19:Dot(Unit)).Magnitude >= v1.LaneClear

                        if v16 then
                            if v20 then
                                v20 = (v14 - CFramePosition).Magnitude <= v1.MaxDistance and p4:OverWater(v14)
                            end
                        else
                            v20 = v16
                        end

                        for v21, v22 in pairs(p3.ObstacleBounds or {}) do
                            if v20 and v21.Parent and (Vector3.new(v22.Centre.X, v14.Y, v22.Centre.Z) - v14).Magnitude < v22.Radius + v1.Clearance then
                                v20 = false
                            end
                        end

                        if v20 then
                            return v14
                        end
                    end
                end
            end

            return nil
        end

        return nil
    end,
    Pod = function(p5, p6, p7, p8) -- Pod | line: 68
        local v23 = p5:Polish()
        local Rng = p5.Rng
        local v24 = Rng:NextInteger(v23.PodMin, v23.PodMax)
        local Unit = (p8 + p8:Cross((Vector3.new(0, 1, 0))) * Rng:NextNumber(-0.4, 0.4)).Unit

        for i = 1, v24 do
            task.delay((i - 1) * Rng:NextNumber(v23.PodGapMin, v23.PodGapMax), function() -- line: 74
                -- upvalues: p6 (copy), p7 (copy), v23 (copy), Rng (copy), Unit (copy), i (copy)
                p6:Leap(p7 + Unit * (i - 1) * v23.PodSpacing + Unit:Cross((Vector3.new(0, 1, 0))) * Rng:NextNumber(-v23.PodJitter, v23.PodJitter), Unit)
            end)
        end
    end,
    Tail = function(p9, p10, p11, p12) -- Tail | line: 81
        local v26 = p9:Polish()

        p10:Splash(p11, v26.TailSize)
        task.delay(v26.TailGap, function() -- line: 84
            -- upvalues: p10 (copy), p11 (copy), p12 (copy), v26 (copy)
            p10:Splash(p11 + p12 * v26.TailStep, v26.TailSize * v26.TailEcho)
        end)
    end,
    Window = function(p13, p14) -- Window | line: 91
        local v27 = p13:Polish()
        local v29 = math.max(p14:CastSpeed(), 0.01)
        local t1 = {
            p14.ArcDuration
        }

        for _, v30 in ipairs(p14.BounceList or {}) do
            table.insert(t1, v30.Duration or 0)
        end

        local v32 = 0
        local v33 = nil
        local v34 = v27.MinRoom
        local v35 = 0
        local v36 = 0

        for v37, v38 in ipairs(t1) do
            local v39 = v38 / v29
            local v40 = if v37 == 1 then v27.AfterLaunch else v27.AfterContact
            local v41 = v39 - v40 - v27.BeforeContact

            if v34 <= v41 then
                v34 = v41
                v33 = v32 + v40
            end

            if v36 < v39 then
                v36 = v39
                v35 = v32
            end

            v32 += v39
        end

        if not v33 and v27.MinRoom <= v36 then
            v33 = v35 + v36 * (0.5 - v27.LongShare / 2)
            v34 = v36 * v27.LongShare
        end

        return v32, v33, v34
    end,
    Consider = function(p15, p16) -- Consider | line: 121
        local v42 = p15:Polish()
        local v43 = rawget(p15.Controllers.Map, "SeaLife") or require(script.Parent.Parent.Map:WaitForChild("SeaLife"))

        if v42.Enabled and v43 and type(p16.ArcDuration) == "number" and not rawget(p16, "Simple") then
            local v44, v45, v46 = p15:Window(p16)

            if not (v44 < v42.MinFlight) and v45 and not ((v43.Q or 0) < v42.MinQuality) and p15.Rng:NextInteger(1, v42.OneIn) == 1 then
                local v47 = v45 + p15.Rng:NextNumber() * v46
                local ArcStart = p16.ArcStart

                task.delay(v47, function() -- line: 137
                    -- upvalues: p15 (copy), p16 (copy), v42 (copy), v44 (copy), v47 (copy), ArcStart (copy), v43 (copy)
                    if p16.ArcStart == ArcStart and p16.Active then
                        local v48 = p15:Spot(p16, v43)

                        if not v48 then
                            p15.Last = {
                                Kind = "NoSpot",
                                At = os.clock(),
                                Delay = v47,
                                Flight = v44
                            }

                            return
                        end

                        local RightVector = workspace.CurrentCamera.CFrame.RightVector
                        local v49 = Vector3.new(RightVector.X, 0, RightVector.Z).Unit * (if p15.Rng:NextNumber() < 0.5 then -1 else 1)
                        local v50 = if p15.Rng:NextNumber() < v42.PodShare then "Pod" else "Tail"

                        p15.Last = {
                            Kind = v50,
                            Spot = v48,
                            At = os.clock(),
                            Delay = v47,
                            Flight = v44
                        }

                        if v50 == "Pod" then
                            p15:Pod(v43, v48, v49)
                        else
                            p15:Tail(v43, v48, v49)
                        end
                    end
                end)
            end
        end
    end,
    Init = function(p17) -- Init | line: 158
        local Cinematic = p17.Cinematic

        task.spawn(function() -- line: 160
            -- upvalues: p17 (copy), Cinematic (copy)
            while true do
                task.wait(p17:Polish().CheckEvery)

                local ArcStart = Cinematic.ArcStart

                if ArcStart ~= p17.LastArc then
                    p17.LastArc = ArcStart

                    if ArcStart then
                        local Consider = p17.Consider
                        local ok, result = pcall(Consider, p17, Cinematic)

                        if not ok and not p17.Warned then
                            p17.Warned = true
                            warn(string.format("[FlightCameo] %s", (tostring(result))))
                        end
                    end
                end
            end
        end)
    end
}
