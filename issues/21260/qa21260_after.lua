--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 79952d46585c0e7f00607ad91d6c03adc0e04841d59cac24d1ffb4a3626cd8d6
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
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(79176962,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 旋风机 风神电子人
if not c then error("AddCard failed: 79176962") end
placed[0]["m2"]=c
-- P1 (core player 1)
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
c=Debug.AddCard(4042268,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 岛龟
if not c then error("AddCard failed: 4042268") end
placed[1]["m0"]=c
c=Debug.AddCard(29401950,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 奈落的落穴
if not c then error("AddCard failed: 29401950") end
placed[1]["s0"]=c
c=Debug.AddCard(98045062,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 敌人操纵器
if not c then error("AddCard failed: 98045062") end
placed[1]["s1"]=c
c=Debug.AddCard(53582587,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 激流葬
if not c then error("AddCard failed: 53582587") end
placed[1]["s2"]=c
Debug.ReloadFieldEnd()
