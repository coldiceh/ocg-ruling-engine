--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 40c3b75373cb2641f1dcee22c412b6e1dc7e4adf810e13d0444438f04febb763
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
c=Debug.AddCard(8794435,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 合成魔兽 加泽特
if not c then error("AddCard failed: 8794435") end
c=Debug.AddCard(71544954,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 巨岩龙
if not c then error("AddCard failed: 71544954") end
c=Debug.AddCard(99785935,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 磁石战士α
if not c then error("AddCard failed: 99785935") end
c=Debug.AddCard(99785935,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 磁石战士α
if not c then error("AddCard failed: 99785935") end
c=Debug.AddCard(58332301,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 邪心英雄 暗黑地魔
if not c then error("AddCard failed: 58332301") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
c=Debug.AddCard(3134241,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 飞螳螂
if not c then error("AddCard failed: 3134241") end
placed[0]["m1"]=c
c=Debug.AddCard(94820406,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 暗黑融合
if not c then error("AddCard failed: 94820406") end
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
Debug.ReloadFieldEnd()
