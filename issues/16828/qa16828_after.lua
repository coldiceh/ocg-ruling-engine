--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6ceaa29769c2dcef013769f1db31362c89ca7e4e918fba13fd8bae9c7094b743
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
c=Debug.AddCard(68124775,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 东方龙
if not c then error("AddCard failed: 68124775") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_SYNCHRO,LOCATION_EXTRA)
c=Debug.AddCard(2542230,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 真红莲之茧
if not c then error("AddCard failed: 2542230") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(26202165,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 三眼怪
if not c then error("AddCard failed: 26202165") end
c=Debug.AddCard(40640057,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 栗子球
if not c then error("AddCard failed: 40640057") end
placed[1]["m2"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
