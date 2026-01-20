-- PetShopGui.lua (StarterGui에 있는 ScreenGui 안의 LocalScript)
-- 클라이언트 측 펫 상점 GUI 제어

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- RemoteEvent 찾기
local PetShopEvent = ReplicatedStorage:WaitForChild("PetShopEvent")

-- GUI 요소
local screenGui = script.Parent
local mainFrame = screenGui:WaitForChild("MainFrame")
local shopButton = screenGui:WaitForChild("ShopButton")
local closeButton = mainFrame:WaitForChild("CloseButton")
local petListFrame = mainFrame:WaitForChild("PetListFrame")

local petDatabase = {}

-- 상점 열기/닫기
shopButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	-- 펫 목록 요청
	PetShopEvent:FireServer("GetPetList")
end)

closeButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- 서버로부터 펫 목록 받기
PetShopEvent.OnClientEvent:Connect(function(action, data)
	if action == "PetListResponse" then
		petDatabase = data
		updatePetList()
	end
end)

-- 펫 목록 UI 업데이트
function updatePetList()
	-- 기존 UI 제거
	for _, child in pairs(petListFrame:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	
	-- 펫 목록 생성
	for index, pet in pairs(petDatabase) do
		local petFrame = Instance.new("Frame")
		petFrame.Size = UDim2.new(1, -10, 0, 60)
		petFrame.Position = UDim2.new(0, 5, 0, (index - 1) * 65)
		petFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		petFrame.Parent = petListFrame
		
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(0.4, 0, 1, 0)
		nameLabel.Position = UDim2.new(0, 5, 0, 0)
		nameLabel.Text = pet.Name
		nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		nameLabel.BackgroundTransparency = 1
		nameLabel.TextScaled = true
		nameLabel.Parent = petFrame
		
		local priceLabel = Instance.new("TextLabel")
		priceLabel.Size = UDim2.new(0.3, 0, 1, 0)
		priceLabel.Position = UDim2.new(0.4, 0, 0, 0)
		priceLabel.Text = pet.Price .. " 🏆"
		priceLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
		priceLabel.BackgroundTransparency = 1
		priceLabel.TextScaled = true
		priceLabel.Parent = petFrame
		
		local buyButton = Instance.new("TextButton")
		buyButton.Size = UDim2.new(0.25, -5, 0.8, 0)
		buyButton.Position = UDim2.new(0.72, 0, 0.1, 0)
		buyButton.Text = "Buy"
		buyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
		buyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		buyButton.TextScaled = true
		buyButton.Parent = petFrame
		
		buyButton.MouseButton1Click:Connect(function()
			PetShopEvent:FireServer("BuyPet", pet.Name)
		end)
	end
end

-- 초기 상태: 상점 숨김
mainFrame.Visible = false
