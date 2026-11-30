-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

t1.__index = t1

function t1.new(p1) -- line: 6
    -- upvalues: t1 (copy)
    return (setmetatable({
        _voxelSize = p1 or 50,
        _voxels = {}
    }, t1))
end

function t1._debugDrawVoxel(p2, p3) -- line: 13
    local Part = Instance.new("Part")

    Part.Name = tostring(p3)
    Part.Anchored = true
    Part.CanCollide = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1) * p2._voxelSize
    Part.Position = p3 * p2._voxelSize + Vector3.new(1, 1, 1) * (p2._voxelSize / 2)
    Part.Parent = workspace

    local SelectionBox = Instance.new("SelectionBox")

    SelectionBox.Color3 = Color3.new(0, 0, 1)
    SelectionBox.Adornee = Part
    SelectionBox.Parent = Part
    task.delay(0.03333333333333333, Part.Destroy, Part)
end

function t1.AddObject(p4, p5, p6) -- line: 31
    local ClassName = p6.ClassName
    local _voxelSize = p4._voxelSize
    local v7 = Vector3.new(math.floor(p5.X / _voxelSize), math.floor(p5.Y / _voxelSize), (math.floor(p5.Z / _voxelSize)))
    local v8 = p4._voxels[v7]

    if v8 ~= nil then
        if v8[ClassName] ~= nil then
            table.insert(v8[ClassName], p6)
        else
            v8[ClassName] = { p6 }
        end
    else
        p4._voxels[v7] = {
            [ClassName] = { p6 }
        }
    end

    return v7
end

function t1.RemoveObject(p7, p8, p9) -- line: 56
    local v10 = p7._voxels[p8]

    if v10 ~= nil then
        local ClassName = p9.ClassName

        if v10[ClassName] ~= nil then
            local v11 = v10[ClassName]

            for v12, v13 in v11 do
                if v13 == p9 then
                    local v14 = #v11

                    v11[v12] = v11[v14]
                    v11[v14] = nil
                    break
                end
            end

            if #v11 == 0 then
                v10[ClassName] = nil

                if next(v10) == nil then
                    p7._voxels[p8] = nil
                end
            end
        end
    end
end

function t1.GetVoxel(p10, p11) -- line: 90
    return p10._voxels[p11]
end

function t1.ForEachObjectInRegion(p12, p13, p14, p15) -- line: 94
    local _voxelSize = p12._voxelSize
    local v15 = math.min(p14.X, p13.X)
    local v16 = math.min(p14.Y, p13.Y)
    local v17 = math.min(p14.Z, p13.Z)
    local v18 = math.max(p14.X, p13.X)
    local v19 = math.max(p14.Y, p13.Y)
    local v20 = math.max(p14.Z, p13.Z)

    for i = math.floor(v15 / _voxelSize), math.floor(v18 / _voxelSize) do
        for j = math.floor(v17 / _voxelSize), math.floor(v20 / _voxelSize) do
            for k = math.floor(v16 / _voxelSize), math.floor(v19 / _voxelSize) do
                local v30 = p12._voxels[Vector3.new(i, k, j)]

                if v30 then
                    for v31, v32 in v30 do
                        for _, v33 in v32 do
                            p15(v31, v33)
                        end
                    end
                end
            end
        end
    end
end

function t1.ForEachObjectInView(p16, p17, p18, p19) -- line: 117
    local _voxelSize = p16._voxelSize
    local _CFrame = p17.CFrame
    local CFramePosition, RightVector, UpVector = _CFrame.Position, _CFrame.RightVector, _CFrame.UpVector
    local v34 = p18 / 2
    local v37 = math.tan((math.rad((p17.FieldOfView + 5) / 2))) * p18
    local v38 = v37 * (p17.ViewportSize.X / p17.ViewportSize.Y)
    local v39 = _CFrame * CFrame.new(0, 0, -p18)
    local v41 = v39 * Vector3.new(-v38, v37, 0)
    local v42 = v39 * Vector3.new(v38, v37, 0)
    local v45 = v39 * Vector3.new(-v38, -v37, 0)
    local v47 = v39 * Vector3.new(v38, -v37, 0)
    local v48 = (_CFrame * CFrame.new(0, 0, -v34)):Inverse()
    local Unit = UpVector:Cross(v47 - CFramePosition).Unit
    local Unit2 = UpVector:Cross(v45 - CFramePosition).Unit
    local Unit3 = RightVector:Cross(CFramePosition - v42).Unit
    local Unit4 = RightVector:Cross(CFramePosition - v47).Unit
    local v49 = CFramePosition:Min(v41):Min(v42):Min(v45):Min(v47)
    local v50 = CFramePosition:Max(v41):Max(v42):Max(v45):Max(v47)
    local v57 = Vector3.new(math.floor(v49.X / _voxelSize), math.floor(v49.Y / _voxelSize), (math.floor(v49.Z / _voxelSize)))
    local v64 = Vector3.new(math.floor(v50.X / _voxelSize), math.floor(v50.Y / _voxelSize), (math.floor(v50.Z / _voxelSize)))

    local function isPointInView(p20) -- line: 155
        -- upvalues: CFramePosition (copy), v34 (copy), v37 (copy), v38 (copy), v48 (copy), Unit (copy), Unit2 (copy), Unit3 (copy), Unit4 (copy)
        local v65 = v48 * p20

        if v65.X > v38
            or v65.X < -v38
            or v65.Y > v37
            or v65.Y < -v37
            or v65.Z > v34
            or v65.Z < -v34 then
            return false
        end

        local v66 = p20 - CFramePosition

        return not (Unit:Dot(v66) < 0) and not (Unit2:Dot(v66) > 0) and not (Unit3:Dot(v66) < 0) and not (Unit4:Dot(v66) > 0)
    end

    for i = v57.X, v64.X do
        local v67 = i * _voxelSize
        local v68 = v67 + _voxelSize
        local v69 = math.clamp(v39.X, v67, v68)

        for j = v57.Y, v64.Y do
            local v70 = j * _voxelSize
            local v71 = v70 + _voxelSize
            local v72 = math.clamp(v39.Y, v70, v71)

            for k = v57.Z, v64.Z do
                local v73 = k * _voxelSize
                local v74 = v73 + _voxelSize

                if isPointInView((Vector3.new(v69, v72, (math.clamp(v39.Z, v73, v74))))) then
                    local v76 = v57.Z - 1
                    local v77 = v64.Z
                    local v78 = k

                    while v78 <= v77 do
                        local v80 = math.floor((v78 + v77) / 2)

                        if isPointInView((Vector3.new(v69, v72, (math.clamp(v39.Z, v80 * _voxelSize, v80 * _voxelSize + _voxelSize))))) then
                            v76 = v80
                            v78 = v80 + 1
                        else
                            v77 = v80 - 1
                        end
                    end

                    for n = k, v76 do
                        local v84 = p16._voxels[Vector3.new(i, j, n)]

                        if v84 then
                            for v85, v86 in v84 do
                                for _, v87 in v86 do
                                    p19(v85, v87)
                                end
                            end
                        end
                    end

                    break
                end
            end
        end
    end
end

function t1.ClearAll(p21) -- line: 238
    p21._voxels = {}
end

return t1
