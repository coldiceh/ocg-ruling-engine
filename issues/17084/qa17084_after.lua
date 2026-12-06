--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a8aa4d156d252bb272c6093987e261dbac52bfeae2b3f78793ecde1961d7d2bd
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
c=Debug.AddCard(2460565,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 冲锋陷阵的队长
if not c then error("AddCard failed: 2460565") end
c=Debug.AddCard(88610708,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 盾牌猛击
if not c then error("AddCard failed: 88610708") end
c=Debug.AddCard(27243130,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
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
c=Debug.AddCard(1362589,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 光子粉碎者
if not c then error("AddCard failed: 1362589") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
