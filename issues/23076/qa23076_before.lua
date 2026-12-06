--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 56b7ed10197274ad045ce51e200d2cfac52311d234ba16e300d37fbbc07ce2cc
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
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(11321089,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 守护者·奇美拉
if not c then error("AddCard failed: 11321089") end
placed[0]["m0"]=c
c=Debug.AddCard(32775808,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 恶魔显现
if not c then error("AddCard failed: 32775808") end
placed[0]["m1"]=c
c=Debug.AddCard(36809777,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 兽烈之争
if not c then error("AddCard failed: 36809777") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(30241314,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 大宇宙
if not c then error("AddCard failed: 30241314") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
