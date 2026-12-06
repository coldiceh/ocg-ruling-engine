--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0299c476c5c048356d0901b904ff42d8dafb9831966ef2d81805aedb15e92ed3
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
c=Debug.AddCard(2273734,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 星因士 河鼓二
if not c then error("AddCard failed: 2273734") end
c=Debug.AddCard(2273734,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 星因士 河鼓二
if not c then error("AddCard failed: 2273734") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(58858807,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星骑士 星圣商神杖使
if not c then error("AddCard failed: 58858807") end
-- P1 (core player 1)
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(549481,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(43237273,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 新空间侠·黑暗豹
if not c then error("AddCard failed: 43237273") end
Debug.ReloadFieldEnd()
