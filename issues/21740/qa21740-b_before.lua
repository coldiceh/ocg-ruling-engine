--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: efb6ebbab4c3c5c8accd69c536f3b3d481889c137749e9669e0c1eed61915d3f
  seed: 1  first player (label): P1  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(59604521,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 淘气仙星·施南
if not c then error("AddCard failed: 59604521") end
placed[1]["m2"]=c
-- P1 (core player 0)
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1761063,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(50426119,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 退行手雷破坏者
if not c then error("AddCard failed: 50426119") end
c=Debug.AddCard(32295838,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 数字机灵
if not c then error("AddCard failed: 32295838") end
c=Debug.AddCard(36211150,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 比特机灵
if not c then error("AddCard failed: 36211150") end
Debug.ReloadFieldEnd()
