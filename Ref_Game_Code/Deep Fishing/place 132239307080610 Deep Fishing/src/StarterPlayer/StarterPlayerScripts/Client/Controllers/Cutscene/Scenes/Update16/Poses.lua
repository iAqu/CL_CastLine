-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}
local t2 = {
    Root = { 0, 0, 0, 0, 0, 0 },
    LeftHip = { 0, 0, 0 },
    LeftKnee = { 0, 0, 0 },
    LeftAnkle = { 0, 0, 0 },
    RightHip = { 0, 0, 0 },
    RightKnee = { 0, 0, 0 },
    RightAnkle = { 0, 0, 0 }
}

local function standing(p1) -- line: 4
    -- upvalues: t2 (copy)
    local v1 = table.clone(t2)

    for v2, v3 in pairs(p1) do
        v1[v2] = v3
    end

    return v1
end

t1.Standing = t2

local t3 = {
    Waist = { 0, 0, 0 },
    Neck = { 0, 0, 0 },
    LeftShoulder = { 0, 0, 0 },
    RightShoulder = { 0, 0, 0 },
    LeftElbow = { 0, 0, 0 },
    RightElbow = { 0, 0, 0 },
    LeftWrist = { 0, 0, 0 },
    RightWrist = { 0, 0, 0 }
}
local v4 = table.clone(t2)

for v5, v6 in pairs(t3) do
    v4[v5] = v6
end

t1.Neutral = v4

local t4 = {
    RightShoulder = { 62, 0, 6 },
    RightElbow = { 34, 0, 0 },
    Waist = { 4, 0, 0 },
    Neck = { 4, 0, 0 }
}
local v7 = table.clone(t2)

for v8, v9 in pairs(t4) do
    v7[v8] = v9
end

t1.RodReady = v7

local t5 = {
    RightShoulder = { 96, 0, -4 },
    RightElbow = { 8, 0, 0 },
    LeftShoulder = { 20, 0, -12 },
    Waist = { 8, 0, 0 },
    Neck = { -6, 0, 0 }
}
local v10 = table.clone(t2)

for v11, v12 in pairs(t5) do
    v10[v11] = v12
end

t1.Offer = v10

local t6 = {
    Root = { -4, 0, 0, 0, 0.25, 0 },
    RightShoulder = { 168, 0, 14 },
    LeftShoulder = { 164, 0, -18 },
    RightElbow = { 12, 0, 0 },
    LeftElbow = { 18, 0, 0 },
    Waist = { -8, 0, 0 },
    Neck = { -16, 0, 0 }
}
local v13 = table.clone(t2)

for v14, v15 in pairs(t6) do
    v13[v14] = v15
end

t1.Cheer = v13

local t7 = {
    Root = { -3, 0, 0, 0, 0.1, 0 },
    RightShoulder = { 150, 0, 10 },
    RightElbow = { 70, 0, 0 },
    LeftShoulder = { 30, 0, -24 },
    LeftElbow = { 70, 0, 0 },
    Waist = { -6, 0, 0 },
    Neck = { -12, 0, 0 }
}
local v16 = table.clone(t2)

for v17, v18 in pairs(t7) do
    v16[v17] = v18
end

t1.FistPump = v16

local t8 = {
    LeftShoulder = { 50, 0, 42 },
    RightShoulder = { 50, 0, -42 },
    LeftElbow = { 110, 0, 0 },
    RightElbow = { 110, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { 6, 0, 0 },
    LeftKnee = { -8, 0, 0 },
    RightKnee = { -8, 0, 0 },
    LeftHip = { 6, 0, 0 },
    RightHip = { 6, 0, 0 }
}
local v19 = table.clone(t2)

for v20, v21 in pairs(t8) do
    v19[v20] = v21
end

t1.Shiver = v19

local t9 = {
    LeftShoulder = { 70, 0, 24 },
    RightShoulder = { 70, 0, -24 },
    LeftElbow = { 120, 0, 0 },
    RightElbow = { 120, 0, 0 },
    Waist = { -4, 0, 0 },
    Neck = { -10, 0, 8 }
}
local v22 = table.clone(t2)

for v23, v24 in pairs(t9) do
    v22[v23] = v24
end

t1.Delight = v22

local t10 = {
    LeftShoulder = { 56, 0, 10 },
    RightShoulder = { 56, 0, -10 },
    LeftElbow = { 60, 0, 0 },
    RightElbow = { 60, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { 30, 0, 0 }
}
local v25 = table.clone(t2)

for v26, v27 in pairs(t10) do
    v25[v26] = v27
end

t1.LookHands = v25

local t11 = {
    LeftShoulder = { 24, 0, -46 },
    RightShoulder = { 24, 0, 46 },
    LeftElbow = { 96, 0, 0 },
    RightElbow = { 96, 0, 0 },
    LeftWrist = { -30, 0, 0 },
    RightWrist = { -30, 0, 0 },
    Neck = { 0, 0, 12 },
    Waist = { -2, 0, 0 }
}
local v28 = table.clone(t2)

for v29, v30 in pairs(t11) do
    v28[v29] = v30
end

t1.Shrug = v28

local t12 = {
    Root = { -4, 0, 0, 0, 0, 0 },
    LeftShoulder = { 18, 0, -38 },
    RightShoulder = { 18, 0, 38 },
    LeftElbow = { 100, 0, 0 },
    RightElbow = { 100, 0, 0 },
    Waist = { -10, 0, 0 },
    Neck = { -10, 0, 0 }
}
local v31 = table.clone(t2)

for v32, v33 in pairs(t12) do
    v31[v32] = v33
end

t1.Proud = v31

local t13 = {
    LeftShoulder = { 84, 0, -52 },
    LeftElbow = { 8, 0, 0 },
    LeftWrist = { -50, 0, 0 },
    RightShoulder = { 30, 0, 12 },
    RightElbow = { 40, 0, 0 },
    Waist = { -4, 0, 0 },
    Neck = { -4, 0, 0 }
}
local v34 = table.clone(t2)

for v35, v36 in pairs(t13) do
    v34[v35] = v36
end

t1.Halt = v34

local t14 = {
    Root = { 4, 0, 0, 0, -0.35, 0 },
    LeftHip = { 24, 0, -8 },
    RightHip = { -14, 0, 8 },
    LeftKnee = { -40, 0, 0 },
    RightKnee = { -30, 0, 0 },
    LeftAnkle = { 14, 0, 0 },
    RightAnkle = { 40, 0, 0 },
    RightShoulder = { 110, 0, 6 },
    RightElbow = { 30, 0, 0 },
    LeftShoulder = { 96, 0, -14 },
    LeftElbow = { 40, 0, 0 },
    Waist = { 10, 0, 0 },
    Neck = { -8, 0, 0 }
}
local v37 = table.clone(t2)

for v38, v39 in pairs(t14) do
    v37[v38] = v39
end

t1.Brace = v37

local t15 = {
    Root = { -8, 14, 0, 0, -0.1, 0 },
    RightShoulder = { 176, 0, 20 },
    RightElbow = { 60, 0, 0 },
    LeftShoulder = { 50, 0, -30 },
    LeftElbow = { 30, 0, 0 },
    Waist = { -14, 18, 0 },
    Neck = { -6, -14, 0 },
    LeftHip = { 10, 0, 0 },
    LeftKnee = { -14, 0, 0 },
    RightHip = { -10, 0, 0 },
    RightKnee = { -8, 0, 0 }
}
local v40 = table.clone(t2)

for v41, v42 in pairs(t15) do
    v40[v41] = v42
end

t1.WindUp = v40

local t16 = {
    Root = { 10, -8, 0, 0, -0.15, 0 },
    RightShoulder = { 58, 0, 2 },
    RightElbow = { 4, 0, 0 },
    RightWrist = { -20, 0, 0 },
    LeftShoulder = { -20, 0, -24 },
    LeftElbow = { 30, 0, 0 },
    Waist = { 16, -12, 0 },
    Neck = { -10, 8, 0 },
    LeftHip = { 26, 0, 0 },
    LeftKnee = { -30, 0, 0 },
    LeftAnkle = { 6, 0, 0 },
    RightHip = { -16, 0, 0 },
    RightKnee = { -10, 0, 0 },
    RightAnkle = { 24, 0, 0 }
}
local v43 = table.clone(t2)

for v44, v45 in pairs(t16) do
    v43[v44] = v45
end

t1.Throw = v43

local t17 = {
    RightShoulder = { 70, 0, 6 },
    RightElbow = { 24, 0, 0 },
    LeftShoulder = { 16, 0, -8 },
    Waist = { 4, 0, 0 },
    Neck = { 2, 0, 0 }
}
local v46 = table.clone(t2)

for v47, v48 in pairs(t17) do
    v46[v47] = v48
end

t1.HoldLine = v46

local t18 = {
    Root = { 6, 0, 0, 0, -0.08, 0 },
    LeftShoulder = { 4, 0, 6 },
    RightShoulder = { 30, 0, 4 },
    RightElbow = { 10, 0, 0 },
    LeftElbow = { 4, 0, 0 },
    Waist = { 14, 0, 0 },
    Neck = { 22, 0, 0 }
}
local v49 = table.clone(t2)

for v50, v51 in pairs(t18) do
    v49[v50] = v51
end

t1.Slump = v49

local t19 = {
    Root = { -4, 0, 0, 0, 0, 0 },
    Waist = { -10, 0, 0 },
    Neck = { -34, 0, 0 },
    LeftShoulder = { 8, 0, -14 },
    RightShoulder = { 8, 0, 14 }
}
local v52 = table.clone(t2)

for v53, v54 in pairs(t19) do
    v52[v53] = v54
end

t1.LookUp = v52

local t20 = {
    Root = { -10, 0, 0, 0, -0.1, 0.5 },
    LeftShoulder = { 60, 0, -50 },
    RightShoulder = { 60, 0, 50 },
    LeftElbow = { 70, 0, 0 },
    RightElbow = { 70, 0, 0 },
    Waist = { -14, 0, 0 },
    Neck = { -18, 0, 0 },
    LeftHip = { 20, 0, 0 },
    LeftKnee = { -24, 0, 0 },
    RightHip = { -22, 0, 0 },
    RightKnee = { -10, 0, 0 }
}
local v55 = table.clone(t2)

for v56, v57 in pairs(t20) do
    v55[v56] = v57
end

t1.Recoil = v55

local t21 = {
    RightShoulder = { 92, 0, -10 },
    RightElbow = { 4, 0, 0 },
    LeftShoulder = { 14, 0, -12 },
    Waist = { 0, -8, 0 },
    Neck = { -4, 0, 0 }
}
local v58 = table.clone(t2)

for v59, v60 in pairs(t21) do
    v58[v59] = v60
end

t1.Point = v58

local t22 = {
    RightShoulder = { 150, 0, 8 },
    RightElbow = { 20, 0, 0 },
    LeftShoulder = { 40, 0, -16 },
    Waist = { -8, 0, 0 },
    Neck = { -14, 0, 0 }
}
local v61 = table.clone(t2)

for v62, v63 in pairs(t22) do
    v61[v62] = v63
end

t1.Feed = v61

local t23 = {
    Root = { 4, 0, 0, 0, -0.05, 0 },
    LeftShoulder = { 14, 0, -34 },
    RightShoulder = { 14, 0, 34 },
    LeftElbow = { 26, 0, 0 },
    RightElbow = { 26, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { 16, 0, 0 }
}
local v64 = table.clone(t2)

for v65, v66 in pairs(t23) do
    v64[v65] = v66
end

t1.Drenched = v64

local t24 = {
    RightShoulder = { 150, 0, -14 },
    RightElbow = { 120, 0, 0 },
    Waist = { -4, 0, 0 },
    Neck = { -6, 0, 0 }
}
local v67 = table.clone(t2)

for v68, v69 in pairs(t24) do
    v67[v68] = v69
end

t1.Salute = v67

local t25 = {
    Root = { 6, 0, 0, 0, 0, 0 },
    LeftShoulder = { 50, 0, -55 },
    LeftElbow = { 25, 0, 0 },
    RightShoulder = { 50, 0, 55 },
    RightElbow = { 25, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { -10, 0, 0 }
}
local v70 = table.clone(t2)

for v71, v72 in pairs(t25) do
    v70[v71] = v72
end

t1.Shout = v70

local t26 = {
    Root = { -6, 0, 0, 0, 0.1, 0 },
    RightShoulder = { 172, 0, 8 },
    RightElbow = { 6, 0, 0 },
    LeftShoulder = { 30, 0, -40 },
    LeftElbow = { 80, 0, 0 },
    Waist = { -10, 0, 0 },
    Neck = { -14, 0, 0 }
}
local v73 = table.clone(t2)

for v74, v75 in pairs(t26) do
    v73[v74] = v75
end

t1.Rally = v73

local t27 = {
    RightShoulder = { 160, 0, -18 },
    RightElbow = { 110, 0, 0 },
    Neck = { -24, 0, 0 },
    Waist = { -4, 0, 0 }
}
local v76 = table.clone(t2)

for v77, v78 in pairs(t27) do
    v76[v77] = v78
end

t1.HatLook = v76

local t28 = {
    Root = { -4, 0, 0, 0, 0, 0 },
    LeftShoulder = { 30, 0, -60 },
    RightShoulder = { 30, 0, 60 },
    LeftElbow = { 30, 0, 0 },
    RightElbow = { 30, 0, 0 },
    Waist = { -6, 0, 0 },
    Neck = { 24, 0, 0 }
}
local v79 = table.clone(t2)

for v80, v81 in pairs(t28) do
    v79[v80] = v81
end

t1.Giant = v79
t1.Sit = {
    Root = { 0, 0, 0, 0, -1.55, 0 },
    LeftHip = { 88, 0, -6 },
    RightHip = { 88, 0, 6 },
    LeftKnee = { -84, 0, 0 },
    RightKnee = { -84, 0, 0 },
    LeftAnkle = { 0, 0, 0 },
    RightAnkle = { 0, 0, 0 },
    RightShoulder = { 64, 0, 4 },
    RightElbow = { 30, 0, 0 },
    LeftShoulder = { 20, 0, -10 },
    LeftElbow = { 30, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { 6, 0, 0 }
}
t1.SitFlick = {
    Root = { 0, 0, 0, 0, -1.55, 0 },
    LeftHip = { 88, 0, -6 },
    RightHip = { 88, 0, 6 },
    LeftKnee = { -84, 0, 0 },
    RightKnee = { -84, 0, 0 },
    RightShoulder = { 96, 0, 4 },
    RightElbow = { 6, 0, 0 },
    RightWrist = { -24, 0, 0 },
    LeftShoulder = { 20, 0, -10 },
    LeftElbow = { 30, 0, 0 },
    Waist = { 12, 0, 0 },
    Neck = { 0, 0, 0 }
}
t1.SitStare = {
    Root = { -4, 0, 0, 0, -1.55, 0 },
    LeftHip = { 88, 0, -6 },
    RightHip = { 88, 0, 6 },
    LeftKnee = { -84, 0, 0 },
    RightKnee = { -84, 0, 0 },
    RightShoulder = { 40, 0, 4 },
    RightElbow = { 20, 0, 0 },
    LeftShoulder = { -20, 0, -16 },
    LeftElbow = { 10, 0, 0 },
    Waist = { -8, 0, 0 },
    Neck = { -6, 0, 0 }
}

local t29 = {
    Root = { 6, 0, 0, 0, -0.2, 0 },
    LeftShoulder = { 80, 0, 26 },
    RightShoulder = { 80, 0, -26 },
    LeftElbow = { 46, 0, 0 },
    RightElbow = { 46, 0, 0 },
    Waist = { 16, 0, 0 },
    Neck = { -10, 0, 0 },
    LeftKnee = { -10, 0, 0 },
    RightKnee = { -10, 0, 0 },
    LeftHip = { 8, 0, 0 },
    RightHip = { 8, 0, 0 }
}
local v82 = table.clone(t2)

for v83, v84 in pairs(t29) do
    v82[v83] = v84
end

t1.Hug = v82

local t30 = {
    Root = { -4, 0, 0, 0, 0, 0 },
    RightShoulder = { 118, 0, -6 },
    RightElbow = { 30, 0, 0 },
    LeftShoulder = { 30, 0, -30 },
    LeftElbow = { 60, 0, 0 },
    Waist = { -6, 0, 0 },
    Neck = { -8, 0, 0 }
}
local v85 = table.clone(t2)

for v86, v87 in pairs(t30) do
    v85[v86] = v87
end

t1.PanUp = v85

local t31 = {
    RightShoulder = { 84, 0, -8 },
    RightElbow = { 10, 0, 0 },
    LeftShoulder = { 16, 0, -12 },
    LeftElbow = { 20, 0, 0 },
    Waist = { 10, 0, 0 },
    Neck = { 6, 0, 0 }
}
local v88 = table.clone(t2)

for v89, v90 in pairs(t31) do
    v88[v89] = v90
end

t1.PanOut = v88

local t32 = {
    Root = { -2, 0, 0, 0, 0.05, 0 },
    RightShoulder = { 70, 0, -8 },
    RightElbow = { 34, 0, 0 },
    LeftShoulder = { 20, 0, -14 },
    LeftElbow = { 40, 0, 0 },
    Waist = { 8, 0, 0 },
    Neck = { 18, 0, 0 }
}
local v91 = table.clone(t2)

for v92, v93 in pairs(t32) do
    v91[v92] = v93
end

t1.PanFlip = v91

local t33 = {
    RightShoulder = { 100, 0, -10 },
    RightElbow = { 70, 0, 0 },
    LeftShoulder = { 20, 0, -30 },
    LeftElbow = { 90, 0, 0 },
    Waist = { -8, 0, 0 },
    Neck = { -18, 0, 10 }
}
local v94 = table.clone(t2)

for v95, v96 in pairs(t33) do
    v94[v95] = v96
end

t1.Sniff = v94

local t34 = {
    Root = { 4, 0, 0, 0, 0, 0 },
    LeftShoulder = { 10, 0, -30 },
    RightShoulder = { 10, 0, 30 },
    LeftElbow = { 70, 0, 0 },
    RightElbow = { 70, 0, 0 },
    Waist = { 12, 0, 0 },
    Neck = { -6, 0, 0 }
}
local v97 = table.clone(t2)

for v98, v99 in pairs(t34) do
    v97[v98] = v99
end

t1.Glare = v97
t1.SitSleep = {
    Root = { 0, 0, 0, 0, -1.55, 0 },
    LeftHip = { 88, 0, -6 },
    RightHip = { 88, 0, 6 },
    LeftKnee = { -84, 0, 0 },
    RightKnee = { -84, 0, 0 },
    LeftAnkle = { 0, 0, 0 },
    RightAnkle = { 0, 0, 0 },
    RightShoulder = { 30, 0, 10 },
    RightElbow = { 50, 0, 0 },
    LeftShoulder = { 30, 0, -10 },
    LeftElbow = { 50, 0, 0 },
    Waist = { 18, 0, 0 },
    Neck = { 34, 0, 8 }
}

local t35 = {
    Root = { -2, 0, 0, 0, 0, 0 },
    RightShoulder = { 128, 0, -10 },
    RightElbow = { 34, 0, 0 },
    LeftShoulder = { 30, 0, -20 },
    LeftElbow = { 70, 0, 0 },
    Waist = { -4, 0, 0 },
    Neck = { -6, 0, 0 }
}
local v100 = table.clone(t2)

for v101, v102 in pairs(t35) do
    v100[v101] = v102
end

t1.Lantern = v100

return t1
