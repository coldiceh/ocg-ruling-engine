--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 669c4b6212ce8b6103915ffe1c2cbd664821c03f4a90e1ed26907df305d96b7f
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
c=Debug.AddCard(59575539,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 天眼通
if not c then error("AddCard failed: 59575539") end
c=Debug.AddCard(63977008,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 废品同调士
if not c then error("AddCard failed: 63977008") end
c=Debug.AddCard(21516908,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 高速疾行机人 马赫羽子板
if not c then error("AddCard failed: 21516908") end
c=Debug.AddCard(50321796,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 冰结界之龙 光枪龙
if not c then error("AddCard failed: 50321796") end
c=Debug.AddCard(78161960,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 抗拒苏生
if not c then error("AddCard failed: 78161960") end
placed[0]["s0"]=c
c=Debug.AddCard(78161960,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 抗拒苏生
if not c then error("AddCard failed: 78161960") end
placed[0]["s1"]=c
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
c=Debug.AddCard(69247929,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 基因狼人
if not c then error("AddCard failed: 69247929") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
