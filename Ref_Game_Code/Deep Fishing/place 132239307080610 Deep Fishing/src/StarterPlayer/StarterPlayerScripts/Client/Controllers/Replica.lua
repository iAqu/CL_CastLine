-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Replica = require(game.ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Replica"))
local Remote, Signal, Maid = Replica.Remote, Replica.Signal, Replica.Maid
local t1 = {}
local CollectionService = game:GetService("CollectionService")

game:GetService("ReplicatedStorage")
game:GetService("Players")

local v1 = false
local t2 = {}
local t3 = {}
local t4 = {}
local t5 = {}
local t6 = {}
local ReplicaRequestData = Remote.New("ReplicaRequestData")
local ReplicaSet = Remote.New("ReplicaSet")
local ReplicaSetValues = Remote.New("ReplicaSetValues")
local ReplicaTableInsert = Remote.New("ReplicaTableInsert")
local ReplicaTableRemove = Remote.New("ReplicaTableRemove")
local ReplicaWrite = Remote.New("ReplicaWrite")
local ReplicaSignal = Remote.New("ReplicaSignal")
local ReplicaParent = Remote.New("ReplicaParent")
local ReplicaCreate = Remote.New("ReplicaCreate")
local ReplicaBind = Remote.New("ReplicaBind")
local ReplicaDestroy = Remote.New("ReplicaDestroy")
local v2 = Remote.New("ReplicaSignalUnreliable", true)
local t7 = {}
local v3 = false

local function LoadWriteLib(p1) -- line: 115
    -- upvalues: t7 (copy)
    local v4 = t7[p1]

    if v4 ~= nil then
        return v4
    end

    local v5 = require(p1)
    local t8 = {}

    for v6, v7 in pairs(v5) do
        table.insert(t8, {
            v6,
            v7
        })
    end

    table.sort(t8, function(p2, p3) -- line: 131
        return p2[1] < p3[1]
    end)

    local t10 = {}

    for v8, v9 in ipairs(t8) do
        local t11 = {
            Name = v9[1],
            Id = v8,
            fn = v9[2]
        }

        t10[v9[1]] = t11
        t10[v8] = t11
    end

    t7[p1] = t10

    return t10
end

local v10

local function AcquireRunnerThreadAndCallEventHandler(p4, ...) -- line: 181
    -- upvalues: v10 (ref)
    local v11 = v10

    v10 = nil
    p4(...)
    v10 = v11
end

local function RunEventHandlerInFreeThread(...) -- line: 189
    -- upvalues: AcquireRunnerThreadAndCallEventHandler (copy)
    AcquireRunnerThreadAndCallEventHandler(...)

    while true do
        AcquireRunnerThreadAndCallEventHandler(coroutine.yield())
    end
end

local t12 = {
    IsReady = false,
    OnLocalReady = Signal.New()
}

t12.__index = t12

local function ReplicaNew(p5, p6) -- line: 202
    -- upvalues: Signal (copy), Maid (copy), t1 (copy), t3 (copy), t4 (copy), LoadWriteLib (copy), t12 (copy)
    local v12 = if p6[5] == nil then nil else LoadWriteLib(p6[5])
    local v13 = p6[1]
    local v14 = t4[p6[4]] or t3[p6[4]]
    local v15 = setmetatable({
        BoundInstance = nil,
        Tags = p6[2],
        Data = p6[3],
        Id = p5,
        Token = v13,
        Parent = v14,
        Children = {},
        OnClientEvent = Signal.New(),
        Maid = Maid.New(t1),
        self_creation = p6,
        write_lib = v12,
        set_listeners = {},
        write_listeners = {},
        changed_listeners = Signal.New()
    }, t12)

    if v14 ~= nil then
        v14.Children[v15] = true
    end

    return v15
end

function t12.RequestData() -- line: 241
    -- upvalues: v1 (ref), ReplicaRequestData (copy), t12 (copy)
    if v1 ~= true then
        v1 = true
        task.spawn(function() -- line: 249
            -- upvalues: ReplicaRequestData (copy), t12 (copy)
            ReplicaRequestData:FireServer()

            while task.wait(2) and t12.IsReady ~= true do
                ReplicaRequestData:FireServer()
            end
        end)
    end
end

function t12.OnNew(p7, p8) -- line: 264
    -- upvalues: Signal (copy), t2 (copy), t6 (copy), v10 (ref), RunEventHandlerInFreeThread (copy)
    if type(p7) ~= "string" then
        error((("[%*]: \"token\" must be a string"):format(script.Name)))
    end

    local v16 = t6[p7]

    if v16 == nil then
        v16 = Signal.New()
        t6[p7] = v16
    end

    local v17 = t2[p7]
    local connection = v16:Connect(p8)

    if v17 ~= nil then
        local t14 = {}

        for v18 in pairs(v17) do
            t14[v18] = true
        end

        task.defer(function() -- line: 288
            -- upvalues: p8 (copy), connection (copy), t14 (copy), v10 (ref), RunEventHandlerInFreeThread (copy)
            for v19 in pairs(t14) do
                if connection.IsConnected ~= true then
                    break
                end

                v10 = v10 or coroutine.create(RunEventHandlerInFreeThread)
                task.spawn(v10, p8, v19)
            end
        end)
    end

    return connection
end

function t12.FromId(p9) -- line: 306
    -- upvalues: t3 (copy)
    return t3[p9]
end

function t12.Test() -- line: 310
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    return {
        TokenReplicas = t2,
        Replicas = t3,
        BindReplicas = t4,
        BindInstances = t5
    }
end

function t12.OnSet(p10, p11, p12) -- line: 319
    -- upvalues: Signal (copy)
    local v20 = table.concat(p11, ".")
    local v21 = p10.set_listeners[v20]

    if v21 == nil then
        v21 = Signal.New()
        p10.set_listeners[v20] = v21
    end

    return v21:Connect(p12)
end

function t12.OnWrite(p13, p14, p15) -- line: 330
    -- upvalues: Signal (copy)
    local v22 = p13.write_listeners[p14]

    if v22 == nil then
        v22 = Signal.New()
        p13.write_listeners[p14] = v22
    end

    return v22:Connect(p15)
end

function t12.OnChange(p16, p17) -- line: 340
    return p16.changed_listeners:Connect(p17)
end

function t12.GetChild(p18, p19) -- line: 344
    if type(p19) ~= "string" then
        error((("[%*]: \"token\" must be a string"):format(script.Name)))
    end

    for v23 in pairs(p18.Children) do
        if v23.Token == p19 then
            return v23
        end
    end

    return nil
end

function t12.FireServer(p20, ...) -- line: 356
    -- upvalues: ReplicaSignal (copy)
    ReplicaSignal:FireServer(p20.Id, ...)
end

function t12.UFireServer(p21, ...) -- line: 360
    -- upvalues: v2 (copy)
    v2:FireServer(p21.Id, ...)
end

function t12.Identify(p22) -- line: 364
    local v24 = ""
    local v25 = true

    for v26, v27 in pairs(p22.Tags) do
        v24 ..= ("%*%*=%*"):format(if v25 == true then "" else ";", tostring(v26), (tostring(v27)))
        v25 = false
    end

    return (("[Id:%*;Token:%*;Tags:[%*]]"):format(p22.Id, p22.Token, v24))
end

function t12.IsActive(p23) -- line: 374
    return p23.Maid:IsActive()
end

function t12.Set(p24, p25, p26) -- line: 378
    -- upvalues: v3 (ref)
    if v3 ~= true then
        error((("[%*]: \"Set()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v28 = p24.Data

    for i = 1, #p25 - 1 do
        v28 = v28[p25[i]]
    end

    local v29 = p25[#p25]
    local v30 = v28[v29]

    v28[v29] = p26

    if next(p24.set_listeners) ~= nil then
        local v31 = p24.set_listeners[table.concat(p25, ".")]

        if v31 ~= nil then
            v31:Fire(p26, v30)
        end
    end

    p24.changed_listeners:Fire("Set", p25, p26, v30)
end

function t12.SetValues(p27, p28, p29) -- line: 406
    -- upvalues: v3 (ref)
    if v3 ~= true then
        error((("[%*]: \"SetValues()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v32 = p27.Data

    for _, v33 in ipairs(p28) do
        v32 = v32[v33]
    end

    for v34, v35 in pairs(p29) do
        v32[v34] = v35
    end

    p27.changed_listeners:Fire("SetValues", p28, p29)
end

function t12.TableInsert(p30, p31, p32, p33) -- line: 428
    -- upvalues: v3 (ref)
    if v3 ~= true then
        error((("[%*]: \"TableInsert()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v36 = p30.Data

    for _, v37 in ipairs(p31) do
        v36 = v36[v37]
    end

    local v38

    if p33 ~= nil then
        table.insert(v36, p33, p32)
        v38 = p33
    else
        table.insert(v36, p32)
        v38 = #v36
    end

    p30.changed_listeners:Fire("TableInsert", p31, p32, v38)

    return v38
end

function t12.TableRemove(p34, p35, p36) -- line: 455
    -- upvalues: v3 (ref)
    if v3 ~= true then
        error((("[%*]: \"TableRemove()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v39 = p34.Data

    for _, v40 in ipairs(p35) do
        v39 = v39[v40]
    end

    local v41 = table.remove(v39, p36)

    p34.changed_listeners:Fire("TableRemove", p35, v41, p36)

    return v41
end

function t12.Write(p37, p38, ...) -- line: 477
    -- upvalues: v3 (ref)
    if v3 ~= true then
        error((("[%*]: \"Write()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v42 = p37.write_lib[p38]
    local v43 = table.pack(v42.fn(p37, ...))
    local v44 = p37.write_listeners[p38]

    if v44 ~= nil then
        v44:Fire(...)
    end

    return table.unpack(v43)
end

local function DestroyReplica(p39, p40) -- line: 499
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy), DestroyReplica (copy)
    for v45 in pairs(p39.Children) do
        DestroyReplica(v45, true)
    end

    if p40 ~= true and p39.Parent ~= nil then
        p39.Parent.Children[p39] = nil
    end

    local Id = p39.Id
    local v46 = t2[p39.Token]

    if v46 ~= nil then
        v46[p39] = nil
    end

    if t3[Id] == p39 then
        t3[Id] = nil
    end

    if t4[Id] == p39 then
        t4[Id] = nil
    end

    p39.Maid:Unlock(t1)
    p39.Maid:Cleanup()
    p39.BoundInstance = nil
end

local function ReplicaToBindBuffer(p41, p42) -- line: 531
    -- upvalues: t4 (copy), ReplicaNew (copy), DestroyReplica (copy), ReplicaToBindBuffer (copy)
    local v47 = ReplicaNew(p41.Id, p41.self_creation)

    t4[p41.Id] = v47

    for v48 in pairs(p41.Children) do
        ReplicaToBindBuffer(v48, true)
    end

    if p42 ~= true then
        DestroyReplica(p41)
    end

    return v47
end

local function ReplicaFromBindBuffer(p43, p44) -- line: 552
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), t6 (copy), ReplicaFromBindBuffer (copy)
    local v49, v50

    if p44 ~= nil then
        v49 = p44
        v50 = false
    else
        v49 = {}
        v50 = true
    end

    t4[p43.Id] = nil

    local Token = p43.Token
    local v51 = t2[Token]

    if v51 == nil then
        v51 = {}
        t2[Token] = v51
    end

    v51[p43] = true
    t3[p43.Id] = p43
    table.insert(v49, p43)

    for v52 in pairs(p43.Children) do
        ReplicaFromBindBuffer(v52, v49)
    end

    if v50 == true then
        for _, v53 in ipairs(v49) do
            local v54 = t6[v53.Token]

            if v54 ~= nil then
                v54:Fire(v53)
            end
        end
    end
end

local function CreationScan(p45, p46, p47) -- line: 591
    -- upvalues: CreationScan (copy)
    local v55 = p45[p47]

    if v55 ~= nil then
        table.sort(v55, function(p48, p49) -- line: 595
            return p48.Id < p49.Id
        end)

        for _, v56 in ipairs(v55) do
            p46(v56.Id, v56.SelfCreation)
            CreationScan(p45, p46, v56.Id)
        end
    end
end

local function BreadthCreationSort(p50, p51, p52) -- line: 607
    -- upvalues: CreationScan (copy)
    local t15 = {}
    local t16 = {}
    local t17 = {}

    if type(p50[1]) == "table" then
        for _, v58 in ipairs(p50) do
            for v59, v60 in pairs(v58) do
                local t18 = {
                    Id = tonumber(v59),
                    SelfCreation = v60
                }
                local v61 = v60[4]

                if v61 == 0 or t18.Id == p51 then
                    table.insert(t15, t18)
                elseif v58[tostring(v61)] ~= nil then
                    local v62 = t16[v61]

                    if v62 == nil then
                        v62 = {}
                        t16[v61] = v62
                    end

                    table.insert(v62, t18)
                else
                    table.insert(t17, t18)
                end
            end
        end
    else
        for v63, v64 in pairs(p50) do
            local t19 = {
                Id = tonumber(v63),
                SelfCreation = v64
            }
            local v65 = v64[4]

            if v65 == 0 or t19.Id == p51 then
                table.insert(t15, t19)
            elseif p50[tostring(v65)] ~= nil then
                local v66 = t16[v65]

                if v66 == nil then
                    v66 = {}
                    t16[v65] = v66
                end

                table.insert(v66, t19)
            else
                table.insert(t17, t19)
            end
        end
    end

    table.sort(t15, function(p53, p54) -- line: 658
        return p53.Id < p54.Id
    end)

    local t20 = {}

    for _, v67 in ipairs(t15) do
        p52(v67.Id, v67.SelfCreation)
        CreationScan(t16, p52, v67.Id)
    end

    if #t17 ~= 0 then
        local v68 = ("[%*]: GROUP REPLICATION ERROR - Missing parents for:\n"):format(script.Name)

        for i = 1, math.min(#t17, 50) do
            local v70 = t17[i]
            local SelfCreation = v70.SelfCreation
            local v71 = ""
            local v72 = true

            for v73, v74 in pairs(SelfCreation[2]) do
                v71 ..= ("%*%*=%*"):format(if v72 == true then "" else ";", tostring(v73), (tostring(v74)))
                v72 = false
            end

            v68 ..= ("[Id:%*;ParentId:%*;Token:%*;Tags:[%*]]\n"):format(v70.Id, SelfCreation[4], SelfCreation[1], v71)
        end

        if #t17 > 50 then
            v68 ..= ("(hiding %* more)\n"):format(50 - #t17)
        end

        local v75 = v68 .. "Traceback:\n" .. debug.traceback()

        warn(v75)
    end

    return t20
end

local function GetInternalReplica(p55) -- line: 699
    -- upvalues: t3 (copy), t4 (copy)
    local v76 = t3[p55] or t4[p55]

    if v76 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p55)))
    end

    return v76
end

ReplicaRequestData.OnClientEvent:Connect(function() -- line: 709
    -- upvalues: t12 (copy)
    if t12.IsReady == true then
        return
    end

    t12.IsReady = true
    print((("[%*]: Initial data received"):format(script.Name)))
    t12.OnLocalReady:Fire()
end)
ReplicaSet.OnClientEvent:Connect(function(p56, p57, p58) -- line: 719
    -- upvalues: t3 (copy), t4 (copy), v3 (ref)
    local v77 = t3[p56] or t4[p56]

    if v77 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p56)))
    end

    v3 = true

    local Set = v77.Set
    local ok, result = pcall(Set, v77, p57, p58)

    v3 = false

    if ok ~= true then
        error(("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v77:Identify())) .. result)
    end
end)
ReplicaSetValues.OnClientEvent:Connect(function(p59, p60, p61) -- line: 729
    -- upvalues: t3 (copy), t4 (copy), v3 (ref)
    local v78 = t3[p59] or t4[p59]

    if v78 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p59)))
    end

    v3 = true

    local SetValues = v78.SetValues
    local ok, result = pcall(SetValues, v78, p60, p61)

    v3 = false

    if ok ~= true then
        error(("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v78:Identify())) .. result)
    end
end)
ReplicaTableInsert.OnClientEvent:Connect(function(p62, p63, p64, p65) -- line: 739
    -- upvalues: t3 (copy), t4 (copy), v3 (ref)
    local v79 = t3[p62] or t4[p62]

    if v79 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p62)))
    end

    v3 = true

    local TableInsert = v79.TableInsert
    local ok, result = pcall(TableInsert, v79, p63, p64, p65)

    v3 = false

    if ok ~= true then
        error(("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v79:Identify())) .. result)
    end
end)
ReplicaTableRemove.OnClientEvent:Connect(function(p66, p67, p68) -- line: 749
    -- upvalues: t3 (copy), t4 (copy), v3 (ref)
    local v80 = t3[p66] or t4[p66]

    if v80 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p66)))
    end

    v3 = true

    local TableRemove = v80.TableRemove
    local ok, result = pcall(TableRemove, v80, p67, p68)

    v3 = false

    if ok ~= true then
        error(("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v80:Identify())) .. result)
    end
end)
ReplicaWrite.OnClientEvent:Connect(function(p69, p70, ...) -- line: 759
    -- upvalues: t3 (copy), t4 (copy), v3 (ref)
    local v81 = t3[p69] or t4[p69]

    if v81 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p69)))
    end

    local Name = v81.write_lib[p70].Name

    v3 = true

    local Write = v81.Write
    local ok, result = pcall(Write, v81, Name, ...)

    v3 = false

    if ok ~= true then
        error(("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v81:Identify())) .. result)
    end
end)

local function RemoteSignalHandle(p71, ...) -- line: 770
    -- upvalues: t3 (copy), t4 (copy)
    local v82 = t3[p71] or t4[p71]

    if v82 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p71)))
    end

    v82.OnClientEvent:Fire(...)
end

ReplicaSignal.OnClientEvent:Connect(RemoteSignalHandle)
v2.OnClientEvent:Connect(RemoteSignalHandle)
ReplicaParent.OnClientEvent:Connect(function(p72, p73) -- line: 778
    -- upvalues: t3 (copy), t4 (copy), ReplicaToBindBuffer (copy), ReplicaFromBindBuffer (copy)
    local v83 = t3[p72] or t4[p72]

    if v83 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p72)))
    end

    local Parent = v83.Parent
    local v84 = t3[p73] or t4[p73]

    if v84 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p73)))
    end

    Parent.Children[v83] = nil
    v84.Children[v83] = true
    v83.Parent = v84
    v83.self_creation[4] = p73

    if t4[Parent.Id] == nil or t3[p73] == nil then
        if t3[Parent.Id] ~= nil and t4[p73] ~= nil then
            ReplicaToBindBuffer(v83)
        end
    else
        ReplicaFromBindBuffer(v83)
    end
end)
ReplicaCreate.OnClientEvent:Connect(function(p74, p75) -- line: 799
    -- upvalues: t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), ReplicaNew (copy), BreadthCreationSort (copy)
    local t21 = {}

    BreadthCreationSort(p74, p75, function(p76, p77) -- line: 803
        -- upvalues: t21 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), ReplicaNew (copy)
        local v85 = p77[4]
        local v86 = ReplicaNew(p76, p77)
        local v87

        if v85 == 0 then
            if v86.Tags.Bind == true then
                local v88 = t5[p76]

                v86.BoundInstance = v88
                v87 = v88 == nil
            else
                v87 = false
            end
        else
            v87 = t4[v85] ~= nil
        end

        if v87 == true then
            t4[p76] = v86
        else
            local Token = v86.Token
            local v89 = t2[Token]

            if v89 == nil then
                v89 = {}
                t2[Token] = v89
            end

            v89[v86] = true
            t3[p76] = v86
            table.insert(t21, v86)
        end
    end)

    for _, v90 in ipairs(t21) do
        local v91 = t6[v90.Token]

        if v91 ~= nil then
            v91:Fire(v90)
        end
    end
end)
ReplicaBind.OnClientEvent:Connect(function(p78) -- line: 858
    -- upvalues: t3 (copy), t4 (copy), t5 (copy), ReplicaToBindBuffer (copy)
    local v92 = t3[p78] or t4[p78]

    if v92 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p78)))
    end

    v92.Tags.Bind = true

    local v93 = t5[p78]

    v92.BoundInstance = v93

    if v93 == nil then
        ReplicaToBindBuffer(v92)
    end
end)
ReplicaDestroy.OnClientEvent:Connect(function(p79) -- line: 872
    -- upvalues: t3 (copy), t4 (copy), DestroyReplica (copy)
    local v94 = t3[p79] or t4[p79]

    if v94 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, p79)))
    end

    DestroyReplica(v94)
end)

local function OnBindInstanceAdded(p80) -- line: 879
    -- upvalues: t4 (copy), t5 (copy), ReplicaFromBindBuffer (copy)
    local Value, Parent = p80.Value, p80.Parent

    t5[Value] = Parent

    local v95 = t4[Value]

    if v95 ~= nil then
        v95.BoundInstance = Parent
        ReplicaFromBindBuffer(v95)
    end
end

local function OnBindInstanceRemoved(p81) -- line: 894
    -- upvalues: t3 (copy), t5 (copy), ReplicaToBindBuffer (copy)
    local Value = p81.Value

    t5[Value] = nil

    local v96 = t3[Value]

    if v96 ~= nil then
        ReplicaToBindBuffer(v96)
    end
end

CollectionService:GetInstanceAddedSignal("REPLICA"):Connect(function(p82) -- line: 907
    -- upvalues: t4 (copy), t5 (copy), ReplicaFromBindBuffer (copy)
    if p82:IsA("NumberValue") ~= true then
        return
    end

    local Value, Parent = p82.Value, p82.Parent

    t5[Value] = Parent

    local v97 = t4[Value]

    if v97 ~= nil then
        v97.BoundInstance = Parent
        ReplicaFromBindBuffer(v97)
    end
end)
CollectionService:GetInstanceRemovedSignal("REPLICA"):Connect(function(p83) -- line: 913
    -- upvalues: t3 (copy), t5 (copy), ReplicaToBindBuffer (copy)
    if p83:IsA("NumberValue") ~= true then
        return
    end

    local Value = p83.Value

    t5[Value] = nil

    local v98 = t3[Value]

    if v98 ~= nil then
        ReplicaToBindBuffer(v98)
    end
end)

for _, v99 in pairs(CollectionService:GetTagged("REPLICA")) do
    if v99:IsA("NumberValue") == true then
        local Value, Parent = v99.Value, v99.Parent

        t5[Value] = Parent

        local v100 = t4[Value]

        if v100 ~= nil then
            v100.BoundInstance = Parent
            ReplicaFromBindBuffer(v100)
        end
    end
end

return t12
