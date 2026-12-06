--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4a28689fe0e6ee12ac9a5612feccffe19de486583d260fd053ceb2a9ae54b545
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
c=Debug.AddCard(25789292,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
c=Debug.AddCard(36898537,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 玄化荷鲁斯龙
if not c then error("AddCard failed: 36898537") end
c=Debug.AddCard(336369,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 薰风松鼠
if not c then error("AddCard failed: 336369") end
placed[0]["m0"]=c
c=Debug.AddCard(39015,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 爆裂狙击手
if not c then error("AddCard failed: 39015") end
placed[0]["m1"]=c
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
c=Debug.AddCard(44818,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 圣夜骑士团·奥比泰尔
if not c then error("AddCard failed: 44818") end
placed[1]["m0"]=c
c=Debug.AddCard(132308,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 六花的白姬
if not c then error("AddCard failed: 132308") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
