local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("RoundStatusRemote")

local gui = Instance.new("ScreenGui")
gui.Name = "RoundStatusGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Name = "StatusLabel"
label.AnchorPoint = Vector2.new(0.5, 0)
label.Position = UDim2.new(0.5, 0, 0.035, 0)
label.Size = UDim2.new(0.7, 0, 0, 58)
label.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
label.BackgroundTransparency = 0.15
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextStrokeTransparency = 0.7
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.Text = "Conectando..."
label.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = label

local constraint = Instance.new("UITextSizeConstraint")
constraint.MinTextSize = 14
constraint.MaxTextSize = 28
constraint.Parent = label

remote.OnClientEvent:Connect(function(message)
	label.Text = tostring(message)
end)
