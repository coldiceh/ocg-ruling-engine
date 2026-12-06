--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ca25d9555e3ee73359e5b57600cad0bd44b228953eb109632b5e67bed9205679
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
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m1"]=c
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,2,POS_FACEDOWN_DEFENSE,true) -- monster zone 2 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m2"]=c
c=Debug.AddCard(99795159,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 鬼计之馆
if not c then error("AddCard failed: 99795159") end
-- P1 (core player 0)
c=Debug.AddCard(2468169,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 封印师 明晴
if not c then error("AddCard failed: 2468169") end
c=Debug.AddCard(2468169,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 封印师 明晴
if not c then error("AddCard failed: 2468169") end
c=Debug.AddCard(2468169,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 封印师 明晴
if not c then error("AddCard failed: 2468169") end
c=Debug.AddCard(41517789,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 星态龙
if not c then error("AddCard failed: 41517789") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_SYNCHRO,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
