local WeaponManager = {}

local config

function WeaponManager.Initialize(weaponConfig)
	config = weaponConfig
end

local function makeWeapon(name)
	local stats = config.Weapons[name]
	if not stats then
		return nil
	end

	local tool = Instance.new("Tool")
	tool.Name = name
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool:SetAttribute("WeaponName", name)
	tool:SetAttribute("IsWorldWeapon", true)

	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = stats.Size
	handle.Color = stats.Color
	handle.Material = stats.Material
	handle.CanCollide = true
	handle.CanTouch = true
	handle.Massless = false
	handle.Parent = tool

	return tool
end

local function countWorldWeapons()
	local count = 0
	for _, object in ipairs(workspace:GetChildren()) do
		if object:IsA("Tool") and object:GetAttribute("IsWorldWeapon") == true then
			count += 1
		end
	end
	return count
end

function WeaponManager.DropTool(character, tool)
	if not character or not tool or not tool:IsA("Tool") then
		return
	end

	local root = character:FindFirstChild("HumanoidRootPart")
	local handle = tool:FindFirstChild("Handle")
	if not root or not handle then
		return
	end

	tool:SetAttribute("IsWorldWeapon", true)
	tool.Parent = workspace
	handle.CanCollide = true
	handle.CanTouch = true
	handle.Massless = false
	handle.CFrame = root.CFrame * CFrame.new(0, 0, -config.DropDistance)
	handle.AssemblyLinearVelocity = Vector3.new(0, 8, 0)
end

function WeaponManager.Spawn()
	if countWorldWeapons() >= config.MaxWeaponsOnMap then
		return
	end

	local names = {}
	for name in pairs(config.Weapons) do
		table.insert(names, name)
	end
	if #names == 0 then
		return
	end

	local arena = workspace:FindFirstChild("Arena")
	local pointsFolder = arena and arena:FindFirstChild("WeaponSpawns")
	if not pointsFolder then
		return
	end

	local points = pointsFolder:GetChildren()
	if #points == 0 then
		return
	end

	local weaponName = names[math.random(1, #names)]
	local point = points[math.random(1, #points)]
	local tool = makeWeapon(weaponName)
	if not tool then
		return
	end

	tool.Parent = workspace
	tool.Handle.CFrame = point.CFrame + Vector3.new(0, 2, 0)
end

function WeaponManager.DropEquipped(player)
	if not player:GetAttribute("InRound") or not player:GetAttribute("Alive") then
		return
	end

	local character = player.Character
	if not character then
		return
	end

	for _, object in ipairs(character:GetChildren()) do
		if object:IsA("Tool") then
			WeaponManager.DropTool(character, object)
		end
	end
end

function WeaponManager.SetupPlayer(player)
	local backpack = player:WaitForChild("Backpack")

	backpack.ChildAdded:Connect(function(child)
		if not child:IsA("Tool") then
			return
		end

		task.defer(function()
			if child.Parent ~= backpack then
				return
			end

			if not player:GetAttribute("InRound") or not player:GetAttribute("Alive") then
				child:Destroy()
				return
			end

			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not character or not humanoid or humanoid.Health <= 0 then
				return
			end

			for _, object in ipairs(character:GetChildren()) do
				if object:IsA("Tool") then
					WeaponManager.DropTool(character, object)
				end
			end

			child:SetAttribute("IsWorldWeapon", false)

			local handle = child:FindFirstChild("Handle")
			if handle then
				handle.CanCollide = false
				handle.CanTouch = true
				handle.Massless = true
			end

			humanoid:EquipTool(child)
		end)
	end)
end

return WeaponManager
