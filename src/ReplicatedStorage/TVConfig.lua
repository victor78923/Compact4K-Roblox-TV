local TVConfig = {}

-- Replace this with the roblox:// or rbxassetid:// ID returned after uploading
-- the MP4 in Roblox Studio (Creator Dashboard > Create > Development Items > Video).
TVConfig.VideoAssetId = "rbxassetid://0"

-- Compact square panel: 8 studs wide by 8 studs tall.
TVConfig.PanelSize = Vector2.new(3840, 3840)
TVConfig.PanelStuds = Vector3.new(8, 8, 0.08)
TVConfig.Position = Vector3.new(0, 5.75, -12)
TVConfig.Rotation = Vector3.new(0, 0, 0)
TVConfig.Looped = true
TVConfig.Volume = 0.7

return TVConfig
