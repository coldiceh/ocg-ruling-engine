--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ff00fd78bec7a429ba60fb734c092ba6b87ecc19be3f83961bf3dce96036d7ba
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,40000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(33396948,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印的艾克佐迪亚
if not c then error("AddCard failed: 33396948") end
c=Debug.AddCard(70903634,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右腕
if not c then error("AddCard failed: 70903634") end
c=Debug.AddCard(44519536,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左足
if not c then error("AddCard failed: 44519536") end
c=Debug.AddCard(8124921,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右足
if not c then error("AddCard failed: 8124921") end
c=Debug.AddCard(7902349,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左腕
if not c then error("AddCard failed: 7902349") end
c=Debug.AddCard(13893596,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 究极封印神 艾克佐迪奥斯
if not c then error("AddCard failed: 13893596") end
c=Debug.AddCard(14087893,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(23701465,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 原初之种
if not c then error("AddCard failed: 23701465") end
c=Debug.AddCard(23587624,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青天霹雳
if not c then error("AddCard failed: 23587624") end
c=Debug.AddCard(3606209,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(97268402,1,1,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s0"]=c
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
c=Debug.AddCard(72989439,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 混沌战士 -开辟的使者-
if not c then error("AddCard failed: 72989439") end
placed[0]["m0"]=c
c=Debug.AddCard(23205979,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 削魂的死灵
if not c then error("AddCard failed: 23205979") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
