-- 배드민턴 코트 자동 생성 스크립트
-- Workspace에서 실행하여 3개의 배드민턴 코트와 체크포인트를 자동으로 생성

local Workspace = game:GetService("Workspace")

-- 기존 코트와 체크포인트 제거 (재생성 시)
if Workspace:FindFirstChild("BadmintonCourts") then
	Workspace.BadmintonCourts:Destroy()
end
if Workspace:FindFirstChild("Checkpoints") then
	Workspace.Checkpoints:Destroy()
end

-- 코트 폴더 생성
local courtsFolder = Instance.new("Folder")
courtsFolder.Name = "BadmintonCourts"
courtsFolder.Parent = Workspace

-- 체크포인트 폴더 생성
local checkpointsFolder = Instance.new("Folder")
checkpointsFolder.Name = "Checkpoints"
checkpointsFolder.Parent = Workspace

-- 3개의 배드민턴 코트 생성
for i = 1, 3 do
	local court = Instance.new("Part")
	court.Name = "Court" .. i
	court.Size = Vector3.new(20, 0.5, 40)
	court.Position = Vector3.new((i - 2) * 25, 0.25, 0)
	court.Anchored = true
	court.BrickColor = BrickColor.new("Bright green")
	court.Material = Enum.Material.Grass
	court.Parent = courtsFolder
	
	-- 코트 경계선
	local line1 = Instance.new("Part")
	line1.Size = Vector3.new(20.5, 0.6, 0.5)
	line1.Position = Vector3.new((i - 2) * 25, 0.3, 20)
	line1.Anchored = true
	line1.BrickColor = BrickColor.new("White")
	line1.Parent = courtsFolder
	
	local line2 = Instance.new("Part")
	line2.Size = Vector3.new(20.5, 0.6, 0.5)
	line2.Position = Vector3.new((i - 2) * 25, 0.3, -20)
	line2.Anchored = true
	line2.BrickColor = BrickColor.new("White")
	line2.Parent = courtsFolder
	
	local line3 = Instance.new("Part")
	line3.Size = Vector3.new(0.5, 0.6, 40)
	line3.Position = Vector3.new((i - 2) * 25 + 10, 0.3, 0)
	line3.Anchored = true
	line3.BrickColor = BrickColor.new("White")
	line3.Parent = courtsFolder
	
	local line4 = Instance.new("Part")
	line4.Size = Vector3.new(0.5, 0.6, 40)
	line4.Position = Vector3.new((i - 2) * 25 - 10, 0.3, 0)
	line4.Anchored = true
	line4.BrickColor = BrickColor.new("White")
	line4.Parent = courtsFolder
end

-- 트랙 둘레 (코트들을 둘러싸는 타원형 경로)
-- 체크포인트 위치 계산 (타원형)
local trackCenterX = 0
local trackCenterZ = 0
local trackRadiusX = 50 -- 가로 반지름
local trackRadiusZ = 35 -- 세로 반지름

-- 4개의 체크포인트를 타원형으로 배치
for i = 1, 4 do
	local angle = (i - 1) * (math.pi * 2 / 4) -- 90도씩 회전
	local x = trackCenterX + trackRadiusX * math.cos(angle)
	local z = trackCenterZ + trackRadiusZ * math.sin(angle)
	
	local checkpoint = Instance.new("Part")
	checkpoint.Name = "Checkpoint" .. i
	checkpoint.Size = Vector3.new(8, 10, 8)
	checkpoint.Position = Vector3.new(x, 5, z)
	checkpoint.Anchored = true
	checkpoint.CanCollide = false
	checkpoint.Transparency = 0.5
	checkpoint.BrickColor = BrickColor.new("Bright blue")
	checkpoint.Material = Enum.Material.Neon
	checkpoint.Parent = checkpointsFolder
	
	-- 체크포인트 번호 표시
	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 100, 0, 50)
	billboard.Adornee = checkpoint
	billboard.AlwaysOnTop = true
	billboard.Parent = checkpoint
	
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.Text = "Checkpoint " .. i
	textLabel.TextScaled = true
	textLabel.BackgroundTransparency = 1
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.Font = Enum.Font.GothamBold
	textLabel.Parent = billboard
end

-- 스폰 위치 설정 (첫 번째 체크포인트 근처)
local spawn = Workspace:FindFirstChildOfClass("SpawnLocation")
if spawn then
	spawn.Position = Vector3.new(trackRadiusX, 0.5, 0)
else
	spawn = Instance.new("SpawnLocation")
	spawn.Position = Vector3.new(trackRadiusX, 0.5, 0)
	spawn.Size = Vector3.new(10, 1, 10)
	spawn.Anchored = true
	spawn.BrickColor = BrickColor.new("Bright green")
	spawn.Parent = Workspace
end

print("배드민턴 코트와 체크포인트가 생성되었습니다!")
