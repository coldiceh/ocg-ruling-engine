--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2c665f98d12e8a4332a20014368319105bb9021342d9ced4674b5ec6a1dc0be8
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(16178681,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 异色眼灵摆龙
if not c then error("AddCard failed: 16178681") end
c=Debug.AddCard(1516510,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 秘术眼灵摆龙
if not c then error("AddCard failed: 1516510") end
c=Debug.AddCard(16178681,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 异色眼灵摆龙
if not c then error("AddCard failed: 16178681") end
placed[0]["m2"]=c
c=Debug.AddCard(74701381,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA改造手术
if not c then error("AddCard failed: 74701381") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m1"]=c
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m2"]=c
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m3"]=c
Debug.ReloadFieldEnd()
