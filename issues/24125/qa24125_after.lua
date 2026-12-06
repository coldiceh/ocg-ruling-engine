--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8d5d44986342a94e846c7205938d2a0de6be42d120b0de9da5a368a0e96baca3
  seed: 1  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(94192409,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 强制脱出装置
if not c then error("AddCard failed: 94192409") end
c=Debug.AddCard(12580477,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 雷击
if not c then error("AddCard failed: 12580477") end
c=Debug.AddCard(5318639,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(31786629,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 雷龙
if not c then error("AddCard failed: 31786629") end
c=Debug.AddCard(34124316,0,0,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 电子壶
if not c then error("AddCard failed: 34124316") end
placed[0]["m0"]=c
c=Debug.AddCard(15291624,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 超雷龙-雷龙
if not c then error("AddCard failed: 15291624") end
placed[0]["m1"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(94192409,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 强制脱出装置
if not c then error("AddCard failed: 94192409") end
c=Debug.AddCard(12580477,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 雷击
if not c then error("AddCard failed: 12580477") end
c=Debug.AddCard(5318639,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32807846,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 增援
if not c then error("AddCard failed: 32807846") end
Debug.ReloadFieldEnd()
