--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0d04c69c3980ce2702339f1f2df4ed6db7bc6964fcf68a1354a0396d12299a56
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
c=Debug.AddCard(92125819,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 阿托利斯
if not c then error("AddCard failed: 92125819") end
c=Debug.AddCard(95772051,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔圣骑士 兰斯洛特
if not c then error("AddCard failed: 95772051") end
c=Debug.AddCard(59057152,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 莫德雷德
if not c then error("AddCard failed: 59057152") end
c=Debug.AddCard(59057152,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 莫德雷德
if not c then error("AddCard failed: 59057152") end
c=Debug.AddCard(59057152,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 莫德雷德
if not c then error("AddCard failed: 59057152") end
c=Debug.AddCard(3134241,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 飞螳螂
if not c then error("AddCard failed: 3134241") end
placed[0]["m0"]=c
c=Debug.AddCard(82140600,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 约定之地 -阿瓦隆-
if not c then error("AddCard failed: 82140600") end
placed[0]["s0"]=c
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
c=Debug.AddCard(24508238,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
