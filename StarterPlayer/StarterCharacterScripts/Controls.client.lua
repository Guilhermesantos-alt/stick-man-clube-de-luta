local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local attackRemote = ReplicatedStorage:WaitForChild("AttackRemote")
local dropRemote = ReplicatedStorage:WaitForChild("DropRemote")

local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.KeyCode == Enum.KeyCode.Space then
		humanoid.Jump = true
	elseif input.KeyCode == Enum.KeyCode.G then
		dropRemote:FireServer()
	end
end)

local function hookTool(tool)
	if not tool:IsA("Tool") then
		return
	end

	tool.Activated:Connect(function()
		attackRemote:FireServer()
	end)
end

character.ChildAdded:Connect(hookTool)

for _, child in ipairs(character:GetChildren()) do
	hookTool(child)
end
