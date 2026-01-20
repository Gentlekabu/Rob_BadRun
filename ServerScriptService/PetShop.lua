-- PetShop.lua
-- 펫 구매 시스템 서버 스크립트

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PetShopEvent = Instance.new("RemoteEvent")
PetShopEvent.Name = "PetShopEvent"
PetShopEvent.Parent = ReplicatedStorage

-- 펫 데이터베이스
local PetDatabase = {
	{Name = "Dog", Price = 50, Speed = 1.1},
	{Name = "Cat", Price = 100, Speed = 1.15},
	{Name = "Rabbit", Price = 200, Speed = 1.2},
	{Name = "Horse", Price = 500, Speed = 1.3},
	{Name = "Dragon", Price = 1000, Speed = 1.5},
}

-- 펫 구매 처리
PetShopEvent.OnServerEvent:Connect(function(player, action, petName)
	if action == "BuyPet" then
		-- 펫 정보 찾기
		local petData = nil
		for _, pet in pairs(PetDatabase) do
			if pet.Name == petName then
				petData = pet
				break
			end
		end
		
		if not petData then
			return
		end
		
		-- 트로피 확인
		local leaderstats = player:FindFirstChild("leaderstats")
		if not leaderstats then
			return
		end
		
		local trophies = leaderstats:FindFirstChild("Trophies")
		if not trophies then
			return
		end
		
		-- 이미 소유하고 있는지 확인
		local ownedPets = player:FindFirstChild("OwnedPets")
		if not ownedPets then
			return
		end
		
		local petList = {}
		if ownedPets.Value ~= "" then
			for petStr in string.gmatch(ownedPets.Value, "[^,]+") do
				table.insert(petList, petStr)
			end
		end
		
		for _, pet in pairs(petList) do
			if pet == petName then
				-- 이미 소유하고 있음
				return
			end
		end
		
		-- 트로피가 충분한지 확인
		if trophies.Value >= petData.Price then
			trophies.Value = trophies.Value - petData.Price
			
			-- 펫 추가
			table.insert(petList, petName)
			ownedPets.Value = table.concat(petList, ",")
			
			print(player.Name .. " bought " .. petName)
		end
		
	elseif action == "EquipPet" then
		-- 펫 장착
		local ownedPets = player:FindFirstChild("OwnedPets")
		if not ownedPets then
			return
		end
		
		local petList = {}
		if ownedPets.Value ~= "" then
			for petStr in string.gmatch(ownedPets.Value, "[^,]+") do
				table.insert(petList, petStr)
			end
		end
		
		-- 소유하고 있는지 확인
		local hasPet = false
		for _, pet in pairs(petList) do
			if pet == petName then
				hasPet = true
				break
			end
		end
		
		if hasPet then
			local equippedPet = player:FindFirstChild("EquippedPet")
			if equippedPet then
				equippedPet.Value = petName
				
				-- 펫의 속도 보너스 적용
				local petData = nil
				for _, pet in pairs(PetDatabase) do
					if pet.Name == petName then
						petData = pet
						break
					end
				end
				
				if petData then
					local character = player.Character
					if character then
						local humanoid = character:FindFirstChild("Humanoid")
						if humanoid then
							-- 근육 레벨에 따른 기본 속도에 펫 보너스 추가
							local stats = player:FindFirstChild("Stats")
							if stats then
								local muscleLevel = stats:FindFirstChild("MuscleLevel")
								if muscleLevel then
									local baseSpeed = 16 + (muscleLevel.Value - 1) * 2
									humanoid.WalkSpeed = baseSpeed * petData.Speed
								end
							end
						end
					end
				end
				
				print(player.Name .. " equipped " .. petName)
			end
		end
		
	elseif action == "GetPetList" then
		-- 펫 목록 요청 - 클라이언트에게 펫 데이터베이스 전송
		PetShopEvent:FireClient(player, "PetListResponse", PetDatabase)
	end
end)
