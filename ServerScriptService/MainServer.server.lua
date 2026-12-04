local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local modules = ReplicatedStorage:WaitForChild("Modules")
local config = require(modules:WaitForChild("WeaponConfig"))

local ArenaManager = require(script.Parent:WaitForChild("ArenaManager"))
local WeaponManager = require(script.Parent:WaitForChild("WeaponManager"))
local RoundManager = require(script.Parent:WaitForChild("RoundManager"))

local function createRemote(name)
	local remote = ReplicatedStorage:FindFirstChild(name)
	if not remote then
		remote = Instance.new("RemoteEvent")
		remote.Name = name
		remote.Parent = ReplicatedStorage
	end
	return remote
end

local attackRemote = createRemote("AttackRemote")
local dropRemote = createRemote("DropRemote")

ArenaManager.Create(config)
WeaponManager.Initialize(config)
RoundManager.Start()

local lastAttack = {}

for _ = 1, config.MaxWeaponsOnMap do
	WeaponManager.Spawn()
end

task.spawn(function()
	while true do
		task.wait(config.WeaponSpawnInterval)
		WeaponManager.Spawn()
	end
end)

local function canSeeTarget(attackerCharacter, targetCharacter, origin, targetPosition)
	local direction = targetPosition - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {attackerCharacter}
	params.IgnoreWater = true

	local result = workspace:Raycast(origin, direction, params)
	return result ~= nil and result.Instance:IsDescendantOf(targetCharacter)
end

attackRemote.OnServerEvent:Connect(function(player)
	if not player:GetAttribute("InRound") or not player:GetAttribute("Alive") then
		return
	end

	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")

	if not root or not humanoid or humanoid.Health <= 0 then
		return
	end

	local tool = character:FindFirstChildOfClass("Tool")
	if not tool or tool:GetAttribute("IsWorldWeapon") == true then
		return
	end

	local weaponName = tool:GetAttribute("WeaponName")
	local stats = weaponName and config.Weapons[weaponName]
	if not stats then
		return
	end

	local now = os.clock()
	if lastAttack[player] and now - lastAttack[player] < stats.Cooldown then
		return
	end
	lastAttack[player] = now

	for _, target in ipairs(Players:GetPlayers()) do
		if target == player or not target:GetAttribute("InRound") or not target:GetAttribute("Alive") then
			continue
		end

		local targetCharacter = target.Character
		if not targetCharacter then
			continue
		end

		local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
		local targetHumanoid = targetCharacter:FindFirstChildOfClass("Humanoid")
		if not targetRoot or not targetHumanoid or targetHumanoid.Health <= 0 then
			continue
		end

		local offset = targetRoot.Position - root.Position
		local flatOffset = Vector3.new(offset.X, 0, offset.Z)
		local distance = flatOffset.Magnitude

		if distance <= 0.01 or distance > stats.Range then
			continue
		end

		local direction = flatOffset.Unit
		if root.CFrame.LookVector:Dot(direction) <= 0.4 then
			continue
		end

		local origin = root.Position + Vector3.new(0, 1, 0)
		local targetPosition = targetRoot.Position + Vector3.new(0, 1, 0)
		if not canSeeTarget(character, targetCharacter, origin, targetPosition) then
			continue
		end

		targetHumanoid:TakeDamage(stats.Damage)

		local impulse = (
			direction * stats.Knockback + Vector3.new(0, 25, 0)
		) * targetRoot.AssemblyMass

		targetRoot:ApplyImpulse(impulse)
	end
end)

dropRemote.OnServerEvent:Connect(function(player)
	if player:GetAttribute("InRound") and player:GetAttribute("Alive") then
		WeaponManager.DropEquipped(player)
	end
end)

Players.PlayerAdded:Connect(function(player)
	WeaponManager.SetupPlayer(player)
end)

for _, player in ipairs(Players:GetPlayers()) do
	WeaponManager.SetupPlayer(player)
end

Players.PlayerRemoving:Connect(function(player)
	lastAttack[player] = nil
end)
