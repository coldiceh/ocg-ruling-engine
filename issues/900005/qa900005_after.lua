--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3e5f1d89f7bb98f26a6f26071593f122728e988611d5ef942643d21670be0e3c
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(549481,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(33537328,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 地缚神 库西略
if not c then error("AddCard failed: 33537328") end
c=Debug.AddCard(95136979,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 破械式鬼 萨拉
if not c then error("AddCard failed: 95136979") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_NORMAL,LOCATION_HAND)
c=Debug.AddCard(549481,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 硬毛鼠
if not c then error("AddCard failed: 549481") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_NORMAL,LOCATION_HAND)
-- P1 (core player 1)
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
Debug.ReloadFieldEnd()
