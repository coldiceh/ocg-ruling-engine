--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 155b093379765e61e9de0faf021bfbad8bf3c82ab7cf0d3c0f595032825a56fa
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
c=Debug.AddCard(11711438,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 战华史略-三顾礼迎
if not c then error("AddCard failed: 11711438") end
c=Debug.AddCard(33545259,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 战华之孟-曹德
if not c then error("AddCard failed: 33545259") end
c=Debug.AddCard(76416959,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 战华之义-关云
if not c then error("AddCard failed: 76416959") end
placed[0]["m2"]=c
c=Debug.AddCard(33609093,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 战华史略-十万之矢
if not c then error("AddCard failed: 33609093") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m2"]=c
Debug.ReloadFieldEnd()
