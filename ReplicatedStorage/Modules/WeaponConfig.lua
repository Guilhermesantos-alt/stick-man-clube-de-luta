local WeaponConfig = {}

WeaponConfig.MaxWeaponsOnMap = 4
WeaponConfig.WeaponSpawnInterval = 8
WeaponConfig.DropDistance = 4
WeaponConfig.KillY = -60

WeaponConfig.Weapons = {
	Sword = {
		Damage = 20,
		Range = 7,
		Cooldown = 0.45,
		Knockback = 55,
		Color = Color3.fromRGB(190, 190, 200),
		Size = Vector3.new(0.3, 4, 0.3),
		Material = Enum.Material.Metal,
	},

	Bat = {
		Damage = 28,
		Range = 6,
		Cooldown = 0.85,
		Knockback = 85,
		Color = Color3.fromRGB(140, 90, 45),
		Size = Vector3.new(0.5, 4.5, 0.5),
		Material = Enum.Material.Wood,
	},

	Hammer = {
		Damage = 35,
		Range = 5,
		Cooldown = 1.1,
		Knockback = 110,
		Color = Color3.fromRGB(100, 100, 110),
		Size = Vector3.new(1, 3.5, 1),
		Material = Enum.Material.Metal,
	},
}

return WeaponConfig
