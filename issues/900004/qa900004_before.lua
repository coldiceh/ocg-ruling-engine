--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2de5a3a1b57de7b5a1b8df1fe128e7c7d6d4b7c49ce1cab08d1e312c361313a6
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(21844576,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 羽翼侠
if not c then error("AddCard failed: 21844576") end
c=Debug.AddCard(20721928,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 电光侠
if not c then error("AddCard failed: 20721928") end
c=Debug.AddCard(79979666,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 水泡侠
if not c then error("AddCard failed: 79979666") end
c=Debug.AddCard(4206964,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(83121692,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 元素英雄 暴风侠
if not c then error("AddCard failed: 83121692") end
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
