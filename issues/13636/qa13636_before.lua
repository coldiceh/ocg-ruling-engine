--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1520e2913261afdb2debcf50da2e03ee75b60dde4d2c312a27826827bd93d0a7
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
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1845204,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 简易融合
if not c then error("AddCard failed: 1845204") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(3134241,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(14087893,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(423585,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 召唤僧
if not c then error("AddCard failed: 423585") end
c=Debug.AddCard(17412721,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 旧神 诺登
if not c then error("AddCard failed: 17412721") end
c=Debug.AddCard(82732705,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 技能抽取
if not c then error("AddCard failed: 82732705") end
placed[0]["s0"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s1"]=c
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
Debug.ReloadFieldEnd()
