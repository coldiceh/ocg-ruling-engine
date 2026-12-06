--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3885d8b1cb6819091839e526053bde6f498e00f79c76578649b73be2426ff337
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
c=Debug.AddCard(17473466,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狱神影兽-涅瓦红化兽
if not c then error("AddCard failed: 17473466") end
c=Debug.AddCard(10266279,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狱神影精-朱诺白化精
if not c then error("AddCard failed: 10266279") end
c=Debug.AddCard(97556336,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 无垢者 米底乌斯
if not c then error("AddCard failed: 97556336") end
c=Debug.AddCard(69279219,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 我身作盾
if not c then error("AddCard failed: 69279219") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s3"]=c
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
c=Debug.AddCard(83968380,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(97045737,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 圣王的粉碎
if not c then error("AddCard failed: 97045737") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
