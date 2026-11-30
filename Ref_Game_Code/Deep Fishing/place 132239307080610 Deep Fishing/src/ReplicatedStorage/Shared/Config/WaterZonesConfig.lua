-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Hold = 0.35,
    Smoothing = 0.22,
    HomeSmoothing = 0.35,
    Zones = {
        {
            Name = "Shallows",
            Start = 100
        },
        {
            Name = "Open Sea",
            Start = 400,
            Reflectance = 0.28,
            Transparency = 0.3,
            TextureTransparency = 0.5,
            Color = Color3.fromRGB(35, 110, 200),
            TextureColor = Color3.fromRGB(100, 200, 255)
        },
        {
            Name = "Deep Blue",
            Start = 1200,
            Reflectance = 0.16,
            Transparency = 0.14,
            TextureTransparency = 0.45,
            Color = Color3.fromRGB(15, 50, 150),
            TextureColor = Color3.fromRGB(70, 130, 240)
        },
        {
            Name = "The Deep",
            Start = 3500,
            Reflectance = 0.05,
            Transparency = 0.02,
            TextureTransparency = 0.4,
            Color = Color3.fromRGB(8, 12, 60),
            TextureColor = Color3.fromRGB(55, 70, 180)
        },
        {
            Name = "Glowwater",
            Start = 8000,
            Reflectance = 0.15,
            Transparency = 0.06,
            TextureTransparency = 0.8,
            Color = Color3.fromRGB(0, 125, 90),
            TextureColor = Color3.fromRGB(115, 255, 180)
        },
        {
            Name = "Crystal Sea",
            Start = 16000,
            Reflectance = 0.4,
            Transparency = 0.3,
            TextureTransparency = 0.8,
            Color = Color3.fromRGB(150, 225, 255),
            TextureColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Name = "Prism Sea",
            Start = 30000,
            Reflectance = 0.3,
            Transparency = 0.2,
            TextureTransparency = 0.8,
            Color = Color3.fromRGB(70, 130, 220),
            Shimmer = {
                Period = 8,
                Saturation = 0.35
            }
        }
    }
}
