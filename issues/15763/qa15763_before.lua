--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 80cee1dafaf78dcac262c302d802dd311144ce3f0d8ac04753a016a7cab64dde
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
c=Debug.AddCard(70946699,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 炎虎梁山爆
if not c then error("AddCard failed: 70946699") end
placed[1]["s0"]=c
c=Debug.AddCard(28265983,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 干渴之风
if not c then error("AddCard failed: 28265983") end
placed[1]["s1"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
