--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d863f2839cfa2ab64cf310cc94b7948307347525cb3699de38ce6a23f1c72dde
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
c=Debug.AddCard(28004531,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 空牙团的载货 雷克斯
if not c then error("AddCard failed: 28004531") end
c=Debug.AddCard(93850652,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 空牙团的剑士 比特
if not c then error("AddCard failed: 93850652") end
c=Debug.AddCard(31467949,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 空牙团的飞哨 锐康
if not c then error("AddCard failed: 31467949") end
c=Debug.AddCard(1527418,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 空牙团的睿智 薇兹
if not c then error("AddCard failed: 1527418") end
c=Debug.AddCard(45819647,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 神圣魔皇后 塞勒涅
if not c then error("AddCard failed: 45819647") end
c=Debug.AddCard(66023650,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 空牙团的大义 福尔戈
if not c then error("AddCard failed: 66023650") end
c=Debug.AddCard(50366775,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 格式弹涂鱼
if not c then error("AddCard failed: 50366775") end
placed[0]["m0"]=c
c=Debug.AddCard(36521307,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 斩机 圆武
if not c then error("AddCard failed: 36521307") end
placed[0]["m1"]=c
c=Debug.AddCard(549481,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 硬毛鼠
if not c then error("AddCard failed: 549481") end
placed[0]["m2"]=c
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
