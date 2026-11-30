-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Animation = require(ReplicatedStorage.Shared.UI.Modules.Animation)
local v1 = Color3.fromRGB(255, 60, 60)
local v2 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v4 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local t1 = {
    "Pier",
    "Container"
}
local t2 = {}

return {
    Hud = function(_) -- Hud | line: 54
        -- upvalues: Players (copy)
        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
        local Footer = HUD and HUD:FindFirstChild("Footer")
        local Boat = Footer and Footer:FindFirstChild("Boat")

        return if Boat and Boat:IsA("Frame") then Boat else nil
    end,
    RefreshHud = function(p2) -- RefreshHud | line: 62
        local v5 = p2:Hud()

        if v5 then
            if p2.Seat ~= nil then
                v5.Visible = not p2.Casting
            else
                v5.Visible = false
            end
        end

        p2:RefreshReturn()
    end,
    CanReturn = function(p3) -- CanReturn | line: 70
        -- upvalues: Players (copy)
        if p3.Seat
            or p3.Casting
            or p3.GoingHome
            or os.clock() < p3.ReturnBlockedUntil
            or p3.Controllers.ThrowCinematic.Active == true
            or p3.Controllers.Fishing.Charging == true
            or Players.LocalPlayer:GetAttribute("TradeBusy") then
            return false
        end

        if p3:OwnBoat() then
            return true
        end

        local OfferModel = p3.OfferModel

        if os.clock() < p3.OfferUntil then
            if OfferModel == false then
                return false
            end

            return OfferModel.Parent ~= nil
        end

        return false
    end,
    PlaceReturn = function(p4) -- PlaceReturn | line: 87
        -- upvalues: TweenService (copy), v4 (copy), t1 (copy)
        local ReturnFrame = p4.ReturnFrame

        if not ReturnFrame then
            return
        end

        local ReturnRest = p4.ReturnRest
        local v6

        for _, v7 in ipairs(t1) do
            local v8 = ReturnFrame.Parent:FindFirstChild(v7)

            if v8 and v8:IsA("GuiObject") and v8.Visible then
                local v9 = v8.Position.Y.Scale - v8.AnchorPoint.Y * v8.Size.Y.Scale

                v6 = math.min(v6 or v9, v9)
            end
        end

        if v6 then
            ReturnRest = UDim2.new(ReturnRest.X.Scale, ReturnRest.X.Offset, v6 - 0.08 - ReturnFrame.Size.Y.Scale / 2, ReturnRest.Y.Offset)
        end

        if p4.ReturnMove then
            p4.ReturnMove:Cancel()
            p4.ReturnMove = false
        end

        if not p4.ReturnShown then
            ReturnFrame.Position = ReturnRest

            return
        end

        local tween = TweenService:Create(ReturnFrame, v4, {
            Position = ReturnRest
        })

        p4.ReturnMove = tween
        tween:Play()
    end,
    RefreshReturn = function(p5) -- RefreshReturn | line: 115
        -- upvalues: TweenService (copy), v2 (copy), v3 (copy)
        local ReturnFrame = p5.ReturnFrame

        if ReturnFrame then
            local v11 = p5:CanReturn()

            if v11 ~= p5.ReturnShown then
                if v11 then
                    p5:PlaceReturn()
                end

                p5.ReturnShown = v11

                if p5.ReturnTween then
                    p5.ReturnTween:Cancel()
                end

                local UIScale = ReturnFrame.UIScale

                if v11 then
                    ReturnFrame.Visible = true
                end

                local tween = TweenService:Create(UIScale, if v11 then v2 else v3, {
                    Scale = v11 and 1 or 0
                })

                p5.ReturnTween = tween
                tween.Completed:Once(function(p6) -- line: 137
                    -- upvalues: p5 (copy), ReturnFrame (copy)
                    if p6 == Enum.PlaybackState.Completed and not p5.ReturnShown then
                        ReturnFrame.Visible = false
                    end
                end)
                tween:Play()
            end
        end
    end,
    RequestReturn = function(p7) -- RequestReturn | line: 145
        if not p7:CanReturn() then
            return
        end

        p7.ReturnBlockedUntil = os.clock() + 5
        p7.OfferUntil = 0
        p7.Events.Client("Boat"):Fire(true, "Return")
        p7:RefreshReturn()
        task.delay(5, function() -- line: 153
            -- upvalues: p7 (copy)
            p7:RefreshReturn()
        end)
    end,
    StartOffer = function(p8, p9, p10) -- StartOffer | line: 158
        p8.OfferUntil = os.clock() + p9
        p8.OfferModel = p10
        p8:RefreshReturn()
        task.delay(p9, function() -- line: 162
            -- upvalues: p8 (copy)
            p8:RefreshReturn()
        end)
    end,
    StateOf = function(p11, p12) -- StateOf | line: 167
        local v13 = p12 and p11.Replicas[p12.Name]

        return v13 and v13.Data
    end,
    State = function(p13) -- State | line: 172
        return p13:StateOf(p13.SeatModel)
    end,
    DrawFuel = function(p14, p15, p16, p17) -- DrawFuel | line: 176
        local FuelShown = p14.FuelShown
        local v15 = math.clamp(FuelShown / math.max(p16, 1), 0, 1)

        p15.Fill.Size = UDim2.fromScale(v15, 1)
        p15.Fill.Visible = v15 > 0

        local Label = p15.Label

        if p17 then
            Label.Text = "Out of fuel!"
        else
            Label.Text = string.format("Fuel %d / %d", math.ceil(FuelShown), p16)
        end
    end,
    StopFuelLerp = function(p18) -- StopFuelLerp | line: 184
        if p18.FuelConnection then
            p18.FuelConnection:Disconnect()
            p18.FuelConnection = nil
        end
    end,
    PaintFuel = function(p19) -- PaintFuel | line: 191
        -- upvalues: RunService (copy)
        local v16 = p19:Hud()
        local Fuel = v16 and v16:FindFirstChild("Fuel")
        local v17 = p19:State()

        if not (Fuel and v17) then
            return
        end

        local v18 = v17.Empty or v17.Fuel <= 0
        local MaxFuel = v17.MaxFuel

        if v18 or p19.FuelModel ~= p19.SeatModel then
            p19:StopFuelLerp()
            p19.FuelModel = p19.SeatModel
            p19.FuelShown = v17.Fuel
            p19.FuelTo = v17.Fuel
        elseif v17.Fuel ~= p19.FuelTo then
            p19:StopFuelLerp()

            local FuelShown = p19.FuelShown
            local Fuel = v17.Fuel
            local elapsed = os.clock()

            p19.FuelTo = Fuel
            p19.FuelConnection = RunService.Heartbeat:Connect(function() -- line: 211
                -- upvalues: p19 (copy), MaxFuel (copy), FuelShown (copy), Fuel (copy), elapsed (copy)
                local v19 = p19:Hud()
                local Fuel2 = v19 and v19:FindFirstChild("Fuel")

                if not Fuel2 then
                    p19:StopFuelLerp()

                    return
                end

                local v21 = math.min((os.clock() - elapsed) / 1, 1)

                p19.FuelShown = FuelShown + (Fuel - FuelShown) * v21
                p19:DrawFuel(Fuel2, MaxFuel, false)

                if v21 >= 1 then
                    p19:StopFuelLerp()
                end
            end)
        end

        p19:DrawFuel(Fuel, MaxFuel, v18)
        p19:SetFuelBlink(v18)

        if v18 and p19.EmptyNoticeModel ~= p19.SeatModel then
            p19.EmptyNoticeModel = p19.SeatModel
            p19.Utils.Messaging.Notification({
                Text = "Boat out of fuel!",
                Style = "Error",
                Duration = 4
            })
        end
    end,
    SetFuelBlink = function(p20, p21) -- SetFuelBlink | line: 238
        -- upvalues: v1 (copy)
        if p20.FuelBlink ~= false == p21 then
            return
        end

        local v22 = p20:Hud()
        local Fuel = v22 and v22:FindFirstChild("Fuel")
        local Label = Fuel and Fuel:FindFirstChild("Label")

        if Label and Label:IsA("TextLabel") then
            if not p20.FuelLabelColor then
                p20.FuelLabelColor = Label.TextColor3
            end

            if p21 then
                local t5 = {}

                p20.FuelBlink = t5
                task.spawn(function() -- line: 258
                    -- upvalues: p20 (copy), Label (copy), t5 (copy), v1 (copy)
                    local v23 = true

                    while p20.FuelBlink == t5 and Label.Parent do
                        Label.TextColor3 = if v23 then v1 else p20.FuelLabelColor
                        v23 = not v23
                        task.wait(0.4)
                    end
                end)
            else
                p20.FuelBlink = false
                Label.TextColor3 = p20.FuelLabelColor
            end
        end
    end,
    CastModel = function(p22) -- CastModel | line: 268
        -- upvalues: Players (copy), Workspace (copy)
        if p22.SeatModel then
            return p22.SeatModel
        end

        if not p22.Controllers.Fishing:IsLocallyInside() then
            local Character = Players.LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
                return nil
            end

            for v25, v26 in pairs(p22.Prompts) do
                local Hitbox = v25:FindFirstChild("Hitbox")

                if v26.Visible ~= false and Hitbox and Hitbox:IsA("BasePart") then
                    local v27 = Hitbox.CFrame:PointToObjectSpace(HumanoidRootPart.Position)

                    if not (math.abs(v27.X) > Hitbox.Size.X / 2) and not (math.abs(v27.Z) > Hitbox.Size.Z / 2) then
                        local t6 = {}

                        for _, descendant in ipairs(v25:GetDescendants()) do
                            if descendant:IsA("BasePart") and descendant.CanCollide and descendant.CollisionGroup == "BoatFloor" then
                                table.insert(t6, descendant)
                            end
                        end

                        p22.DeckParams.FilterDescendantsInstances = t6

                        if Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -p22.Config.BoatConfig.DeckProbe, 0), p22.DeckParams) then
                            return v25
                        end
                    end
                end
            end
        end

        return nil
    end,
    IsStopped = function(p23, p24) -- IsStopped | line: 303
        local Hitbox = p24 and p24:FindFirstChild("Hitbox")

        if Hitbox and Hitbox:IsA("BasePart") then
            local AssemblyLinearVelocity = Hitbox.AssemblyLinearVelocity

            return Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude <= p23.Config.BoatConfig.StoppedSpeed
        end

        return false
    end,
    SetCasting = function(p25, p26) -- SetCasting | line: 312
        if p26 and not p25:CastModel() or p25.Casting == p26 then
            return
        end

        p25.Casting = p26
        p25:RefreshHud()
        p25.Events.Client("Boat"):Fire(true, "Cast", p26)
    end,
    OnStateChanged = function(p27, p28) -- OnStateChanged | line: 324
        if p27.SeatModel and p27.SeatModel.Name == p28 then
            p27:PaintFuel()
        end
    end,
    OwnBoat = function(p29) -- OwnBoat | line: 330
        -- upvalues: Players (copy)
        local v29 = p29.Replicas[tostring(Players.LocalPlayer.UserId)]

        return v29 and v29.Data.Name
    end,
    OnOwnBoatChanged = function(_, p31) -- OnOwnBoatChanged | line: 335
        -- upvalues: t2 (copy)
        table.insert(t2, p31)
    end,
    FireOwnBoatChanged = function(p32, p33) -- FireOwnBoatChanged | line: 339
        -- upvalues: Players (copy), t2 (copy)
        if p33 == tostring(Players.LocalPlayer.UserId) then
            for _, v30 in ipairs(t2) do
                task.spawn(v30)
            end

            p32:RefreshReturn()
        end
    end,
    AttachReplica = function(p34, p35) -- AttachReplica | line: 349
        local v31 = tostring(p35.Data.Owner)

        p34.Replicas[v31] = p35
        p35:OnChange(function() -- line: 352
            -- upvalues: p34 (copy), v31 (copy)
            p34:OnStateChanged(v31)
        end)
        p35.Maid:Add(function() -- line: 355
            -- upvalues: p34 (copy), p35 (copy), v31 (copy)
            if p34.Replicas[v31] == p35 then
                p34.Replicas[v31] = nil
                p34:FireOwnBoatChanged(v31)
            end
        end)
        p34:OnStateChanged(v31)
        p34:FireOwnBoatChanged(v31)
    end,
    RequestSpawn = function(p36, p37) -- RequestSpawn | line: 365
        if not p36.Seat then
            p36.Events.Client("Boat"):Fire(true, "Spawn", p37)
        end
    end,
    RequestBuy = function(p38, p39) -- RequestBuy | line: 372
        p38.Events.Client("Boat"):Fire(true, "Buy", p39)
    end,
    RequestDespawn = function(p40) -- RequestDespawn | line: 376
        p40.Events.Client("Boat"):Fire(true, "Despawn")
    end,
    RequestResume = function(p41, p42) -- RequestResume | line: 380
        p41.ResumeCallback = p42
        p41.Events.Client("Boat"):Fire(true, "Resume")
    end,
    PlaceOnDeck = function(p43, p44) -- PlaceOnDeck | line: 385
        -- upvalues: Players (copy), Workspace (copy)
        local Character = Players.LocalPlayer.Character

        if not Character then
            return false
        end

        local t7 = {}
        local descendant

        for _, descendant2 in ipairs(p44:GetDescendants()) do
            if descendant2:IsA("BasePart") and descendant2.CanCollide and descendant2.CollisionGroup == "BoatFloor" then
                table.insert(t7, descendant2)

                if not descendant or descendant2.Size.X * descendant2.Size.Z > descendant.Size.X * descendant.Size.Z then
                    descendant = descendant2
                end
            end
        end

        if not descendant then
            return false
        end

        p43.DeckParams.FilterDescendantsInstances = t7

        local v33 = Workspace:Raycast(descendant.Position + Vector3.new(0, 20, 0), Vector3.new(0, -40, 0), p43.DeckParams)

        if not v33 then
            return false
        end

        Character:PivotTo(CFrame.new(v33.Position + Vector3.new(0, 3, 0)))

        return true
    end,
    BoatOfSeat = function(p45, p46) -- BoatOfSeat | line: 413
        local Folder = p45.Folder

        if p46 and Folder and p46:IsDescendantOf(Folder) then
            local v34 = p46

            while v34.Parent ~= Folder do
                v34 = v34.Parent
            end

            return if v34:IsA("Model") then v34 else nil
        end

        return nil
    end,
    SeaAt = function(p47, p48, p49) -- SeaAt | line: 425
        -- upvalues: Players (copy), Workspace (copy), Sea (copy)
        if not Sea.SurfaceAt(p48) then
            return false
        end

        local t8 = {
            p47.Folder
        }

        for _, v35 in ipairs({
                Workspace:FindFirstChild("Water"),
                Players.LocalPlayer.Character
            }) do
            table.insert(t8, v35)
        end

        p47.LandParams.FilterDescendantsInstances = t8

        local v36 = Workspace:Raycast(p48 + Vector3.new(0, 40, 0), Vector3.new(0, -80, 0), p47.LandParams)

        return not v36 or v36.Position.Y <= p49 + 0.5
    end,
    DriveInput = function(_, p51) -- DriveInput | line: 442
        local v37 = if p51.Controls then p51.Controls:GetMoveVector() else Vector3.new(0, 0, 0)
        local v38 = -v37.Z
        local X = v37.X

        if math.abs(p51.Seat.ThrottleFloat) > math.abs(v38) then
            v38 = p51.Seat.ThrottleFloat
        end

        if math.abs(p51.Seat.SteerFloat) > math.abs(X) then
            X = p51.Seat.SteerFloat
        end

        return math.clamp(v38, -1, 1), (math.clamp(X, -1, 1))
    end,
    StepDrive = function(p52, p53) -- StepDrive | line: 455
        -- upvalues: Sea (copy)
        local Drive = p52.Drive

        if not (Drive and Drive.Hitbox.Parent) then
            return
        end

        local Boat = p52.Content.Item.Boat
        local v39 = p52:StateOf(Drive.Model)
        local Spec = Drive.Spec

        if Spec then
            if v39 and v39.Name ~= Spec.Name then
                Spec = Boat:Spec(v39.Name) or Boat:Spec(p52.Config.BoatConfig.Default)
                Drive.Spec = Spec
            end
        else
            Spec = Boat:Spec(v39 and v39.Name) or Boat:Spec(p52.Config.BoatConfig.Default)
            Drive.Spec = Spec
        end

        local Hitbox = Drive.Hitbox
        local v40 = rawget(p52, "InputPaused") == true
        local v41, v42

        if p52.Seat ~= Drive.Seat or v40 then
            v41 = 0
            v42 = 0
        else
            v41, v42 = p52:DriveInput(Drive)
        end

        local v43 = Sea.SurfaceY()
        local v44 = v39 ~= nil and v39.Locked == true
        local v45 = v44 or v39 ~= nil and (v39.Empty == true or v39.Fuel <= 0)

        if v45 then
            Drive.Speed = 0
        elseif not v40 or Drive.Speed == 0 then
            if v41 > 0 then
                Drive.Speed = math.min(Drive.Speed + Spec.Acceleration * v41 * p53, Spec.Speed)
            elseif v41 < 0 then
                Drive.Speed = math.max(Drive.Speed + Spec.Braking * v41 * p53, -Spec.ReverseSpeed)
            elseif Drive.Speed > 0 then
                Drive.Speed = math.max(Drive.Speed - Spec.Friction * p53, 0)
            else
                Drive.Speed = math.min(Drive.Speed + Spec.Friction * p53, 0)
            end
        else
            local v48 = Spec.Braking * 4 * p53
            local v46 = if Drive.Speed > 0 then math.max(Drive.Speed - v48, 0) else math.min(Drive.Speed + v48, 0)

            Drive.Speed = v46
        end

        local LookVector = CFrame.Angles(0, Drive.Yaw, 0).LookVector

        if Drive.Speed ~= 0 then
            local v56 = if Drive.Speed > 0 then LookVector else -LookVector

            if not p52:SeaAt(Hitbox.Position + v56 * 16, v43) then
                Drive.Speed = 0
            end
        end

        local v58 = math.clamp(math.abs(Drive.Speed) / Spec.Speed, 0, 1)

        if v44 then
            Drive.Turn = 0
        else
            local v59 = if v45 then 0 else -v42 * Spec.TurnSpeed * math.max(v58, 0.35)

            Drive.Turn = Drive.Turn + (v59 - Drive.Turn) * (1 - math.exp(-Spec.TurnSmoothing * p53))
            Drive.Yaw += Drive.Turn * p53
        end

        local v62 = CFrame.Angles(0, Drive.Yaw, 0)
        local v63 = math.rad(Spec.LeanDegrees) * (Drive.Turn / Spec.TurnSpeed) * v58

        Drive.Heading.CFrame = v62 * CFrame.Angles(0, 0, v63)
        Drive.Float.Position = Vector3.new(Hitbox.Position.X, v43 + Drive.Draft, Hitbox.Position.Z)

        local v65 = v62.LookVector * Drive.Speed

        Drive.Velocity.PlaneVelocity = Vector2.new(v65.X, v65.Z)
    end,
    StartDriving = function(p54, p55) -- StartDriving | line: 518
        -- upvalues: RunService (copy)
        p54:StopDriving()

        local v66 = p55:WaitForChild("Hitbox", 5)
        local v67 = p55:WaitForChild("Seats", 5)
        local v68 = v67 and v67:WaitForChild("MainSeat", 5)

        if v66 and v68 then
            for _, v69 in ipairs({ "Float", "Heading", "Drive", "Depth" }) do
                if not v66:WaitForChild(v69, 5) then
                    warn(string.format("boat_mover_missing: %s", v69))

                    return
                end
            end

            if p55.Parent then
                local LookVector = v66.CFrame.LookVector

                p54.Drive = {
                    Speed = 0,
                    Turn = 0,
                    Model = p55,
                    Seat = v68,
                    Controls = p54.Controllers.Character:GetControls(),
                    Hitbox = v66,
                    Float = v66.Float,
                    Heading = v66.Heading,
                    Velocity = v66.Drive,
                    Draft = -v66.Depth.Position.Y,
                    Yaw = math.atan2(-LookVector.X, -LookVector.Z)
                }
                p54.DriveConnection = RunService.Heartbeat:Connect(function(p56) -- line: 549
                    -- upvalues: p54 (copy)
                    p54:StepDrive(p56)
                end)
            end
        end
    end,
    StopDriving = function(p57) -- StopDriving | line: 554
        if p57.DriveConnection then
            p57.DriveConnection:Disconnect()
            p57.DriveConnection = nil
        end

        local Drive = p57.Drive

        if Drive and Drive.Velocity.Parent then
            Drive.Velocity.PlaneVelocity = Vector2.zero
        end

        p57.Drive = nil
    end,
    Board = function(p58, _, p60, p61) -- Board | line: 566
        p58.Seat = p61
        p58.SeatModel = p60
        p58:RefreshHud()
        p58:PaintFuel()
        p58:RefreshPrompts()
    end,
    Leave = function(p62) -- Leave | line: 574
        p62:SetCasting(false)
        p62:SetFuelBlink(false)
        p62:StopFuelLerp()
        p62.FuelModel = false
        p62.Seat = nil
        p62.SeatModel = nil
        p62:RefreshHud()
        p62:RefreshPrompts()
    end,
    SyncSeat = function(p63) -- SyncSeat | line: 585
        local Humanoid = p63.Humanoid
        local SeatPart = if not (Humanoid and Humanoid.Parent) then nil else Humanoid.SeatPart
        local v72 = p63:BoatOfSeat(SeatPart)

        if v72 and SeatPart and Humanoid then
            if p63.Seat ~= SeatPart then
                p63:Board(Humanoid, v72, SeatPart)
            end
        elseif p63.Seat then
            p63:Leave()
        end
    end,
    Landing = function(p64, p65) -- Landing | line: 598
        local v73 = p64.Modules.World.WorldFolder.Get()

        if v73 then
            for _, v74 in ipairs(p64.Config.BoatConfig.Landings(v73)) do
                if (v74.Position - p65).Magnitude <= 120 then
                    return v74.CFrame
                end
            end

            local Interactable = v73:FindFirstChild("Interactable")
            local HumanoidRootPart, v75, v76

            for _, v77 in ipairs(p64.Config.BoatConfig.Shipyards(v73)) do
                local HumanoidRootPart2 = v77.Npc:FindFirstChild("HumanoidRootPart")
                local v78 = HumanoidRootPart2 and (HumanoidRootPart2.Position - p65).Magnitude

                if v78 and (not v75 or v78 < v75) then
                    HumanoidRootPart = HumanoidRootPart2
                    v76 = v77.Npc.Parent ~= Interactable
                    v75 = v78
                end
            end

            if HumanoidRootPart and v76 and v75 <= 120 then
                return HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
            end
        end

        return nil
    end,
    GoHome = function(p66) -- GoHome | line: 623
        -- upvalues: Players (copy)
        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local v79

        if not Humanoid or Humanoid.Health <= 0 then
            return
        else
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

            v79 = HumanoidRootPart and p66:Landing(HumanoidRootPart.Position)
        end

        Humanoid.Sit = false
        p66.GoingHome = true
        task.spawn(function() -- line: 633
            -- upvalues: p66 (copy), Character (copy), Humanoid (copy), v79 (ref)
            local v81 = os.clock() + 1

            while Humanoid.SeatPart and os.clock() < v81 do
                task.wait()
            end

            if rawget(p66.Controllers.Cutscene, "World") == nil then
                if not (v79 and Character.Parent) then
                    p66.Controllers.Map:SpawnInWorld()
                else
                    Character:PivotTo(v79)
                end
            end

            p66.GoingHome = false

            local PendingOffer = p66.PendingOffer

            p66.PendingOffer = false

            if PendingOffer then
                p66:StartOffer(PendingOffer.Seconds, PendingOffer.Model)
            else
                p66:RefreshReturn()
            end
        end)
    end,
    PaintVisibility = function(_, p68, p69, p70) -- PaintVisibility | line: 656
        if p69:IsA("BasePart") then
            p69.LocalTransparencyModifier = p70 and 0 or 1

            if p68.Collide[p69] == nil then
                p68.Collide[p69] = p69.CanCollide
            end

            if p70 then
                p69.CanCollide = p68.Collide[p69]
            else
                p69.CanCollide = false
            end
        else
            local v82 = false
            local v83 = false
            local v84 = false
            local v85 = false

            if p69:IsA("Decal") then
                v85 = true
            else
                v82 = true
            end

            if v82 then
                if p69:IsA("Texture") then
                    v85 = true
                else
                    v83 = true
                end
            end

            v82 = false

            if v83 then
                if p69:IsA("Light") then
                    v84 = true
                else
                    v82 = true
                end
            end

            v83 = false

            if v82 then
                if p69:IsA("ParticleEmitter") then
                    v84 = true
                else
                    v83 = true
                end
            end

            v82 = false

            if v83 then
                if p69:IsA("SurfaceGui") then
                    v84 = true
                else
                    v82 = true
                end
            end

            v83 = false

            if v82 then
                if p69:IsA("BillboardGui") then
                    v84 = true
                else
                    v85 = false
                end
            end

            v82 = false

            if v84 then
                if p68.Enabled[p69] ~= nil then
                    v83 = true
                else
                    v82 = true
                end
            end

            v84 = false

            if v82 then
                v83 = true
                p68.Enabled[p69] = p69.Enabled
            end

            v82 = false

            if v83 then
                if p70 then
                    v84 = true
                else
                    v82 = true
                end
            end

            v83 = false

            local v86

            if v82 then
                v86 = false
                v83 = true
            end

            if v84 then
                v86 = p68.Enabled[p69]
                v83 = true
            end

            if v83 then
                v85 = false
                p69.Enabled = v86
            end

            if not v85 then
                return
            end

            if p68.Transparencies[p69] == nil then
                p68.Transparencies[p69] = p69.Transparency
            end

            if p70 then
                p69.Transparency = p68.Transparencies[p69]
            else
                p69.Transparency = 1
            end
        end
    end,
    SetBoatVisible = function(p71, p72, p73) -- SetBoatVisible | line: 676
        if p72.Visible == p73 then
            return
        end

        p72.Visible = p73

        if not p73 then
            table.clear(p72.Collide)
        end

        for _, descendant in ipairs(p72.Model:GetDescendants()) do
            p71:PaintVisibility(p72, descendant, p73)
        end
    end,
    RefreshPrompts = function(p74) -- RefreshPrompts | line: 689
        -- upvalues: Players (copy)
        local v87 = tostring(Players.LocalPlayer.UserId)

        for v88, v89 in pairs(p74.Prompts) do
            local PlayerByUserId = Players:GetPlayerByUserId(tonumber(v88.Name) or 0)
            local v90 = PlayerByUserId ~= nil and p74.Controllers.Islands:SharesWorld(PlayerByUserId)
            local v91 = v90 and p74.Seat == nil

            for v92, v93 in pairs(v89.Prompts) do
                if v93.Instance and v93.Instance.Parent then
                    local v94 = not v92:IsA("VehicleSeat") or v88.Name == v87

                    p74.Modules.Interaction.Proximity.SetEnabled(v93.Instance, v91 and v94 and v92.Occupant == nil)
                end
            end

            p74:SetBoatVisible(v89, v90)
        end
    end,
    Unwatch = function(p75, p76) -- Unwatch | line: 705
        local v95 = p75.Prompts[p76]

        if not v95 then
            return
        end

        p75.Prompts[p76] = nil

        if p75.Drive and p75.Drive.Model == p76 then
            p75:StopDriving()
        end

        for _, v96 in ipairs(v95.Connections) do
            v96:Disconnect()
        end

        for _, v97 in pairs(v95.Prompts) do
            v97.Clear()
        end

        if v95.Billboard then
            v95.Billboard:Destroy()
        end
    end,
    MakeBillboard = function(_, p78, p79) -- MakeBillboard | line: 725
        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "DespawnBillboard"
        BillboardGui.Size = UDim2.fromOffset(220, 40)
        BillboardGui.StudsOffset = Vector3.new(0, 9, 0)
        BillboardGui.AlwaysOnTop = true
        BillboardGui.MaxDistance = 150
        BillboardGui.Adornee = p79

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextStrokeTransparency = 0.3
        TextLabel.Visible = false
        TextLabel.Parent = BillboardGui
        BillboardGui.Parent = p78

        return BillboardGui, TextLabel
    end,
    PaintBillboards = function(p80) -- PaintBillboards | line: 746
        -- upvalues: Exact (copy)
        local v98 = Exact()

        for v99, v100 in pairs(p80.Prompts) do
            local v101 = p80:StateOf(v99)
            local v102 = v101 and v101.DespawnAt
            local Label = v100.Label

            if Label then
                if type(v102) == "number" then
                    Label.Text = string.format("Despawns in %ds", (math.max(math.ceil(v102 - v98), 0)))
                    Label.Visible = true
                else
                    Label.Visible = false
                end
            end
        end
    end,
    Watch = function(p81, p82) -- Watch | line: 764
        -- upvalues: Players (copy)
        if not p81.Prompts[p82] and p82:IsA("Model") then
            local v105 = p82:WaitForChild("Seats", 5)
            local t10

            if not v105 or not p82.Parent or p81.Prompts[p82] then
                return
            else
                t10 = {
                    Model = p82,
                    Prompts = {},
                    Connections = {},
                    Transparencies = {},
                    Enabled = {},
                    Collide = {}
                }
                p81.Prompts[p82] = t10

                local Connections = t10.Connections
                local DescendantAdded = p82.DescendantAdded
                local t11 = t10

                table.insert(Connections, DescendantAdded:Connect(function(p83) -- line: 782
                    -- upvalues: p81 (copy), t11 (copy)
                    if t11.Visible == false then
                        p81:PaintVisibility(t11, p83, false)
                    end
                end))

                local v108 = p82:WaitForChild("Hitbox", 5)

                if v108 and v108:IsA("BasePart") and p81.Prompts[p82] == t10 then
                    local v109, v110 = p81:MakeBillboard(p82, v108)

                    t10.Billboard = v109
                    t10.Label = v110
                end
            end

            if p82.Name == tostring(Players.LocalPlayer.UserId) then
                p81:StartDriving(p82)
            end

            for _, child in ipairs(v105:GetChildren()) do
                if child:IsA("VehicleSeat") then
                    if not child.Disabled then
                        t10.Prompts[child] = p81.Modules.Interaction.Proximity.Create(function() -- line: 802
                            -- upvalues: p81 (copy), p82 (copy), child (copy)
                            p81.Events.Client("Boat"):Fire(true, "Sit", p82, child.Name)
                        end, {
                            Name = "BoatSeatPrompt",
                            ActionText = "Drive",
                            ObjectText = "Driver Seat",
                            MaxActivationDistance = p81.Config.BoatConfig.SeatPromptDistance,
                            Parent = child,
                            HighlightParent = p82
                        })
                        table.insert(t10.Connections, child:GetPropertyChangedSignal("Occupant"):Connect(function() -- line: 812
                            -- upvalues: p81 (copy)
                            p81:RefreshPrompts()
                        end))
                    end
                elseif child:IsA("Seat") and not child.Disabled then
                    t10.Prompts[child] = p81.Modules.Interaction.Proximity.Create(function() -- line: 802
                        -- upvalues: p81 (copy), p82 (copy), child (copy)
                        p81.Events.Client("Boat"):Fire(true, "Sit", p82, child.Name)
                    end, {
                        Name = "BoatSeatPrompt",
                        ActionText = "Sit",
                        ObjectText = "Passenger Seat",
                        MaxActivationDistance = p81.Config.BoatConfig.SeatPromptDistance,
                        Parent = child,
                        HighlightParent = p82
                    })
                    table.insert(t10.Connections, child:GetPropertyChangedSignal("Occupant"):Connect(function() -- line: 812
                        -- upvalues: p81 (copy)
                        p81:RefreshPrompts()
                    end))
                end
            end

            p81:RefreshPrompts()
        end
    end,
    StartShipyard = function(p84, p85) -- StartShipyard | line: 819
        for _, v115 in ipairs(p84.ShipyardPrompts) do
            v115.Clear()
        end

        table.clear(p84.ShipyardPrompts)

        for _, v116 in ipairs(p84.Config.BoatConfig.Shipyards(p85)) do
            local Npc = v116.Npc
            local HumanoidRootPart = Npc:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart then
                table.insert(p84.ShipyardPrompts, p84.Modules.Interaction.Proximity.Create(function() -- line: 830
                    -- upvalues: p84 (copy)
                    local Boats = p84.UI:Get("Boats")

                    if Boats and not Boats:IsOpened() then
                        Boats:Open()
                    end
                end, {
                    Name = "ShipyardPrompt",
                    ActionText = "View Boats",
                    MaxActivationDistance = 10,
                    Parent = HumanoidRootPart,
                    HighlightParent = Npc
                }))
            end
        end
    end,
    BindCharacter = function(p86, p87) -- BindCharacter | line: 845
        -- upvalues: Players (copy)
        if p86.SeatedConnection then
            p86.SeatedConnection:Disconnect()
            p86.SeatedConnection = nil
        end

        if p86.Seat then
            p86:Leave()
        end

        local v118 = p87:WaitForChild("Humanoid", 10)

        if v118 and v118:IsA("Humanoid") and Players.LocalPlayer.Character == p87 then
            p86.Humanoid = v118
            p86.SeatedConnection = v118:GetPropertyChangedSignal("SeatPart"):Connect(function() -- line: 858
                -- upvalues: p86 (copy)
                p86:SyncSeat()
            end)
            p86:SyncSeat()
        end
    end,
    Init = function(p88) -- Init | line: 864
        -- upvalues: Players (copy), Workspace (copy), Animation (copy), t1 (copy)
        p88.Prompts = {}
        p88.Replicas = {}
        p88.Casting = false
        p88.FuelBlink = false
        p88.FuelLabelColor = false
        p88.FuelModel = false
        p88.FuelShown = 0
        p88.FuelTo = 0
        p88.EmptyNoticeModel = false
        p88.ShipyardPrompts = {}
        p88.ReturnFrame = false
        p88.ReturnRest = false
        p88.ReturnMove = false
        p88.ReturnShown = false
        p88.ReturnTween = false
        p88.ReturnBlockedUntil = 0
        p88.OfferUntil = 0
        p88.OfferModel = false
        p88.PendingOffer = false
        p88.GoingHome = false
        p88.DeckParams = RaycastParams.new()
        p88.DeckParams.FilterType = Enum.RaycastFilterType.Include
        p88.DeckParams.CollisionGroup = "Player"
        p88.LandParams = RaycastParams.new()
        p88.LandParams.FilterType = Enum.RaycastFilterType.Exclude
        p88.LandParams.RespectCanCollide = true
        p88.Events.Client("Boat"):Connect(function(p89, p90, p91) -- line: 892
            -- upvalues: p88 (copy)
            if p89 == "Home" then
                p88:GoHome()
            elseif p89 == "Offer" and type(p90) == "number" and typeof(p91) == "Instance" then
                if p88.GoingHome then
                    p88.PendingOffer = {
                        Seconds = p90,
                        Model = p91
                    }
                else
                    p88:StartOffer(p90, p91)
                end
            elseif p89 == "Deck" and typeof(p90) == "Instance" then
                p88:PlaceOnDeck(p90)
            elseif p89 == "Resume" then
                local ResumeCallback = p88.ResumeCallback

                p88.ResumeCallback = nil

                if ResumeCallback then
                    ResumeCallback(p90, p91)
                end
            elseif p89 == "Error" and type(p90) == "string" then
                p88.Utils.Messaging.Notification({
                    Style = "Error",
                    Duration = 4,
                    Text = p90
                })
            end
        end)
        p88.Controllers.Replica.OnNew("Boat", function(p92) -- line: 917
            -- upvalues: p88 (copy)
            p88:AttachReplica(p92)
        end)
        p88.Controllers.Islands:OnWorldReady(function(p93) -- line: 920
            -- upvalues: p88 (copy)
            p88:StartShipyard(p93)
        end)
        p88.Controllers.Islands:OnPondsChanged(function() -- line: 923
            -- upvalues: p88 (copy)
            p88:RefreshPrompts()
        end)

        local LocalPlayer = Players.LocalPlayer

        LocalPlayer.CharacterAdded:Connect(function(p94) -- line: 928
            -- upvalues: p88 (copy)
            p88:BindCharacter(p94)
        end)

        if LocalPlayer.Character then
            task.spawn(p88.BindCharacter, p88, LocalPlayer.Character)
        end

        task.spawn(function() -- line: 935
            -- upvalues: p88 (copy), LocalPlayer (copy), Animation (copy), t1 (copy)
            local v119 = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD", 30)
            local v120 = v119 and v119:WaitForChild("Footer", 30)
            local v121 = v120 and v120:WaitForChild("Boat", 30)
            local v122 = v121 and v121:WaitForChild("Exit", 30)

            if not v122 or not v122:IsA("GuiButton") then
                warn(string.format("boat_hud_missing: %s", "HUD.Footer.Boat.Exit"))

                return
            end

            p88:RefreshHud()
            Animation:InitButton(v122)
            v122.Activated:Connect(function() -- line: 947
                -- upvalues: p88 (copy)
                if p88.Seat and not p88.Casting then
                    p88.Events.Client("Boat"):Fire(true, "Exit")
                end
            end)

            local v123 = v120:WaitForChild("BoatReturn", 30)
            local Button = v123 and v123:FindFirstChild("Button")

            if not (Button and Button:IsA("GuiButton")) then
                warn(string.format("boat_hud_missing: %s", "HUD.Footer.BoatReturn.Button"))
            else
                p88.ReturnFrame = v123
                p88.ReturnRest = v123.Position

                for _, v124 in ipairs(t1) do
                    local v125 = v120:FindFirstChild(v124)

                    if v125 and v125:IsA("GuiObject") then
                        v125:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 964
                            -- upvalues: p88 (copy)
                            p88:PlaceReturn()
                        end)
                    end
                end

                Animation:InitButton(Button)
                Button.Activated:Connect(function() -- line: 970
                    -- upvalues: p88 (copy)
                    p88:RequestReturn()
                end)
                p88:RefreshReturn()
            end
        end)
        p88.Folder = Workspace:WaitForChild(p88.Config.BoatConfig.Folder, 30)

        if p88.Folder then
            p88.Folder.ChildAdded:Connect(function(p95) -- line: 981
                -- upvalues: p88 (copy)
                p88:Watch(p95)
            end)
            p88.Folder.ChildRemoved:Connect(function(p96) -- line: 984
                -- upvalues: p88 (copy)
                p88:Unwatch(p96)
            end)

            for _, child in ipairs(p88.Folder:GetChildren()) do
                task.spawn(p88.Watch, p88, child)
            end

            p88.Life = require(script.Life)
            p88.Life:Start(p88)
            task.spawn(function() -- line: 992
                -- upvalues: p88 (copy)
                while true do
                    task.wait(0.2)
                    p88:PaintBillboards()
                end
            end)

            while true do
                task.wait(1)
                p88:SyncSeat()
                p88:RefreshPrompts()
                p88:RefreshReturn()
            end
        end

        warn(string.format("boat_folder_missing: Workspace.%s", p88.Config.BoatConfig.Folder))
    end
}
