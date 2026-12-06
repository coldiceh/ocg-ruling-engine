--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 748359ab0cd1d234dfd02319b8e901eb8ffbdecd87ec9f1723f43c03069932dc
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
c=Debug.AddCard(28183605,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 龙骑兵团-指挥官
if not c then error("AddCard failed: 28183605") end
c=Debug.AddCard(13361027,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 龙骑兵团-黑枪龙
if not c then error("AddCard failed: 13361027") end
c=Debug.AddCard(81661951,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 龙骑兵团-士兵
if not c then error("AddCard failed: 81661951") end
placed[0]["m0"]=c
c=Debug.AddCard(23626223,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 苦纹样的土像
if not c then error("AddCard failed: 23626223") end
placed[0]["s1"]=c
c=Debug.AddCard(97120394,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 封魔之矢
if not c then error("AddCard failed: 97120394") end
placed[0]["s2"]=c
c=Debug.AddCard(55144522,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之壶
if not c then error("AddCard failed: 55144522") end
placed[0]["s3"]=c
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
