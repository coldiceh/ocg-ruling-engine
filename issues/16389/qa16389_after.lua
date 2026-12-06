--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 751ccbaafc101a7e68bcad2a7d67d215ce6224e7b5706f9688cff9b2555c0443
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
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(3134241,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(41141943,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 超重武者 飞脚-Q
if not c then error("AddCard failed: 41141943") end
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
c=Debug.AddCard(3606209,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(97268402,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
placed[1]["m0"]=c
c=Debug.AddCard(24508238,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
placed[1]["m1"]=c
c=Debug.AddCard(44287299,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 传说的剑豪 正树
if not c then error("AddCard failed: 44287299") end
placed[1]["m2"]=c
c=Debug.AddCard(34460851,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 火焰操纵者
if not c then error("AddCard failed: 34460851") end
placed[1]["m3"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
