--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7bf402dac7d66cb7e1076dc7ca7bce3208b0b4e0c6b112b01a2b47a484f5bb9d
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
c=Debug.AddCard(2863439,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 镜子幻象鸟
if not c then error("AddCard failed: 2863439") end
c=Debug.AddCard(40619825,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 恶魔之斧
if not c then error("AddCard failed: 40619825") end
c=Debug.AddCard(80275707,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 道化鸟 欢笑海鹦
if not c then error("AddCard failed: 80275707") end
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
