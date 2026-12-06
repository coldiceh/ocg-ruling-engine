--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8ecf820d104dd92685869b6c1c5c53a5bf45d911c97807bc1421ad3c11b8291a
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(64500000,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck Z-金属履带
if not c then error("AddCard failed: 64500000") end
c=Debug.AddCard(66399653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 同盟格纳库
if not c then error("AddCard failed: 66399653") end
c=Debug.AddCard(65622692,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave Y-龙头
if not c then error("AddCard failed: 65622692") end
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
Debug.ReloadFieldEnd()
