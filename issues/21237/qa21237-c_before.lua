--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 68f0367179782daee20b2263fb6dca0ab311c69a88d33d8db99bdb77ff621964
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(71133680,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 水精鳞-深渊海仙女
if not c then error("AddCard failed: 71133680") end
c=Debug.AddCard(2483611,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 水之舞女
if not c then error("AddCard failed: 2483611") end
placed[0]["m1"]=c
c=Debug.AddCard(2118022,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 兵主部
if not c then error("AddCard failed: 2118022") end
placed[0]["m2"]=c
c=Debug.AddCard(84650463,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 冰沙怪
if not c then error("AddCard failed: 84650463") end
placed[0]["m3"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(1761063,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
