local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("RoundStatusRemote")

local gui = Instance.new("ScreenGui")
gui.Name = "RoundStatusGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10
gui.Parent = player:WaitForChild("PlayerGui")

local container = Instance.new("Frame")
container.Name = "StatusContainer"
container.AnchorPoint = Vector2.new(0.5, 0)
container.Position = UDim2.new(0.5, 0, 0.035, 0)
container.Size = UDim2.new(0.82, 0, 0, 82)
container.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
container.BackgroundTransparency = 0.08
container.BorderSizePixel = 0
container.Parent = gui

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(280, 82)
sizeConstraint.MaxSize = Vector2.new(520, 82)
sizeConstraint.Parent = container

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = container

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(92, 108, 145)
stroke.Transparency = 0.35
stroke.Thickness = 1.5
stroke.Parent = container

local accent = Instance.new("Frame")
accent.Name = "Accent"
accent.Size = UDim2.new(0, 5, 1, -20)
accent.Position = UDim2.new(0, 10, 0, 10)
accent.BackgroundColor3 = Color3.fromRGB(255, 190, 65)
accent.BorderSizePixel = 0
accent.Parent = container

local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(1, 0)
accentCorner.Parent = accent

local status = Instance.new("TextLabel")
status.Name = "StatusLabel"
status.Position = UDim2.new(0, 28, 0, 10)
status.Size = UDim2.new(1, -150, 0, 36)
status.BackgroundTransparency = 1
status.Text = "Conectando..."
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextYAlignment = Enum.TextYAlignment.Center
status.Font = Enum.Font.GothamBold
status.TextScaled = true
status.Parent = container

local statusConstraint = Instance.new("UITextSizeConstraint")
statusConstraint.MinTextSize = 14
statusConstraint.MaxTextSize = 24
statusConstraint.Parent = status

local subtitle = Instance.new("TextLabel")
subtitle.Name = "SubtitleLabel"
subtitle.Position = UDim2.new(0, 29, 0, 48)
subtitle.Size = UDim2.new(1, -160, 0, 20)
subtitle.BackgroundTransparency = 1
subtitle.Text = "STICK MAN • CLUBE DE LUTA"
subtitle.TextColor3 = Color3.fromRGB(160, 172, 198)
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextSize = 11
subtitle.Parent = container

local aliveCard = Instance.new("Frame")
aliveCard.Name = "AliveCard"
aliveCard.AnchorPoint = Vector2.new(1, 0.5)
aliveCard.Position = UDim2.new(1, -12, 0.5, 0)
aliveCard.Size = UDim2.new(0, 112, 0, 54)
aliveCard.BackgroundColor3 = Color3.fromRGB(37, 45, 65)
aliveCard.BorderSizePixel = 0
aliveCard.Parent = container

local aliveCorner = Instance.new("UICorner")
aliveCorner.CornerRadius = UDim.new(0, 11)
aliveCorner.Parent = aliveCard

local aliveNumber = Instance.new("TextLabel")
aliveNumber.Name = "AliveNumber"
aliveNumber.Position = UDim2.new(0, 0, 0, 3)
aliveNumber.Size = UDim2.new(1, 0, 0, 27)
aliveNumber.BackgroundTransparency = 1
aliveNumber.Text = "0"
aliveNumber.TextColor3 = Color3.fromRGB(255, 205, 95)
aliveNumber.Font = Enum.Font.GothamBlack
aliveNumber.TextSize = 23
aliveNumber.Parent = aliveCard

local aliveCaption = Instance.new("TextLabel")
aliveCaption.Name = "AliveCaption"
aliveCaption.Position = UDim2.new(0, 0, 0, 30)
aliveCaption.Size = UDim2.new(1, 0, 0, 15)
aliveCaption.BackgroundTransparency = 1
aliveCaption.Text = "NA ARENA"
aliveCaption.TextColor3 = Color3.fromRGB(190, 199, 218)
aliveCaption.Font = Enum.Font.GothamBold
aliveCaption.TextSize = 9
aliveCaption.Parent = aliveCard

local function updateStatus(message, seconds, aliveCount)
	status.Text = tostring(message)
	aliveNumber.Text = tostring(math.max(0, tonumber(aliveCount) or 0))

	local text = string.lower(tostring(message))
	if string.find(text, "venceu", 1, true) then
		accent.BackgroundColor3 = Color3.fromRGB(80, 220, 140)
		aliveNumber.TextColor3 = Color3.fromRGB(100, 235, 160)
	elseif string.find(text, "eliminado", 1, true) then
		accent.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
		aliveNumber.TextColor3 = Color3.fromRGB(255, 150, 130)
	elseif string.find(text, "lutem", 1, true) then
		accent.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
		aliveNumber.TextColor3 = Color3.fromRGB(255, 120, 110)
	else
		accent.BackgroundColor3 = Color3.fromRGB(255, 190, 65)
		aliveNumber.TextColor3 = Color3.fromRGB(255, 205, 95)
	end

	container.Size = UDim2.new(0.82, 0, 0, 76)
	TweenService:Create(container, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = UDim2.new(0.82, 0, 0, 82)
	}):Play()
end

remote.OnClientEvent:Connect(updateStatus)
