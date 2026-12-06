--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 085ffad3bedbfa07506e105aa1bf138a660c665bb042b187a1e87da68472b208
  seed: 7  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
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
c=Debug.AddCard(96746083,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 真龙皇 阿耆尼马兹德·消灭
if not c then error("AddCard failed: 96746083") end
c=Debug.AddCard(14558127,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 灰流丽
if not c then error("AddCard failed: 14558127") end
placed[0]["m0"]=c
c=Debug.AddCard(54149433,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 炎王兽 大鹏不死鸟
if not c then error("AddCard failed: 54149433") end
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
c=Debug.AddCard(69279219,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 我身作盾
if not c then error("AddCard failed: 69279219") end
c=Debug.AddCard(98956134,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 破坏干扰
if not c then error("AddCard failed: 98956134") end
c=Debug.AddCard(25789292,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
c=Debug.AddCard(3134241,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 飞螳螂
if not c then error("AddCard failed: 3134241") end
Debug.ReloadFieldEnd()
