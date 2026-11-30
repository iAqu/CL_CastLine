-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    MaxLength = 64
}

local function normalize(p1) -- line: 5
    return (string.lower(p1):gsub("[^%w]", ""))
end

t1.Feedback = {
    Redeemed = {
        Success = true,
        Button = "Redeemed!"
    },
    Invalid = {
        Text = "That code doesn't exist",
        Button = "Invalid"
    },
    Expired = {
        Text = "That code has expired",
        Button = "Expired"
    },
    AlreadyRedeemed = {
        Text = "Code already redeemed",
        Button = "Used"
    },
    Cooldown = {
        Text = "Slow down, then try again",
        Button = "Wait"
    },
    SoldOut = {
        Text = "That code is sold out",
        Button = "Sold Out"
    },
    Unavailable = {
        Text = "Codes are unavailable, try again soon",
        Button = "Retry"
    },
    SecretWrong = {
        Text = "Wrong digits! Check the 4 signs on the island",
        Button = "Wrong"
    }
}

function t1.StockText(p2, p3) -- line: 31
    if type(p2) ~= "number" or type(p3) ~= "number" then
        return ""
    end

    return string.format("(%d/%d left)", p2, p3)
end

t1.Normalize = normalize

return t1
