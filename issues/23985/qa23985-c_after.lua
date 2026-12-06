--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a11d3b653034a0a2ce0f5077edafc9e999ccb74b3ea0c98e316cdc8412da6958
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
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(43986064,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 巨星坠
if not c then error("AddCard failed: 43986064") end
c=Debug.AddCard(65884091,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 入魔死神 塔那托斯
if not c then error("AddCard failed: 65884091") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1184620,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(32864,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 第13人的埋葬者
if not t then error("overlay AddCard failed: 32864") end
Debug.ReloadFieldEnd()
