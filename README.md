# 로블록스 배드민턴 코트 달리기 게임 가이드

## 🎮 게임 개요
플레이어가 3개의 배드민턴 코트 주위를 달리며 트로피를 모으고, 근육을 키워 더 빨리 달리며, 펫을 구매하는 게임입니다.

## 📁 프로젝트 구조

```
rob/
├── ServerScriptService/           # 서버 스크립트
│   ├── PlayerDataManager.lua     # 플레이어 데이터 관리
│   ├── LapCounter.lua            # 랩 카운터 (한바퀴 감지)
│   ├── MuscleTraining.lua        # 근육 훈련 시스템
│   └── PetShop.lua               # 펫 상점 서버 로직
├── ReplicatedStorage/             # 공유 데이터
│   └── PetData.lua               # 펫 데이터베이스
├── StarterGui/                    # UI 스크립트
│   └── PetShopGui.lua            # 펫 상점 GUI
└── Workspace/                     # 게임 월드 오브젝트
```

## 🛠️ Roblox Studio 설치 및 설정

### 1. Roblox Studio 설치
1. [Roblox 웹사이트](https://www.roblox.com)에 접속
2. 계정 생성 또는 로그인
3. "Create" 탭에서 "Start Creating" 클릭
4. Roblox Studio 다운로드 및 설치

### 2. 새 게임 프로젝트 생성
1. Roblox Studio 실행
2. "New" 탭에서 "Baseplate" 템플릿 선택
3. 프로젝트 생성

## 🏗️ 게임 맵 설정

### 1. 배드민턴 코트 만들기
1. **Workspace**에서 Part를 3개 생성 (각 코트용)
2. 각 Part의 크기를 조정하여 배드민턴 코트 모양으로 만들기:
   - Size: `Vector3.new(20, 0.5, 40)` (가로 20, 세로 0.5, 깊이 40)
3. 코트들을 일렬로 배치
4. 색상을 초록색으로 변경하여 코트처럼 보이게 설정

### 2. 달리기 트랙 설정
1. **Workspace**에 새 Folder를 만들고 이름을 "**Checkpoints**"로 설정
2. Part를 생성하여 체크포인트로 사용:
   - 체크포인트 1: 시작 지점
   - 체크포인트 2: 1/4 지점
   - 체크포인트 3: 1/2 지점
   - 체크포인트 4: 3/4 지점
3. 각 Part의 이름을 "**Checkpoint1**", "**Checkpoint2**", "**Checkpoint3**", "**Checkpoint4**"로 설정
4. 각 체크포인트의 Properties에서:
   - **CanCollide**: false (플레이어가 통과할 수 있도록)
   - **Transparency**: 0.5 (반투명하게)
   - **Color**: 파란색
5. 모든 체크포인트를 **Checkpoints** 폴더 안으로 이동

### 3. 스폰 포인트 설정
1. **Workspace**에서 기본 SpawnLocation을 Checkpoint1 근처로 이동
2. 또는 새로운 SpawnLocation을 추가

## 💻 스크립트 설치 방법

### ServerScriptService 스크립트
1. **Explorer** 패널에서 **ServerScriptService** 우클릭
2. "Insert Object" → "Script" 선택
3. Script 이름을 변경 (예: PlayerDataManager)
4. 스크립트를 더블클릭하여 열기
5. 제공된 코드를 복사하여 붙여넣기
6. 나머지 서버 스크립트들도 같은 방법으로 추가:
   - `PlayerDataManager.lua`
   - `LapCounter.lua`
   - `MuscleTraining.lua`
   - `PetShop.lua`

### ReplicatedStorage 스크립트
1. **Explorer**에서 **ReplicatedStorage** 우클릭
2. "Insert Object" → "ModuleScript" 선택
3. 이름을 "PetData"로 변경
4. 제공된 `PetData.lua` 코드를 붙여넣기

### StarterGui 설정
1. **StarterGui** 우클릭 → "Insert Object" → "ScreenGui" 선택
2. ScreenGui 안에 다음 UI 요소들을 생성:

#### ShopButton (상점 열기 버튼)
- ScreenGui 우클릭 → "Insert Object" → "TextButton"
- 이름: **ShopButton**
- Properties 설정:
  - Position: `UDim2.new(0.9, 0, 0.1, 0)`
  - Size: `UDim2.new(0, 100, 0, 50)`
  - Text: "펫 상점"
  - BackgroundColor3: 주황색

#### MainFrame (메인 상점 창)
- ScreenGui 우클릭 → "Insert Object" → "Frame"
- 이름: **MainFrame**
- Properties 설정:
  - Position: `UDim2.new(0.25, 0, 0.2, 0)`
  - Size: `UDim2.new(0, 500, 0, 400)`
  - BackgroundColor3: 회색
  - Visible: false (초기에는 숨김)

#### CloseButton (닫기 버튼)
- MainFrame 우클릭 → "Insert Object" → "TextButton"
- 이름: **CloseButton**
- Properties 설정:
  - Position: `UDim2.new(0.9, 0, 0, 0)`
  - Size: `UDim2.new(0, 50, 0, 30)`
  - Text: "X"
  - BackgroundColor3: 빨간색

#### PetListFrame (펫 목록 프레임)
- MainFrame 우클릭 → "Insert Object" → "ScrollingFrame"
- 이름: **PetListFrame**
- Properties 설정:
  - Position: `UDim2.new(0, 10, 0, 40)`
  - Size: `UDim2.new(1, -20, 1, -50)`
  - CanvasSize: `UDim2.new(0, 0, 0, 400)`

#### LocalScript 추가
- ScreenGui 우클릭 → "Insert Object" → "LocalScript"
- 제공된 `PetShopGui.lua` 코드를 붙여넣기

## 🧪 테스트 방법

### 로컬 테스트 (혼자 테스트)
1. Roblox Studio 상단의 **"Play"** 버튼 클릭 (▶️)
2. 플레이어로 게임을 플레이하며 기능 확인:
   - 달리기 (WASD 또는 화살표 키)
   - 체크포인트 통과
   - 한바퀴 완주 시 트로피 획득 확인
   - 리더보드에서 Laps와 Trophies 확인
   - 펫 상점 열기 (우측 상단 버튼)
   - 펫 구매 테스트
3. **"Stop"** 버튼으로 테스트 종료

### 멀티플레이어 테스트
1. 상단 메뉴에서 **"Test"** 탭 클릭
2. **"Players"** 드롭다운에서 플레이어 수 선택 (예: 2, 4, 6)
3. **"Start"** 버튼 클릭
4. 여러 창이 열리며 멀티플레이어 시뮬레이션 가능

### 디버깅
1. **"View"** 탭 → **"Output"** 활성화
2. Output 창에서 print 메시지와 에러 확인
3. **"View"** 탭 → **"Explorer"** 및 **"Properties"** 확인

## 🚀 게임 배포 (릴리즈)

### 1. 게임 저장
1. **"File"** → **"Save to Roblox"** 클릭
2. 게임 이름 입력: "Badminton Court Runner"
3. 설명 작성
4. **"Save"** 클릭

### 2. 게임 설정
1. **"Home"** 탭 → **"Game Settings"** 클릭
2. **"Basic Info"** 탭에서:
   - 게임 이름 확인
   - 설명 작성
   - 장르: Sports
   - 최대 플레이어 수: 10-20
3. **"Icon"** 업로드 (512x512 PNG)
4. **"Thumbnails"** 업로드 (게임 스크린샷)

### 3. 게임 퍼블리시
1. **"File"** → **"Publish to Roblox"**
2. 또는 **"Home"** 탭 → **"Publish to Roblox"** 버튼
3. 게임이 Roblox 서버에 업로드됩니다

### 4. 게임 공개 설정
1. Roblox 웹사이트에서 [Create](https://create.roblox.com) 페이지 접속
2. "Creations" → "Experiences" 선택
3. 게임을 찾아 클릭
4. **"Configure Experience"** 클릭
5. **"Access"** 탭에서:
   - **Public**: 모든 사람이 플레이 가능
   - **Private**: 초대받은 사람만 플레이
   - **Friends**: 친구만 플레이
6. 설정 저장

### 5. 게임 업데이트
- 게임을 수정한 후 다시 **"Publish to Roblox"** 클릭하면 자동으로 업데이트됩니다

## 🎯 게임 기능 상세 설명

### 근육 트레이닝 시스템
- 한바퀴 완주 시 근육 경험치 5 획득
- 레벨업 시 이동 속도 증가:
  - 레벨 1: 16 속도
  - 레벨 2: 18 속도
  - 레벨 3: 20 속도
  - 계속 증가...

### 트로피 시스템
- 한바퀴 완주 시 트로피 10개 획득
- 트로피로 펫 구매 가능

### 펫 시스템
펫들과 가격:
- **Dog** (강아지): 50 트로피, 속도 +10%
- **Cat** (고양이): 100 트로피, 속도 +15%
- **Rabbit** (토끼): 200 트로피, 속도 +20%
- **Horse** (말): 500 트로피, 속도 +30%
- **Dragon** (드래곤): 1000 트로피, 속도 +50%

## 🔧 문제 해결

### 체크포인트가 작동하지 않을 때
1. Workspace에 "Checkpoints" 폴더가 있는지 확인
2. 체크포인트 이름이 "Checkpoint1", "Checkpoint2" 등으로 정확히 설정되었는지 확인
3. 체크포인트의 CanCollide가 false로 설정되었는지 확인

### 펫 상점이 열리지 않을 때
1. StarterGui에 ScreenGui가 올바르게 설정되었는지 확인
2. ReplicatedStorage에 PetShopEvent가 생성되었는지 확인 (PetShop.lua 실행 시 자동 생성)
3. Output 창에서 에러 메시지 확인

### 속도가 증가하지 않을 때
1. MuscleTraining.lua가 ServerScriptService에 있는지 확인
2. Output 창에서 레벨업 메시지 확인
3. 플레이어의 Stats 폴더에 MuscleLevel과 MuscleXP가 생성되었는지 확인

## 📝 추가 개선 아이디어
1. 다양한 코트 디자인 (색상, 패턴)
2. 더 많은 펫 종류 추가
3. 리더보드에 순위 시스템
4. 데일리 퀘스트 시스템
5. 특별 이벤트 (더블 트로피 이벤트 등)
6. 친구 초대 보상
7. VIP 패스 (게임 패스)
8. 데이터 저장 (DataStore 사용)

## 🎓 학습 리소스
- [Roblox Developer Hub](https://create.roblox.com/docs)
- [Roblox Lua 튜토리얼](https://create.roblox.com/docs/tutorials/scripting/basic-scripting)
- [Roblox 커뮤니티 포럼](https://devforum.roblox.com)

---

**좋은 게임 만드세요! 🎮**
