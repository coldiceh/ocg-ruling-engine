--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7aa491375a1f50e3320c5c63afa09fe847749b549760d74d3aa9547168ed9f2f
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
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(91034681,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔玩具·冒失鬼
if not c then error("AddCard failed: 91034681") end
c=Debug.AddCard(164710,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 小人的恶作剧
if not c then error("AddCard failed: 164710") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(85545073,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔玩具·剪刀熊
if not c then error("AddCard failed: 85545073") end
c=Debug.AddCard(53582587,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 激流葬
if not c then error("AddCard failed: 53582587") end
placed[0]["s0"]=c
c=Debug.AddCard(164710,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 小人的恶作剧
if not c then error("AddCard failed: 164710") end
placed[0]["s2"]=c
Debug.ReloadFieldEnd()
