-- ==============================
-- AUTO TELEPORT GUNUNG SYSTEM
-- Checkpoint 1 → 19 → Summit
-- Respawn = ulang dari awal
-- ==============================

local checkpointsFolder = workspace:WaitForChild("Checkpoints")
local summitPart = workspace:WaitForChild("Summit")

local Players = game:GetService("Players")

-- Simpan progress player
local playerCheckpoint = {}

-- Fungsi teleport ke checkpoint
local function teleportToCheckpoint(player, checkpointNumber)
	local character = player.Character
	if not character then return end
	
	local hrp = character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	
	local checkpointPart = checkpointsFolder:FindFirstChild(tostring(checkpointNumber))
	
	if checkpointPart then
		hrp.CFrame = checkpointPart.CFrame + Vector3.new(0, 5, 0)
	end
end

-- Saat player join
Players.PlayerAdded:Connect(function(player)
	playerCheckpoint[player] = 1
	
	player.CharacterAdded:Connect(function()
		task.wait(0.5)
		teleportToCheckpoint(player, playerCheckpoint[player])
	end)
end)

-- Deteksi checkpoint disentuh
for i = 1, 19 do
	local checkpointPart = checkpointsFolder:WaitForChild(tostring(i))
	
	checkpointPart.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = Players:GetPlayerFromCharacter(character)
		
		if player then
			if playerCheckpoint[player] < i then
				playerCheckpoint[player] = i
				print(player.Name .. " sampai checkpoint " .. i)
			end
		end
	end)
end

-- Summit teleport
summitPart.Touched:Connect(function(hit)
	local character = hit.Parent
	local player = Players:GetPlayerFromCharacter(character)
	
	if player then
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.CFrame = summitPart.CFrame + Vector3.new(0, 5, 0)
		end
	end
end)

-- Reset saat player keluar
Players.PlayerRemoving:Connect(function(player)
	playerCheckpoint[player] = nil
end)
