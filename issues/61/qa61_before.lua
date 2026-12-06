--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b2151c5623a0fbfb32fdc5011a933a0535edab5e1c2f63c2b6ef32ed49f5acdd
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(43422537,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 二重召唤
if not c then error("AddCard failed: 43422537") end
c=Debug.AddCard(9952083,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 召唤连锁
if not c then error("AddCard failed: 9952083") end
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(5318639,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(4031928,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 心变
if not c then error("AddCard failed: 4031928") end
c=Debug.AddCard(102380,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 熔岩魔神
if not c then error("AddCard failed: 102380") end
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
c=Debug.AddCard(53212882,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 随风旅鸟×雪猫头鹰
if not c then error("AddCard failed: 53212882") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
c=Debug.AddCard(3134241,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 飞螳螂
if not c then error("AddCard failed: 3134241") end
placed[0]["m1"]=c
c=Debug.AddCard(3606209,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 狩魂者
if not c then error("AddCard failed: 3606209") end
placed[0]["m2"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m3"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
