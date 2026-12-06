--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e110f0eff866543b9fd07f119f4c2ec1114298ef44710d3ce561b31527826745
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
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(30907810,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔弹恶魔 萨米尔
if not c then error("AddCard failed: 30907810") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_ADVANCE,LOCATION_HAND)
c=Debug.AddCard(67901914,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔弹-无尽内啡肽
if not c then error("AddCard failed: 67901914") end
placed[1]["s0"]=c
c=Debug.AddCard(93356623,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 魔弹-交叉统治者
if not c then error("AddCard failed: 93356623") end
placed[1]["s1"]=c
c=Debug.AddCard(36261276,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 亚空间物质传送装置
if not c then error("AddCard failed: 36261276") end
placed[1]["s2"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s3"]=c
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m2"]=c
Debug.ReloadFieldEnd()
