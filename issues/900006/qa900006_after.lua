--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: be0381b883ebea096b2138cb9e0d95e1c3b58f6a7ab15cbaedccdbac1702c35e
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
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(79997591,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 二重巴塞舞姿
if not c then error("AddCard failed: 79997591") end
c=Debug.AddCard(79997591,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 二重巴塞舞姿
if not c then error("AddCard failed: 79997591") end
-- P1 (core player 1)
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(1784619,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 荒野盗龙
if not c then error("AddCard failed: 1784619") end
Debug.ReloadFieldEnd()
