--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c32a6a4e0a8e2aed4e90250e8a43488d8bff37583daf3f528814ae4abcdf9a6b
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,4000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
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
c=Debug.AddCard(86532744,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 闪光No.39 希望皇 霍普一
if not c then error("AddCard failed: 86532744") end
placed[1]["m0"]=c
t=Debug.AddCard(1184620,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(3134241,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 飞螳螂
if not t then error("overlay AddCard failed: 3134241") end
t=Debug.AddCard(3606209,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 狩魂者
if not t then error("overlay AddCard failed: 3606209") end
-- P1 (core player 0)
c=Debug.AddCard(5053103,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 牛头人
if not c then error("AddCard failed: 5053103") end
c=Debug.AddCard(2906250,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 捕猎蛇
if not c then error("AddCard failed: 2906250") end
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(89631139,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(30459350,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 王宫的铁壁
if not c then error("AddCard failed: 30459350") end
placed[0]["s0"]=c
c=Debug.AddCard(83764718,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 死者苏生
if not c then error("AddCard failed: 83764718") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
