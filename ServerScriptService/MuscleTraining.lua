-- MuscleTraining.lua
-- 근육 트레이닝 시스템 - 경험치가 쌓이면 레벨업하고 속도 증가

local Players = game:GetService("Players")

-- 레벨업에 필요한 경험치 계산
local function getRequiredXP(level)
	return level * 10 -- 레벨 1 -> 10 XP, 레벨 2 -> 20 XP, ...
end

-- 레벨에 따른 속도 계산
local function getSpeedForLevel(level)
	return 16 + (level - 1) * 2 -- 기본 16 + 레벨당 2 증가
end

-- 모든 플레이어를 주기적으로 확인
game:GetService("RunService").Heartbeat:Connect(function()
	for _, player in pairs(Players:GetPlayers()) do
		local stats = player:FindFirstChild("Stats")
		if stats then
			local muscleLevel = stats:FindFirstChild("MuscleLevel")
			local muscleXP = stats:FindFirstChild("MuscleXP")
			
			if muscleLevel and muscleXP then
				local requiredXP = getRequiredXP(muscleLevel.Value)
				
				-- 레벨업 확인
				if muscleXP.Value >= requiredXP then
					muscleXP.Value = muscleXP.Value - requiredXP
					muscleLevel.Value = muscleLevel.Value + 1
					
					-- 플레이어 속도 업데이트
					local character = player.Character
					if character then
						local humanoid = character:FindFirstChild("Humanoid")
						if humanoid then
							humanoid.WalkSpeed = getSpeedForLevel(muscleLevel.Value)
							print(player.Name .. " leveled up to muscle level " .. muscleLevel.Value)
						end
					end
				end
			end
		end
	end
end)

-- 플레이어가 스폰될 때 속도 설정
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		local stats = player:FindFirstChild("Stats")
		
		if stats then
			local muscleLevel = stats:FindFirstChild("MuscleLevel")
			if muscleLevel then
				humanoid.WalkSpeed = getSpeedForLevel(muscleLevel.Value)
			end
		end
	end)
end)
