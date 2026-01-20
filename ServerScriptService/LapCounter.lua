-- LapCounter.lua
-- 플레이어가 한바퀴 돌았는지 감지하는 스크립트

local checkpoints = workspace:WaitForChild("Checkpoints")
local Players = game:GetService("Players")

-- 각 플레이어의 체크포인트 진행 상황을 추적
local playerCheckpoints = {}

-- 체크포인트를 순서대로 정렬 (Checkpoint1, Checkpoint2, ...)
local function getOrderedCheckpoints()
	local orderedCheckpoints = {}
	for _, checkpoint in pairs(checkpoints:GetChildren()) do
		table.insert(orderedCheckpoints, checkpoint)
	end
	table.sort(orderedCheckpoints, function(a, b)
		return tonumber(string.match(a.Name, "%d+")) < tonumber(string.match(b.Name, "%d+"))
	end)
	return orderedCheckpoints
end

local orderedCheckpoints = getOrderedCheckpoints()
local totalCheckpoints = #orderedCheckpoints

-- 플레이어가 게임에 참가했을 때
Players.PlayerAdded:Connect(function(player)
	playerCheckpoints[player.UserId] = 0
end)

-- 플레이어가 게임을 떠났을 때
Players.PlayerRemoving:Connect(function(player)
	playerCheckpoints[player.UserId] = nil
end)

-- 각 체크포인트에 터치 이벤트 설정
for index, checkpoint in ipairs(orderedCheckpoints) do
	checkpoint.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = Players:GetPlayerFromCharacter(character)
		
		if player and character:FindFirstChild("Humanoid") then
			local humanoid = character.Humanoid
			if humanoid.Health > 0 then
				local currentCheckpoint = playerCheckpoints[player.UserId] or 0
				local nextCheckpoint = currentCheckpoint + 1
				
				-- 다음 체크포인트인지 확인
				if index == nextCheckpoint then
					playerCheckpoints[player.UserId] = nextCheckpoint
					
					-- 모든 체크포인트를 통과했는지 확인
					if nextCheckpoint >= totalCheckpoints then
						-- 한바퀴 완주!
						playerCheckpoints[player.UserId] = 0
						
						local leaderstats = player:FindFirstChild("leaderstats")
						if leaderstats then
							local laps = leaderstats:FindFirstChild("Laps")
							local trophies = leaderstats:FindFirstChild("Trophies")
							
							if laps then
								laps.Value = laps.Value + 1
							end
							
							if trophies then
								trophies.Value = trophies.Value + 10 -- 한바퀴당 트로피 10개
							end
							
							-- 근육 경험치 획득
							local stats = player:FindFirstChild("Stats")
							if stats then
								local muscleXP = stats:FindFirstChild("MuscleXP")
								if muscleXP then
									muscleXP.Value = muscleXP.Value + 5
								end
							end
						end
						
						print(player.Name .. " completed a lap!")
					end
				end
			end
		end
	end)
end
