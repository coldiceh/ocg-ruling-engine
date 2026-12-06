--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 10c49eb8c0cbe12bc8ae56816b27ef309e9bfda115262c81399a288b7dc0f868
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
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(6631034,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 冰霜腕龙
if not c then error("AddCard failed: 6631034") end
c=Debug.AddCard(3134241,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(42713844,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 地中族邪界兽·利古钻土蜥
if not c then error("AddCard failed: 42713844") end
c=Debug.AddCard(74822425,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 神影依·舍金纳迦
if not c then error("AddCard failed: 74822425") end
c=Debug.AddCard(16428514,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 地中族导师
if not c then error("AddCard failed: 16428514") end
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
c=Debug.AddCard(58655504,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁采令地精灵
if not c then error("AddCard failed: 58655504") end
Debug.ReloadFieldEnd()
