--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 9ca01b88e66a7dae0ed74de73570c3328b0cba50f7df4e375b44e6cf68e41281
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
c=Debug.AddCard(71279983,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 超级运动员 无畏扣篮手
if not c then error("AddCard failed: 71279983") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
c=Debug.AddCard(98229575,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 超级运动员 四分卫球员
if not c then error("AddCard failed: 98229575") end
placed[0]["m3"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(4906301,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 死灵守卫者
if not c then error("AddCard failed: 4906301") end
Debug.ReloadFieldEnd()
