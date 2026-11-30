-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("RunService")

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

for _, child in ReplicatedStorage.Prefabs.UI.PlayerGui:GetChildren() do
    if not PlayerGui:FindFirstChild(child.Name) then
        child.Parent = PlayerGui
    end
end

local SafeRequire = require(ReplicatedStorage.Shared.Utils.Common.SafeRequire)

local function tagged(p1, p2, ...) -- line: 21
    debug.setmemorycategory(p1)
    p2(...)
end

debug.setmemorycategory("Boot.Client")

local t1 = {
    Prefabs = ReplicatedStorage:WaitForChild("Prefabs"),
    Controllers = {},
    LoadChildren = function(p3, p4, p5) -- LoadChildren | line: 32
        local t2 = {}

        for _, child in p4:GetChildren() do
            if child:IsA("ModuleScript") then
                local v1 = require(child)
                local v2 = child.Name:gsub(p5 or "", "")

                t2[v2] = v1
                p3[v2] = v1
                setmetatable(v1, {
                    __index = p3
                })
            end
        end

        for _, v3 in t2 do
            if rawget(v3, "Init") then
                task.spawn(v3.Init, v3)
            end
        end

        return t2
    end,
    InitSubModules = function(p6) -- InitSubModules | line: 52
        for _, v4 in p6.SubModules do
            if rawget(v4, "Init") then
                task.spawn(v4.Init, v4)
            end
        end
    end
}

local function loadSubModules(p7, p8) -- line: 60
    -- upvalues: SafeRequire (copy), loadSubModules (copy)
    local t4 = {}

    for _, v5 in rawget(p7, "SubModules") do
        if v5:IsA("ModuleScript") then
            local v6 = SafeRequire(v5)

            if v6 ~= nil then
                if type(v6) == "table" then
                    if rawget(p7, v5.Name) ~= nil then
                        warn(string.format("[Client] %s.%s collides with an existing field", p8, v5.Name))
                    else
                        setmetatable(v6, {
                            __index = p7
                        })
                        p7[v5.Name] = v6
                        table.insert(t4, v6)

                        if rawget(v6, "SubModules") then
                            loadSubModules(v6, p8 .. "." .. v5.Name)
                        end
                    end
                else
                    warn(string.format("[Client] %s.%s did not return a table", p8, v5.Name))
                end
            end
        end
    end

    p7.SubModules = t4
end

local t6 = {}

local function v7(p9, p10) -- line: 89
    -- upvalues: t6 (copy)
    if not t6[p9] then
        t6[p9] = true

        if type(p10) == "table" and rawget(p10, "Init") then
            p10:Init()
        end
    end
end

for v8, v9 in pairs(require(ReplicatedStorage.Shared)) do
    if type(v9) == "table" then
        setmetatable(v9, {
            __index = t1
        })
    end

    t1[v8] = v9
end

for _, child in pairs(script.Controllers:GetChildren()) do
    if child:IsA("ModuleScript") then
        local v10 = SafeRequire(child)

        if v10 then
            setmetatable(v10, {
                __index = t1
            })
            t1.Controllers[child.Name] = v10
        end
    end
end

for _, v11 in {
        t1.Services,
        t1.Classes
    } do
    for _, v12 in v11 do
        setmetatable(v12, {
            __index = t1
        })
    end
end

local Content = t1.Content

if not t6.Content then
    t6.Content = true

    if type(Content) == "table" and rawget(Content, "Init") then
        Content:Init()
    end
end

local Events = t1.Events

if not t6.Events then
    t6.Events = true

    if type(Events) == "table" and rawget(Events, "Init") then
        Events:Init()
    end
end

t1.PlayerData.Client:Connect()

local v13 = t1.Events.Client("Load"):Invoke(90)

if v13 then
    t1.PlayerData:Load(v13)

    for v14, v15 in t1.Controllers do
        if rawget(v15, "SubModules") then
            loadSubModules(v15, v14)
        end
    end

    for v16, v17 in pairs(t1.Services) do
        if rawget(v17, "Init") then
            debug.setmemorycategory("Svc." .. v16)

            if not t6[v16] then
                t6[v16] = true

                if type(v17) == "table" and rawget(v17, "Init") then
                    v17:Init()
                end
            end
        end

        if rawget(v17, "Client") then
            debug.setmemorycategory("Svc." .. v16)
            v17:Client()
        end
    end

    debug.setmemorycategory("Boot.Client")

    for v18, v19 in pairs(t1) do
        if typeof(v19) == "table" and rawget(v19, "Init") then
            task.spawn(tagged, "Shared." .. v18, v7, v18, v19)
        end
    end

    for v20, v21 in t1.Controllers do
        if rawget(v21, "Init") then
            task.spawn(tagged, "Ctrl." .. v20, v21.Init, v21)
        end
    end

    for _, child in pairs(script:GetChildren()) do
        if child:IsA("LocalScript") and not child:HasTag("Disabled") then
            child.Enabled = true
        end
    end

    workspace:SetAttribute("ClientLoaded", true)
else
    warn("[Client] no profile data returned -- aborting boot rather than running on an empty save")

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "DataLoadFailed"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 1E+06

    local Frame = Instance.new("Frame")

    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 0.15
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui

    local TextLabel = Instance.new("TextLabel")

    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(0.8, 0.3)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.GothamMedium
    TextLabel.Text = "Couldn't load your data.\nPlease rejoin."
    TextLabel.Parent = Frame
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end
