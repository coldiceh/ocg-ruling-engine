--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 53ab14896fe3cf6dcb24bed9cf816f93291b47e38046b3612f6c4e3379a6197c
  seed: 7  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3064425,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 超重武者装留 爆炎
if not c then error("AddCard failed: 3064425") end
c=Debug.AddCard(34496660,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 超重武者 大八-8
if not c then error("AddCard failed: 34496660") end
placed[0]["m0"]=c
-- P1 (core player 1)
c=Debug.AddCard(5053103,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 牛头人
if not c then error("AddCard failed: 5053103") end
c=Debug.AddCard(2906250,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 捕猎蛇
if not c then error("AddCard failed: 2906250") end
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(10426067,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 堕天使 杰胡提
if not c then error("AddCard failed: 10426067") end
c=Debug.AddCard(87990236,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魅惑的堕天使
if not c then error("AddCard failed: 87990236") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
