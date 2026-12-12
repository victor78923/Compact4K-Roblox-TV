-- Compact 4K TV: a square 8 x 8-stud panel with a green play/pause button.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local TVConfig = require(ReplicatedStorage:WaitForChild("TVConfig"))

local function createPart(name, size, cframe, parent, color)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.CFrame = cframe
	part.Anchored = true
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.CastShadow = false
	part.Color = color
	part.Parent = parent
	return part
end

local tvModel = Workspace:FindFirstChild("Compact4KTV")
if tvModel then
	tvModel:Destroy()
end

tvModel = Instance.new("Model")
tvModel.Name = "Compact4KTV"
tvModel.Parent = Workspace

local rootCFrame = CFrame.new(TVConfig.Position) * CFrame.Angles(
	math.rad(TVConfig.Rotation.X),
	math.rad(TVConfig.Rotation.Y),
	math.rad(TVConfig.Rotation.Z)
)

local width = TVConfig.PanelStuds.X + 0.8
local height = TVConfig.PanelStuds.Y + 0.8

createPart("Frame", Vector3.new(width, height, 0.35), rootCFrame, tvModel, Color3.fromRGB(18, 20, 24))

local panel = createPart(
	"ScreenPanel",
	TVConfig.PanelStuds,
	rootCFrame * CFrame.new(0, 0, -0.215),
	tvModel,
	Color3.new(0.03, 0.03, 0.03)
)

local surfaceGui = Instance.new("SurfaceGui")
surfaceGui.Name = "VideoSurface"
surfaceGui.Face = Enum.NormalId.Front
surfaceGui.CanvasSize = TVConfig.PanelSize
surfaceGui.LightInfluence = 0
surfaceGui.AlwaysOnTop = false
surfaceGui.Active = true
surfaceGui.Parent = panel

local video = Instance.new("VideoFrame")
video.Name = "PlayerVideo"
video.Size = UDim2.fromScale(1, 1)
video.BackgroundColor3 = Color3.fromRGB(4, 5, 8)
video.BorderSizePixel = 0
video.Looped = TVConfig.Looped
video.Volume = TVConfig.Volume
video.Playing = false
video.TimePosition = 0
video.Video = TVConfig.VideoAssetId
video.Parent = surfaceGui

createPart("StandLeft", Vector3.new(0.18, 1.4, 0.18), rootCFrame * CFrame.new(-3.2, -height * 0.5 - 0.55, 0), tvModel, Color3.fromRGB(20, 22, 26))
createPart("StandRight", Vector3.new(0.18, 1.4, 0.18), rootCFrame * CFrame.new(3.2, -height * 0.5 - 0.55, 0), tvModel, Color3.fromRGB(20, 22, 26))
createPart("StandBase", Vector3.new(7.2, 0.18, 1.2), rootCFrame * CFrame.new(0, -height * 0.5 - 1.25, 0), tvModel, Color3.fromRGB(20, 22, 26))

local button = createPart(
	"GreenPlayButton",
	Vector3.new(0.95, 0.42, 0.28),
	rootCFrame * CFrame.new(0, -height * 0.5 - 0.15, -0.38),
	tvModel,
	Color3.fromRGB(44, 255, 105)
)

local clickDetector = Instance.new("ClickDetector")
clickDetector.MaxActivationDistance = 20
clickDetector.Parent = button

local isPlaying = false

clickDetector.MouseClick:Connect(function()
	if TVConfig.VideoAssetId == "rbxassetid://0" then
		warn("Configure TVConfig.VideoAssetId with the Roblox asset ID of the uploaded MP4.")
		return
	end

	isPlaying = not isPlaying
	video.Playing = isPlaying
	button.Color = isPlaying and Color3.fromRGB(255, 92, 92) or Color3.fromRGB(44, 255, 105)
end)
