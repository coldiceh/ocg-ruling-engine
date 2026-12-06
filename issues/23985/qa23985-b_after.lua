--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a13f9f46d1b8f04c3131e81655d187037058bb04c44ae90559a1b506e3af088c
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(6351147,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 事务回滚
if not c then error("AddCard failed: 6351147") end
placed[0]["s0"]=c
c=Debug.AddCard(23924608,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 沙尘之大风暴
if not c then error("AddCard failed: 23924608") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(23924608,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 沙尘之大风暴
if not c then error("AddCard failed: 23924608") end
c=Debug.AddCard(83968380,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(41587307,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 折断的竹光
if not c then error("AddCard failed: 41587307") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
