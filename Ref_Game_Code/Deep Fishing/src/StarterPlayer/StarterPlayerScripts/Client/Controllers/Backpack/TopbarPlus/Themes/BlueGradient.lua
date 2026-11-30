-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local v1 = Color3.fromRGB(0, 170, 255)
local v2 = Color3.fromRGB(0, 120, 180)
local v3 = Color3.fromRGB(255, 255, 255)

return {
    action = {
        resizeInfo = TweenInfo.new(0.2, Enum.EasingStyle.Back),
        repositionInfo = TweenInfo.new(0.2, Enum.EasingStyle.Back)
    },
    toggleable = {
        deselected = {
            iconGradientRotation = 90,
            noticeCircleImage = "http://www.roblox.com/asset/?id=4882430005",
            iconGradientColor = ColorSequence.new(v1, v2),
            noticeCircleColor = v1,
            noticeTextColor = v3,
            captionOverlineColor = v1
        },
        selected = {
            iconBackgroundTransparency = 0.1,
            iconGradientRotation = 90,
            iconBackgroundColor = Color3.fromRGB(255, 255, 255),
            iconGradientColor = ColorSequence.new(v1, v2),
            iconImageColor = Color3.fromRGB(255, 255, 255),
            iconTextColor = Color3.fromRGB(255, 255, 255),
            noticeCircleColor = v3,
            noticeTextColor = v1
        }
    },
    other = {}
}
