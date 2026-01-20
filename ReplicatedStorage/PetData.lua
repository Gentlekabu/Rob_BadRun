-- PetData.lua
-- ReplicatedStorage에 저장될 펫 데이터 모듈

local PetData = {}

PetData.Pets = {
	{Name = "Dog", Price = 50, Speed = 1.1, Description = "귀여운 강아지"},
	{Name = "Cat", Price = 100, Speed = 1.15, Description = "날렵한 고양이"},
	{Name = "Rabbit", Price = 200, Speed = 1.2, Description = "빠른 토끼"},
	{Name = "Horse", Price = 500, Speed = 1.3, Description = "힘센 말"},
	{Name = "Dragon", Price = 1000, Speed = 1.5, Description = "전설의 드래곤"},
}

return PetData
