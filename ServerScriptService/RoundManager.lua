local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RoundManager = {}

local MIN_PLAYERS = 2
local INTERMISSION_TIME = 10
local START_COUNTDOWN = 5
local ROUND_TIME_LIMIT = 120
local LOBBY_POSITION = Vector3.new(0, 8, 180)

local statusRemote
local resultRemote
local activePlayers = {}
local roundRunning = false

local function getStatusRemote()
	local remote = ReplicatedStorage:FindFirstChild("RoundStatusRemote")
	if not remote then
		remote = Instance.new("RemoteEvent")
		remote.Name = "RoundStatusRemote"
		remote.Parent = ReplicatedStorage
	end
	return remote
end

local function announce(message, seconds, aliveCount)
	statusRemote:FireAllClients(message, seconds or 0, aliveCount or 0)
end

local function getResultRemote()
	local remote = ReplicatedStorage:FindFirstChild("RoundResultRemote")
	if not remote then
		remote = Instance.new("RemoteEvent")
		remote.Name = "RoundResultRemote"
		remote.Parent = ReplicatedStorage
	end
	return remote
end

local function createLobby()
	local oldLobby = workspace:FindFirstChild("Lobby")
	if oldLobby then
		oldLobby:Destroy()
	end

	local lobby = Instance.new("Model")
	lobby.Name = "Lobby"
	lobby.Parent = workspace

	local floor = Instance.new("Part")
	floor.Name = "LobbyPlatform"
	floor.Size = Vector3.new(70, 4, 70)
	floor.Position = LOBBY_POSITION - Vector3.new(0, 4, 0)
	floor.Anchored = true
	floor.Material = Enum.Material.SmoothPlastic
	floor.Color = Color3.fromRGB(45, 55, 75)
	floor.Parent = lobby

	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "LobbySpawn"
	spawn.Size = Vector3.new(8, 1, 8)
	spawn.Position = LOBBY_POSITION
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.Parent = lobby
end

local function moveToLobby(player)
	player:SetAttribute("InRound", false)
	player:SetAttribute("Alive", false)
	player:SetAttribute("RoundSpawn", nil)

	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if root then
		character:PivotTo(CFrame.new(LOBBY_POSITION + Vector3.new(math.random(-18, 18), 3, math.random(-18, 18))))
	end
end

local function clearTools(player)
	local containers = {player:FindFirstChildOfClass("Backpack"), player.Character}
	for _, container in ipairs(containers) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") then
					item:Destroy()
				end
			end
		end
	end
end

local function setupPlayer(player)
	player:SetAttribute("InRound", false)
	player:SetAttribute("Alive", false)

	player.CharacterAdded:Connect(function(character)
		task.defer(function()
			local root = character:WaitForChild("HumanoidRootPart", 10)
			if not root or not player.Parent then
				return
			end

			if player:GetAttribute("InRound") and player:GetAttribute("Alive") then
				local spawnPosition = player:GetAttribute("RoundSpawn")
				if typeof(spawnPosition) == "Vector3" then
					character:PivotTo(CFrame.new(spawnPosition + Vector3.new(0, 4, 0)))
				end
			else
				character:PivotTo(CFrame.new(LOBBY_POSITION + Vector3.new(math.random(-18, 18), 3, math.random(-18, 18))))
			end
		end)
	end)
end

local function getAliveCount()
	local count = 0
	local lastPlayer = nil
	for player in pairs(activePlayers) do
		if player.Parent == Players and player:GetAttribute("Alive") then
			count += 1
			lastPlayer = player
		end
	end
	return count, lastPlayer
end

local function getSpawnPositions()
	local positions = {}
	local arena = workspace:FindFirstChild("Arena")
	if arena then
		for _, item in ipairs(arena:GetChildren()) do
			if item:IsA("SpawnLocation") then
				table.insert(positions, item.Position)
			end
		end
	end
	return positions
end

local function preparePlayer(player, spawnPosition)
	activePlayers[player] = true
	player:SetAttribute("InRound", true)
	player:SetAttribute("Alive", true)
	player:SetAttribute("RoundSpawn", spawnPosition)

	clearTools(player)

	local ok, err = pcall(function()
		player:LoadCharacterAsync()
	end)
	if not ok then
		warn("Não foi possível carregar o personagem de " .. player.Name .. ": " .. tostring(err))
		player:SetAttribute("Alive", false)
		player:SetAttribute("InRound", false)
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.Died:Connect(function()
			if player:GetAttribute("Alive") then
				player:SetAttribute("Alive", false)
				player:SetAttribute("InRound", false)
				announce(player.DisplayName .. " foi eliminado!", 0, getAliveCount())
			end
		end)
	end
end

local function runRound()
	local participants = Players:GetPlayers()
	if #participants < MIN_PLAYERS then
		return
	end

	activePlayers = {}
	local spawnPositions = getSpawnPositions()
	if #spawnPositions == 0 then
		warn("Nenhum SpawnLocation foi encontrado na Arena.")
		announce("Erro: pontos de nascimento não encontrados.")
		task.wait(3)
		roundRunning = false
		return
	end

	announce("A partida vai começar!", 0, #participants)
	for index, player in ipairs(participants) do
		local spawnPosition = spawnPositions[((index - 1) % #spawnPositions) + 1]
		preparePlayer(player, spawnPosition)
	end

	for remaining = START_COUNTDOWN, 1, -1 do
		announce("Prepare-se! " .. remaining, remaining, getAliveCount())
		task.wait(1)
	end
	announce("LUTEM!", 0, getAliveCount())

	local elapsed = 0
	while elapsed < ROUND_TIME_LIMIT do
		local aliveCount = getAliveCount()
		announce("LUTEM!", ROUND_TIME_LIMIT - elapsed, aliveCount)
		if aliveCount <= 1 then
			break
		end
		task.wait(1)
		elapsed += 1
	end

	local aliveCount, winner = getAliveCount()
	local resultType = "draw"
	local winnerName = ""
	local resultMessage

	if aliveCount == 1 and winner then
		resultType = "winner"
		winnerName = winner.DisplayName
		resultMessage = "🏆 " .. winner.DisplayName .. " venceu a partida!"
		announce(resultMessage, 0, aliveCount)
	elseif aliveCount > 1 then
		resultMessage = "Tempo esgotado! Empate!"
		announce(resultMessage, 0, aliveCount)
	else
		resultMessage = "Todos foram eliminados! Ninguém venceu."
		announce(resultMessage, 0, aliveCount)
	end

	resultRemote:FireAllClients({
		resultType = resultType,
		winnerName = winnerName,
		participants = #participants,
		survivors = aliveCount,
		message = resultMessage,
	})

	task.wait(5)
	for player in pairs(activePlayers) do
		if player.Parent == Players then
			clearTools(player)
			moveToLobby(player)
			if not player.Character or not player.Character:FindFirstChildOfClass("Humanoid") then
				pcall(function()
					player:LoadCharacterAsync()
				end)
			end
		end
	end
	activePlayers = {}
	roundRunning = false
end

function RoundManager.Start()
	statusRemote = getStatusRemote()
	resultRemote = getResultRemote()
	createLobby()

	Players.PlayerAdded:Connect(setupPlayer)
	for _, player in ipairs(Players:GetPlayers()) do
		setupPlayer(player)
	end

	Players.PlayerRemoving:Connect(function(player)
		activePlayers[player] = nil
	end)

	task.spawn(function()
		while true do
			while #Players:GetPlayers() < MIN_PLAYERS do
				announce("Aguardando jogadores... (" .. #Players:GetPlayers() .. "/" .. MIN_PLAYERS .. ")", 0, 0)
				task.wait(2)
			end

			for remaining = INTERMISSION_TIME, 1, -1 do
				if #Players:GetPlayers() < MIN_PLAYERS then
					break
				end
				announce("Próxima partida em " .. remaining .. " segundos", remaining, 0)
				task.wait(1)
			end

			if #Players:GetPlayers() >= MIN_PLAYERS and not roundRunning then
				roundRunning = true
				runRound()
			end
			task.wait(1)
		end
	end)
end

return RoundManager
