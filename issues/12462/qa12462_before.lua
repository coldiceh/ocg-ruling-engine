--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e6cbe2a9d7dbbda84f033979a3486147d270b1c6a056d4dc3086b88670317c43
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
c=Debug.AddCard(74393852,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 十二兽 猪弓
if not c then error("AddCard failed: 74393852") end
placed[1]["m0"]=c
t=Debug.AddCard(31755044,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 蛇笞
if not t then error("overlay AddCard failed: 31755044") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
t=Debug.AddCard(78872731,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 十二兽 鼠骑
if not t then error("overlay AddCard failed: 78872731") end
c=Debug.AddCard(30241314,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 大宇宙
if not c then error("AddCard failed: 30241314") end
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
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
