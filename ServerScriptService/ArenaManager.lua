local ArenaManager = {}

function ArenaManager.Create(config)
	local oldArena = workspace:FindFirstChild("Arena")
	if oldArena then
		oldArena:Destroy()
	end

	local arena = Instance.new("Model")
	arena.Name = "Arena"
	arena.Parent = workspace

	local function makePart(name, size, position, color)
		local part = Instance.new("Part")
		part.Name = name
		part.Size = size
		part.Position = position
		part.Color = color or Color3.fromRGB(120, 120, 130)
		part.Anchored = true
		part.Material = Enum.Material.SmoothPlastic
		part.TopSurface = Enum.SurfaceType.Smooth
		part.Parent = arena
		return part
	end

	makePart("MainPlatform", Vector3.new(120, 4, 120), Vector3.new(0, 2, 0), Color3.fromRGB(90, 90, 100))
	makePart("Floating1", Vector3.new(20, 2, 20), Vector3.new(-35, 20, -20))
	makePart("Floating2", Vector3.new(20, 2, 20), Vector3.new(35, 26, 20))
	makePart("Floating3", Vector3.new(16, 2, 16), Vector3.new(0, 34, 0))

	local spawnPositions = {
		Vector3.new(-40, 4.5, -40),
		Vector3.new(40, 4.5, -40),
		Vector3.new(-40, 4.5, 40),
		Vector3.new(40, 4.5, 40),
	}

	for index, position in ipairs(spawnPositions) do
		local spawn = Instance.new("SpawnLocation")
		spawn.Name = "Spawn" .. index
		spawn.Size = Vector3.new(8, 1, 8)
		spawn.Position = position
		spawn.Anchored = true
		spawn.Neutral = true
		spawn.Transparency = 0.5
		spawn.Parent = arena
	end

	local weaponSpawns = Instance.new("Folder")
	weaponSpawns.Name = "WeaponSpawns"
	weaponSpawns.Parent = arena

	local positions = {
		Vector3.new(-30, 6, 30),
		Vector3.new(30, 6, -30),
		Vector3.new(0, 6, 0),
		Vector3.new(-35, 22, -20),
		Vector3.new(35, 28, 20),
		Vector3.new(0, 36, 0),
	}

	for index, position in ipairs(positions) do
		local point = Instance.new("Part")
		point.Name = "Point" .. index
		point.Size = Vector3.new(2, 1, 2)
		point.Position = position
		point.Transparency = 1
		point.Anchored = true
		point.CanCollide = false
		point.CanTouch = false
		point.Parent = weaponSpawns
	end

	local killZone = makePart(
		"KillZone",
		Vector3.new(400, 2, 400),
		Vector3.new(0, config.KillY, 0)
	)
	killZone.Transparency = 1
	killZone.CanCollide = false

	killZone.Touched:Connect(function(hit)
		local character = hit:FindFirstAncestorOfClass("Model")
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid and humanoid.Health > 0 then
			humanoid.Health = 0
		end
	end)

	return arena
end

return ArenaManager
