local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("RoundStatusRemote")
local resultRemote = ReplicatedStorage:WaitForChild("RoundResultRemote")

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

-- Tela de resultado da partida
local resultOverlay = Instance.new("Frame")
resultOverlay.Name = "ResultOverlay"
resultOverlay.Size = UDim2.fromScale(1, 1)
resultOverlay.BackgroundColor3 = Color3.fromRGB(5, 8, 15)
resultOverlay.BackgroundTransparency = 1
resultOverlay.Visible = false
resultOverlay.BorderSizePixel = 0
resultOverlay.ZIndex = 20
resultOverlay.Parent = gui

local resultCard = Instance.new("Frame")
resultCard.Name = "ResultCard"
resultCard.AnchorPoint = Vector2.new(0.5, 0.5)
resultCard.Position = UDim2.fromScale(0.5, 0.54)
resultCard.Size = UDim2.new(0.86, 0, 0, 270)
resultCard.BackgroundColor3 = Color3.fromRGB(20, 26, 42)
resultCard.BackgroundTransparency = 0.05
resultCard.BorderSizePixel = 0
resultCard.ZIndex = 21
resultCard.Parent = resultOverlay

local resultSize = Instance.new("UISizeConstraint")
resultSize.MinSize = Vector2.new(280, 250)
resultSize.MaxSize = Vector2.new(460, 270)
resultSize.Parent = resultCard

local resultCorner = Instance.new("UICorner")
resultCorner.CornerRadius = UDim.new(0, 22)
resultCorner.Parent = resultCard

local resultStroke = Instance.new("UIStroke")
resultStroke.Color = Color3.fromRGB(255, 190, 65)
resultStroke.Thickness = 2
resultStroke.Transparency = 0.15
resultStroke.Parent = resultCard

local resultIcon = Instance.new("TextLabel")
resultIcon.Size = UDim2.new(1, 0, 0, 58)
resultIcon.Position = UDim2.new(0, 0, 0, 22)
resultIcon.BackgroundTransparency = 1
resultIcon.Text = "🏆"
resultIcon.TextSize = 48
resultIcon.Font = Enum.Font.GothamBlack
resultIcon.ZIndex = 22
resultIcon.Parent = resultCard

local resultTitle = Instance.new("TextLabel")
resultTitle.Position = UDim2.new(0, 15, 0, 88)
resultTitle.Size = UDim2.new(1, -30, 0, 42)
resultTitle.BackgroundTransparency = 1
resultTitle.Text = "VITÓRIA!"
resultTitle.TextColor3 = Color3.fromRGB(255, 205, 95)
resultTitle.TextSize = 30
resultTitle.Font = Enum.Font.GothamBlack
resultTitle.ZIndex = 22
resultTitle.Parent = resultCard

local resultWinner = Instance.new("TextLabel")
resultWinner.Position = UDim2.new(0, 20, 0, 137)
resultWinner.Size = UDim2.new(1, -40, 0, 34)
resultWinner.BackgroundTransparency = 1
resultWinner.Text = "Campeão"
resultWinner.TextColor3 = Color3.fromRGB(255, 255, 255)
resultWinner.TextSize = 22
resultWinner.Font = Enum.Font.GothamBold
resultWinner.TextWrapped = true
resultWinner.ZIndex = 22
resultWinner.Parent = resultCard

local resultStats = Instance.new("TextLabel")
resultStats.Position = UDim2.new(0, 20, 0, 190)
resultStats.Size = UDim2.new(1, -40, 0, 42)
resultStats.BackgroundTransparency = 1
resultStats.Text = "Jogadores: 0  •  Sobreviventes: 0"
resultStats.TextColor3 = Color3.fromRGB(175, 188, 212)
resultStats.TextSize = 14
resultStats.Font = Enum.Font.GothamMedium
resultStats.ZIndex = 22
resultStats.Parent = resultCard

local resultSequence = 0
local function showResult(data)
	resultSequence += 1
	local currentSequence = resultSequence
	local hasWinner = data.resultType == "winner"

	resultTitle.Text = hasWinner and "VITÓRIA!" or "FIM DE JOGO"
	resultTitle.TextColor3 = hasWinner and Color3.fromRGB(255, 205, 95) or Color3.fromRGB(190, 200, 220)
	resultIcon.Text = hasWinner and "🏆" or "⚔️"
	resultWinner.Text = hasWinner and (data.winnerName .. " é o campeão!") or data.message
	resultStats.Text = string.format("Jogadores: %d   •   Sobreviventes: %d", data.participants or 0, data.survivors or 0)

	resultOverlay.Visible = true
	resultOverlay.BackgroundTransparency = 1
	resultCard.Position = UDim2.fromScale(0.5, 0.58)
	resultCard.Size = UDim2.new(0.78, 0, 0, 245)

	TweenService:Create(resultOverlay, TweenInfo.new(0.25), {
		BackgroundTransparency = 0.3
	}):Play()
	TweenService:Create(resultCard, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(0.86, 0, 0, 270)
	}):Play()

	task.delay(5, function()
		if currentSequence ~= resultSequence then
			return
		end
		local fade = TweenService:Create(resultOverlay, TweenInfo.new(0.35), {
			BackgroundTransparency = 1
		})
		TweenService:Create(resultCard, TweenInfo.new(0.35), {
			Position = UDim2.fromScale(0.5, 0.56)
		}):Play()
		fade:Play()
		fade.Completed:Wait()
		if currentSequence == resultSequence then
			resultOverlay.Visible = false
		end
	end)
end

remote.OnClientEvent:Connect(updateStatus)
resultRemote.OnClientEvent:Connect(showResult)
