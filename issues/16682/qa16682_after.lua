--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8dd23bb538c2b9ea5ed5e842a4207ffcc1f7c7ee1c856a64c35d49fa617e21a1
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
c=Debug.AddCard(58481572,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 假面英雄 暗爪
if not c then error("AddCard failed: 58481572") end
placed[0]["m0"]=c
c=Debug.AddCard(1637760,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 升天之刚角笛
if not c then error("AddCard failed: 1637760") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(70095154,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(2311603,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
Debug.ReloadFieldEnd()
