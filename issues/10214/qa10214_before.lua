--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ce01e05dacd33754f061c6e8438c8f2b18f448b9638d5d3e2b83c84eb04bae65
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(40941889,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 异热同心武器-阿修罗副腕
if not c then error("AddCard failed: 40941889") end
c=Debug.AddCard(84013237,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(34475451,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 工作列车 红色信号
if not c then error("AddCard failed: 34475451") end
c=Debug.AddCard(24919805,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 无赖特急 蝙蝠列车
if not c then error("AddCard failed: 24919805") end
placed[0]["m0"]=c
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
