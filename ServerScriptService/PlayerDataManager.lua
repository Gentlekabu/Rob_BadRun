-- PlayerDataManager.lua
-- 플레이어의 트로피, 근육 스탯, 랩 카운트를 관리하는 스크립트

local Players = game:GetService("Players")

-- 플레이어가 게임에 참가했을 때
Players.PlayerAdded:Connect(function(player)
	-- 리더보드 생성
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
	
	-- 트로피
	local trophies = Instance.new("IntValue")
	trophies.Name = "Trophies"
	trophies.Value = 0
	trophies.Parent = leaderstats
	
	-- 랩 (완주 횟수)
	local laps = Instance.new("IntValue")
	laps.Name = "Laps"
	laps.Value = 0
	laps.Parent = leaderstats
	
	-- 근육 스탯 (숨김 폴더)
	local stats = Instance.new("Folder")
	stats.Name = "Stats"
	stats.Parent = player
	
	-- 근육 레벨
	local muscleLevel = Instance.new("IntValue")
	muscleLevel.Name = "MuscleLevel"
	muscleLevel.Value = 1
	muscleLevel.Parent = stats
	
	-- 근육 경험치
	local muscleXP = Instance.new("IntValue")
	muscleXP.Name = "MuscleXP"
	muscleXP.Value = 0
	muscleXP.Parent = stats
	
	-- 소유한 펫 (문자열로 저장)
	local pets = Instance.new("StringValue")
	pets.Name = "OwnedPets"
	pets.Value = ""
	pets.Parent = player
	
	-- 장착한 펫
	local equippedPet = Instance.new("StringValue")
	equippedPet.Name = "EquippedPet"
	equippedPet.Value = ""
	equippedPet.Parent = player
	
	print(player.Name .. " joined the game!")
end)
