--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e1f21cd4f2a204f549c7ab2fb9bf2339c243874746646d5eb281e65c64fd7c80
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,20000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(5758500,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魂之解放
if not c then error("AddCard failed: 5758500") end
c=Debug.AddCard(46130346,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 火球
if not c then error("AddCard failed: 46130346") end
c=Debug.AddCard(44968687,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 传说的渔人三世
if not c then error("AddCard failed: 44968687") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
c=Debug.AddCard(44968687,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 传说的渔人三世
if not c then error("AddCard failed: 44968687") end
placed[0]["m3"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2118022,1,1,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 兵主部
if not c then error("AddCard failed: 2118022") end
Debug.ReloadFieldEnd()
