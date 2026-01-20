# 빠른 시작 가이드

## 🚀 5분 안에 게임 시작하기

### 1단계: Roblox Studio에서 새 프로젝트 생성
1. Roblox Studio 실행
2. "Baseplate" 템플릿 선택
3. 프로젝트 열기

### 2단계: 게임 맵 자동 생성
1. **Workspace** 우클릭 → "Insert Object" → "Script"
2. 스크립트에 `Workspace/GenerateCourts.lua` 코드 복사
3. 스크립트 실행 (우클릭 → "Run Script")
4. 배드민턴 코트 3개와 체크포인트 4개가 자동 생성됨
5. 스크립트 삭제 (더 이상 필요 없음)

### 3단계: 서버 스크립트 추가
**ServerScriptService**에 다음 스크립트들을 추가:

#### PlayerDataManager.lua
```lua
-- ServerScriptService/PlayerDataManager.lua 내용 복사
```

#### LapCounter.lua
```lua
-- ServerScriptService/LapCounter.lua 내용 복사
```

#### MuscleTraining.lua
```lua
-- ServerScriptService/MuscleTraining.lua 내용 복사
```

#### PetShop.lua
```lua
-- ServerScriptService/PetShop.lua 내용 복사
```

### 4단계: 데이터 모듈 추가
**ReplicatedStorage**에 ModuleScript 추가:
- 이름: **PetData**
- 내용: `ReplicatedStorage/PetData.lua` 복사

### 5단계: UI 설정 (간단 버전)
1. **StarterGui** 우클릭 → "Insert Object" → "ScreenGui"
2. ScreenGui 안에:
   - **TextButton** 추가 (이름: ShopButton)
     - Position: `{0.9, 0},{0.1, 0}`
     - Size: `{0, 100},{0, 50}`
     - Text: "펫 상점"
   - **Frame** 추가 (이름: MainFrame)
     - Position: `{0.25, 0},{0.2, 0}`
     - Size: `{0, 500},{0, 400}`
     - Visible: false
   - MainFrame 안에:
     - **TextButton** (이름: CloseButton)
       - Position: `{0.9, 0},{0, 0}`
       - Size: `{0, 50},{0, 30}`
       - Text: "X"
     - **ScrollingFrame** (이름: PetListFrame)
       - Position: `{0, 10},{0, 40}`
       - Size: `{1, -20},{1, -50}`
3. ScreenGui에 **LocalScript** 추가
   - `StarterGui/PetShopGui.lua` 코드 복사

### 6단계: 테스트!
1. 상단의 ▶️ "Play" 버튼 클릭
2. WASD로 이동하여 체크포인트를 순서대로 통과
3. 한바퀴 완주 시 트로피 10개 획득
4. 우측 상단 "펫 상점" 버튼으로 펫 구매

---

## 📋 체크리스트

설치 완료 확인:
- [ ] 배드민턴 코트 3개 생성됨
- [ ] 체크포인트 4개 생성됨 (Workspace/Checkpoints 폴더 안)
- [ ] ServerScriptService에 4개의 스크립트 추가됨
- [ ] ReplicatedStorage에 PetData 모듈 추가됨
- [ ] StarterGui에 펫 상점 UI 생성됨
- [ ] 게임 테스트 성공

---

## 🎮 게임 플레이 방법

1. **달리기**: WASD 또는 화살표 키
2. **카메라**: 마우스 드래그
3. **체크포인트**: 파란색 네온 블록을 순서대로 통과
4. **한바퀴 완주**: 모든 체크포인트를 순서대로 통과하면 트로피 10개 획득
5. **근육 레벨업**: 완주할수록 경험치가 쌓여 자동으로 속도 증가
6. **펫 구매**: 우측 상단 "펫 상점" 버튼 클릭 → 트로피로 구매

---

## 💡 팁

- 처음에는 속도가 느리지만 계속 달리면 빨라집니다!
- 트로피 50개부터 첫 펫(강아지)을 살 수 있습니다
- 펫을 장착하면 속도가 더 빨라집니다
- 드래곤은 가장 비싸지만 속도가 50% 증가합니다!

**즐거운 게임 되세요! 🏃‍♂️💨**
