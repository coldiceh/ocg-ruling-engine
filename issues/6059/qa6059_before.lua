--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 779f8e08ec4054a80626e783aff3a9dabc0a0154dc26253aae7339aa9e8f629d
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
c=Debug.AddCard(19230407,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 给死者的供物
if not c then error("AddCard failed: 19230407") end
c=Debug.AddCard(72053645,1,1,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 气象报告员
if not c then error("AddCard failed: 72053645") end
placed[1]["m0"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
c=Debug.AddCard(74131780,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 流氓佣兵部队
if not c then error("AddCard failed: 74131780") end
placed[1]["m2"]=c
c=Debug.AddCard(27822206,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 几星霜
if not c then error("AddCard failed: 27822206") end
placed[1]["s0"]=c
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
c=Debug.AddCard(51275027,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 不幸的美少女
if not c then error("AddCard failed: 51275027") end
placed[0]["m0"]=c
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m1"]=c
c=Debug.AddCard(72302403,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 光之护封剑
if not c then error("AddCard failed: 72302403") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
