--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0dec552c4a3ac59ed7ae656659ac508dd70bf189cc44b12fccd0e56835e140ff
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
c=Debug.AddCard(69884162,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 次新宇侠
if not c then error("AddCard failed: 69884162") end
c=Debug.AddCard(75141056,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 英雄假面
if not c then error("AddCard failed: 75141056") end
c=Debug.AddCard(69072185,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 无形噬体·虚饰
if not c then error("AddCard failed: 69072185") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(34522216,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 无形噬体·暴食
if not c then error("AddCard failed: 34522216") end
placed[0]["m0"]=c
c=Debug.AddCard(70917315,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 无形噬体·色欲
if not c then error("AddCard failed: 70917315") end
placed[0]["m1"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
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
Debug.ReloadFieldEnd()
