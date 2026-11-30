-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

t1.__index = t1

local band, bor, bxor, lshift = bit32.band, bit32.bor, bit32.bxor, bit32.lshift
local rshift = bit32.rshift

local function mul32(p1, p2) -- line: 7
    -- upvalues: band (copy), lshift (copy), rshift (copy)
    local v1 = band(p1, 65535)
    local v2 = rshift(p1, 16)

    return (band(v1 * p2 + lshift(band(v2 * p2, 65535), 16), 4294967295))
end

local function fnv1a(p3, p4) -- line: 14
    -- upvalues: band (copy), bxor (copy), lshift (copy), rshift (copy)
    local v7 = bxor(2166136261, p4)

    for i = 1, #p3 do
        local v8 = bxor(v7, string.byte(p3, i))
        local v9 = band(v8, 65535)
        local v10 = rshift(v8, 16)

        v7 = band(v9 * 16777619 + lshift(band(v10 * 16777619, 65535), 16), 4294967295)
    end

    return v7
end

function t1.forCapacity(p5, p6) -- line: 22
    -- upvalues: t1 (copy)
    local v16 = math.ceil(-(p5 * math.log(p6)) / 0.4804530139182014)

    return (setmetatable({
        m = v16,
        k = math.max(1, (math.round(v16 / p5 * 0.6931471805599453))),
        bits = buffer.create((math.ceil(v16 / 8)))
    }, t1))
end

function t1._indices(_, p8) -- line: 28
    -- upvalues: band (copy), bxor (copy), lshift (copy), rshift (copy)
    local v20 = string.pack("<I8", p8)
    local n1 = 2166136261

    for i = 1, #v20 do
        local v22 = bxor(n1, string.byte(v20, i))
        local v23 = band(v22, 65535)
        local v24 = rshift(v22, 16)

        n1 = band(v23 * 16777619 + lshift(band(v24 * 16777619, 65535), 16), 4294967295)
    end

    local n2 = 522970236

    for i = 1, #v20 do
        local v30 = bxor(n2, string.byte(v20, i))
        local v31 = band(v30, 65535)
        local v32 = rshift(v30, 16)

        n2 = band(v31 * 16777619 + lshift(band(v32 * 16777619, 65535), 16), 4294967295)
    end

    if n2 == 0 then
        n2 = 1
    end

    return n1, n2
end

function t1._bit(p9, p10, p11) -- line: 36
    -- upvalues: band (copy), bor (copy), lshift (copy), rshift (copy)
    local v37 = rshift(p10, 3)
    local v39 = lshift(1, (band(p10, 7)))
    local v40 = buffer.readu8(p9.bits, v37)

    if p11 then
        buffer.writeu8(p9.bits, v37, (bor(v40, v39)))
    end

    return band(v40, v39) ~= 0
end

function t1.Add(p12, p13) -- line: 45
    local v42, v43 = p12:_indices(p13)

    for i = 0, p12.k - 1 do
        p12:_bit((v42 + i * v43) % p12.m, true)
    end
end

function t1.Test(p14, p15) -- line: 52
    local v44, v45 = p14:_indices(p15)

    for i = 0, p14.k - 1 do
        if not p14:_bit((v44 + i * v45) % p14.m) then
            return false
        end
    end

    return true
end

local function fromHex(p16) -- line: 62
    local v46 = #p16 // 2
    local v47 = buffer.create(v46)

    for i = 0, v46 - 1 do
        buffer.writeu8(v47, i, (tonumber(string.sub(p16, i * 2 + 1, i * 2 + 2), 16)))
    end

    return v47
end

local t3 = {}
local t4 = {}

for i = 1, 64 do
    t3[i - 1] = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", i, i)
    t4[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", i)] = i - 1
end

local function toBase64(p17) -- line: 80
    -- upvalues: band (copy), rshift (copy), t3 (copy)
    local v50 = buffer.len(p17)
    local v52 = table.create((math.ceil(v50 / 3)))

    for i = 0, v50 - 1, 3 do
        local v53 = i + 1 < v50
        local v54 = i + 2 < v50
        local v59 = buffer.readu8(p17, i) * 65536 + (if v53 then buffer.readu8(p17, i + 1) else 0) * 256 + (if v54 then buffer.readu8(p17, i + 2) else 0)

        table.insert(v52, t3[rshift(v59, 18)] .. t3[band(rshift(v59, 12), 63)] .. (if v53 then t3[band(rshift(v59, 6), 63)] else "=") .. (if v54 then t3[band(v59, 63)] else "="))
    end

    return table.concat(v52)
end

local function fromBase64(p18) -- line: 96
    -- upvalues: band (copy), rshift (copy), t4 (copy)
    local v66 = if string.sub(p18, -2) == "==" then 2 elseif string.sub(p18, -1) == "=" then 1 else 0
    local v67 = #p18 // 4 * 3 - v66
    local v68 = buffer.create(v67)
    local n3 = 0

    for i = 1, #p18, 4 do
        local v73 = (((0 * 64 + (t4[string.byte(p18, i + 0)] or 0)) * 64 + (t4[string.byte(p18, i + 1)] or 0)) * 64 + (t4[string.byte(p18, i + 2)] or 0)) * 64 + (t4[string.byte(p18, i + 3)] or 0)

        if n3 < v67 then
            buffer.writeu8(v68, n3, (band(rshift(v73, 16), 255)))
            n3 += 1
        end

        if n3 < v67 then
            buffer.writeu8(v68, n3, (band(rshift(v73, 8), 255)))
            n3 += 1
        end

        if n3 < v67 then
            buffer.writeu8(v68, n3, (band(rshift(v73, 0), 255)))
            n3 += 1
        end
    end

    return v68
end

function t1.Serialize(p19) -- line: 116
    -- upvalues: toBase64 (copy)
    return {
        enc = "b64",
        m = p19.m,
        k = p19.k,
        data = toBase64(p19.bits)
    }
end

function t1.Deserialize(p20) -- line: 121
    -- upvalues: t1 (copy), fromHex (copy), fromBase64 (copy)
    local v80 = if p20.enc == "b64" then fromBase64(p20.data) else fromHex(p20.data)

    return (setmetatable({
        m = p20.m,
        k = p20.k,
        bits = v80
    }, t1))
end

return t1
