--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f2990c7861c589936c6418f336d68f0bce506ac6b27218cffdd96d8a18e1780f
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
c=Debug.AddCard(47027714,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 科技属 戟炮手/爆裂体
if not c then error("AddCard failed: 47027714") end
placed[1]["m0"]=c
c=Debug.AddCard(41420027,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 神之宣告
if not c then error("AddCard failed: 41420027") end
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
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(3606209,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(44508094,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星尘龙
if not c then error("AddCard failed: 44508094") end
c=Debug.AddCard(1557341,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 复仇的女战士 罗丝
if not c then error("AddCard failed: 1557341") end
placed[0]["m0"]=c
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m1"]=c
c=Debug.AddCard(30459350,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 王宫的铁壁
if not c then error("AddCard failed: 30459350") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
