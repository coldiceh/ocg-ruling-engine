--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 765ce9d547a13f783e4b0736b137f913d12881aa8c3f3d60da9ec8ab5342085c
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
c=Debug.AddCard(31425736,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 奶油蛋糕杯猫☆味美喵
if not c then error("AddCard failed: 31425736") end
c=Debug.AddCard(55863245,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 龙子
if not c then error("AddCard failed: 55863245") end
c=Debug.AddCard(21915012,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 垒球小爱神
if not c then error("AddCard failed: 21915012") end
c=Debug.AddCard(97268402,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
placed[0]["m0"]=c
c=Debug.AddCard(756652,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 多隆
if not c then error("AddCard failed: 756652") end
placed[0]["m1"]=c
c=Debug.AddCard(30581601,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 味美喵★点心抓取猫
if not c then error("AddCard failed: 30581601") end
placed[0]["m5"]=c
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
