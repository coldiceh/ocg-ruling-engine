--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ca856d08131aaaf8d6538009873e4da27fd45af51d5f670c8518a15c2153a210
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
c=Debug.AddCard(35199656,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 淘气仙星·曼珠诗华
if not c then error("AddCard failed: 35199656") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(26674724,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 光枪龙之影灵衣
if not c then error("AddCard failed: 26674724") end
c=Debug.AddCard(96729612,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 仪式的准备
if not c then error("AddCard failed: 96729612") end
c=Debug.AddCard(55761792,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 混沌的仪式
if not c then error("AddCard failed: 55761792") end
Debug.ReloadFieldEnd()
