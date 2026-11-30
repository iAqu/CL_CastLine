-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local PrefabFolder = require(script.Parent.PrefabFolder)
local WorldsConfig = require(game:GetService("ReplicatedStorage").Shared.Config.WorldsConfig)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local t1 = {
    [134617004835659] = true
}
local t2 = {
    ["World 1"] = true
}
local t3 = {}
local v1 = RunService:IsServer()
local v2
local v3 = false
local t4 = {}
local t5 = {}

local function container() -- line: 30
    return workspace:FindFirstChild("World")
end

local function live() -- line: 34
    local World = workspace:FindFirstChild("World")

    if World then
        for _, child in ipairs(World:GetChildren()) do
            if child:FindFirstChild("Interactable") then
                return child
            end
        end
    end

    return nil
end

local function shelved(p1, p2, p3) -- line: 47
    for _, child in ipairs(p1:GetChildren()) do
        if child.Name == p2 and child:GetAttribute("UnionShell") == true == p3 then
            return child
        end
    end

    return nil
end

local function homes(p4) -- line: 56
    local t6 = {}
    local Descendants = p4:GetDescendants()

    table.insert(Descendants, p4)

    for _, v4 in ipairs(Descendants) do
        local UnionHome = v4:GetAttribute("UnionHome")

        if UnionHome then
            t6[UnionHome] = v4
        end
    end

    return t6
end

local function shellNode(p5, p6, p7, p8) -- line: 69
    -- upvalues: shellNode (copy)
    if p5 == p6 then
        return p7
    end

    local v5 = p8[p5]

    if v5 then
        return v5
    end

    local v6 = Instance.new(if p5:IsA("Model") then "Model" else "Folder")

    v6.Name = p5.Name
    v6.Parent = shellNode(p5.Parent, p6, p7, p8)
    p8[p5] = v6

    return v6
end

local function split(p9) -- line: 84
    -- upvalues: shellNode (copy)
    local t7 = {}
    local t8 = {}

    for _, descendant in ipairs(p9:GetDescendants()) do
        if descendant:IsA("PartOperation") then
            if not descendant:FindFirstAncestorWhichIsA("PartOperation") then
                table.insert(t7, descendant)
            end
        elseif descendant:IsA("Model") and descendant.PrimaryPart and descendant.PrimaryPart:IsA("PartOperation") then
            t8[descendant.PrimaryPart] = descendant
        end
    end

    if #t7 == 0 then
        return nil
    end

    local Folder = Instance.new("Folder")

    Folder.Name = p9.Name
    Folder:SetAttribute("UnionShell", true)

    local t9 = {}
    local n1 = 0
    local n2 = 0

    for _, v7 in ipairs(t7) do
        local Parent = v7.Parent
        local v8

        if Parent == p9 then
            v8 = Folder
        else
            v8 = t9[Parent]

            if not v8 then
                v8 = Instance.new(if Parent:IsA("Model") then "Model" else "Folder")
                v8.Name = Parent.Name
                v8.Parent = shellNode(Parent.Parent, p9, Folder, t9)
                t9[Parent] = v8
            end
        end

        if not Parent:GetAttribute("UnionHome") then
            n1 += 1
            Parent:SetAttribute("UnionHome", n1)
            v8:SetAttribute("UnionHome", n1)
        end

        local v9 = t8[v7]

        if v9 then
            n2 += 1
            v9:SetAttribute("UnionPrimary", n2)
            v7:SetAttribute("UnionPrimary", n2)
        end

        local clone = v7:Clone()

        clone:SetAttribute("ServerOnly", true)
        clone.Parent = Parent
        v7.Parent = v8

        if v9 then
            v9.PrimaryPart = clone
        end
    end

    return Folder
end

function t3.Get(p10) -- line: 130
    -- upvalues: live (copy)
    local v10 = live()

    if v10 or not p10 then
        return v10
    end

    local v11 = os.clock() + p10
    local v12

    while true do
        if os.clock() < v11 then
            task.wait(0.05)
            v12 = live()

            if v12 then
                break
            end

            continue
        end

        warn(string.format("world_folder_missing: no world under Workspace.World after %ds", p10))

        return nil
    end

    return v12
end

function t3.ForKey(p11) -- line: 149
    -- upvalues: t3 (copy)
    local World = workspace:FindFirstChild("World")
    local v13 = World and World:FindFirstChild(p11)

    if v13 then
        return v13
    end

    return t3.Prefab(p11)
end

function t3.ShelfFor(p12) -- line: 159
    -- upvalues: PrefabFolder (copy), WorldsConfig (copy)
    local Worlds = PrefabFolder.Get("Worlds")

    if Worlds and WorldsConfig.ParentOf(p12) then
        return Worlds:FindFirstChild("SubWorlds")
    end

    local v14 = WorldsConfig.Get(p12)

    if Worlds and v14 and v14.Shelf then
        return Worlds:FindFirstChild(v14.Shelf)
    end

    return Worlds
end

function t3.Masters() -- line: 171
    -- upvalues: WorldsConfig (copy), Players (copy), RunService (copy), ServerStorage (copy), t1 (copy), t2 (copy), t3 (copy), v1 (copy), v2 (ref), v3 (ref), split (copy)
    if not v3 and v1 then
        v3 = true

        if not (t1[game.PlaceId] and RunService:IsRunning()) then
            return nil
        end

        if #Players:GetPlayers() > 0 then
            warn("world_masters_late: a player joined before the worlds moved, this server keeps them in ReplicatedStorage")

            return nil
        end

        local v16 = ServerStorage:FindFirstChild("Replicated") or Instance.new("Folder")

        v16.Name = "Replicated"

        for v17 in pairs(WorldsConfig.Worlds) do
            if not t2[v17] then
                local v18 = t3.ShelfFor(v17)
                local v19 = v18 and v18:FindFirstChild(v17)

                if v19 then
                    v19.Parent = v16

                    local v20 = split(v19)

                    if v20 then
                        v20.Parent = v18
                    end
                end
            end
        end

        v16.Parent = ServerStorage
        v2 = v16
    end

    return v2
end

function t3.Prefab(p13) -- line: 204
    -- upvalues: t3 (copy), shelved (copy)
    local v21 = t3.Masters()
    local v22 = v21 and v21:FindFirstChild(p13)

    if v22 then
        return v22
    end

    local v23 = t3.ShelfFor(p13)

    return v23 and shelved(v23, p13, false)
end

local function shellOf(p14) -- line: 214
    -- upvalues: t3 (copy), shelved (copy)
    local v24 = t3.ShelfFor(p14.Name)

    return v24 and shelved(v24, p14.Name, true)
end

local function restore(p15) -- line: 219
    -- upvalues: t4 (copy)
    local v25 = t4[p15]

    if v25 then
        t4[p15] = nil

        for v26, v27 in pairs(v25) do
            v26.Parent = v27
        end
    end
end

local function reclaim(p16) -- line: 230
    -- upvalues: t5 (copy)
    local v28 = t5[p16]

    if v28 then
        t5[p16] = nil

        for v29, v30 in pairs(v28) do
            v29.CFrame = v30.CFrame
            v29.Parent = v30.Home
        end
    end
end

local function shellAbove(p17) -- line: 242
    -- upvalues: t3 (copy), shelved (copy)
    while true do
        if not p17 or not p17.Parent then
            return nil
        end

        if t3.ShelfFor(p17.Name) ~= p17.Parent or p17:GetAttribute("UnionShell") then
            p17 = p17.Parent
            continue
        end

        break
    end

    return (shelved(p17.Parent, p17.Name, true))
end

function t3.Fill(p18) -- line: 253
    -- upvalues: t3 (copy), t4 (copy), t5 (copy), shelved (copy), homes (copy)
    local v32 = t3.ShelfFor(p18.Name)
    local v33 = v32 and shelved(v32, p18.Name, true)

    if not v33 then
        return
    end

    local v34 = t5[v33]

    if v34 then
        t5[v33] = nil

        for v35, v36 in pairs(v34) do
            v35.CFrame = v36.CFrame
            v35.Parent = v36.Home
        end
    end

    local v37 = t4[v33]

    if v37 then
        t4[v33] = nil

        for v38, v39 in pairs(v37) do
            v38.Parent = v39
        end
    end

    local v40 = homes(p18)
    local t10 = {}

    for _, descendant in ipairs(p18:GetDescendants()) do
        local UnionPrimary = descendant:GetAttribute("UnionPrimary")

        if UnionPrimary and descendant:IsA("Model") then
            t10[UnionPrimary] = descendant
        end
    end

    local t11 = {}

    for v41, v42 in pairs((homes(v33))) do
        local v43 = v40[v41]

        if v43 then
            for _, child in ipairs(v42:GetChildren()) do
                if child:IsA("PartOperation") then
                    t11[child] = v42
                    child.Parent = v43

                    local v44 = t10[child:GetAttribute("UnionPrimary")]

                    if v44 then
                        v44.PrimaryPart = child
                    end
                end
            end
        else
            warn(string.format("union_home_missing: %s home %d keeps its unions in the shell", p18.Name, v41))
        end
    end

    t4[v33] = t11
end

function t3.Lend(p19, p20, p21) -- line: 290
    -- upvalues: t5 (copy), homes (copy), shellAbove (copy)
    local v45 = shellAbove(p19)

    if v45 and not t5[v45] and p20.Parent then
        local v46 = homes(p20)
        local Folder = Instance.new("Folder")

        Folder.Name = p20.Name .. "Unions"

        local t12 = {}

        for v47, v48 in pairs((homes(v45))) do
            if v46[v47] then
                for _, child in ipairs(v48:GetChildren()) do
                    if child:IsA("PartOperation") then
                        t12[child] = {
                            Home = v48,
                            CFrame = child.CFrame
                        }
                        child.CFrame += p21
                        child.Parent = Folder
                    end
                end
            end
        end

        if next(t12) ~= nil then
            Folder.Parent = workspace
            t5[v45] = t12

            local connection

            connection = p20.AncestryChanged:Connect(function() -- line: 318
                -- upvalues: p20 (copy), v45 (copy), Folder (copy), t12 (copy), connection (ref), t5 (copy)
                if p20.Parent then
                    return
                end

                connection:Disconnect()

                if t5[v45] == t12 then
                    local v49 = t5[v45]

                    if v49 then
                        t5[v45] = nil

                        for v50, v51 in pairs(v49) do
                            v50.CFrame = v51.CFrame
                            v50.Parent = v51.Home
                        end
                    end
                end

                Folder:Destroy()
            end)
        else
            Folder:Destroy()
        end
    end
end

function t3.Empty(p22) -- line: 330
    -- upvalues: t3 (copy), t4 (copy), shelved (copy)
    local v52 = t3.ShelfFor(p22.Name)
    local v53 = v52 and shelved(v52, p22.Name, true)

    if not v53 then
        return
    end

    local v54 = t4[v53]

    if not v54 then
        return
    end

    t4[v53] = nil

    for v55, v56 in pairs(v54) do
        v55.Parent = v56
    end
end

function t3.Path(p23, p24) -- line: 337
    -- upvalues: t3 (copy)
    local v57 = t3.Get(p24)

    for _, v58 in ipairs(p23) do
        if not v57 then
            return nil
        end

        v57 = v57:FindFirstChild(v58)
    end

    return v57
end

function t3.Interactable(p25, p26) -- line: 348
    -- upvalues: t3 (copy)
    if p25 then
        return t3.Path({ "Interactable", p25 }, p26)
    end

    return t3.Path({ "Interactable" }, p26)
end

function t3.Reference(p27, p28) -- line: 355
    -- upvalues: t3 (copy)
    local v59 = t3.Interactable(p27, p28)
    local Reference = v59 and v59:FindFirstChild("Reference")

    return if Reference and Reference:IsA("ObjectValue") then Reference.Value else nil
end

setmetatable(t3, {
    __call = function(_, p30, p31) -- __call | line: 365
        -- upvalues: t3 (copy)
        return t3.Path(p30, p31)
    end
})

return t3
