--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a75c43131721496105b18382ac156757a4dd447d8b1dd18fe68b3789d470dc1e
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
c=Debug.AddCard(12014404,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 我我我枪手
if not c then error("AddCard failed: 12014404") end
c=Debug.AddCard(46412900,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 火山帝皇
if not c then error("AddCard failed: 46412900") end
placed[0]["m0"]=c
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m1"]=c
c=Debug.AddCard(3134241,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 飞螳螂
if not c then error("AddCard failed: 3134241") end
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
c=Debug.AddCard(69680031,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 教导的骑士 弗勒德莉丝
if not c then error("AddCard failed: 69680031") end
c=Debug.AddCard(60303688,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 教导的圣女 艾克莉西娅
if not c then error("AddCard failed: 60303688") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
