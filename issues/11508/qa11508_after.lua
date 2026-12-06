--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d78f3ccb86d31d9eeb307353fc3a45d53b699022f46e441b7b366108d5e0c85e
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
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m0"]=c
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m1"]=c
c=Debug.AddCard(97170107,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 光辉精灵
if not c then error("AddCard failed: 97170107") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(6400512,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 突击兵
if not t then error("overlay AddCard failed: 6400512") end
t=Debug.AddCard(4920010,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 怨念集合体
if not t then error("overlay AddCard failed: 4920010") end
-- P1 (core player 0)
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(102380,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 熔岩魔神
if not c then error("AddCard failed: 102380") end
Debug.ReloadFieldEnd()
