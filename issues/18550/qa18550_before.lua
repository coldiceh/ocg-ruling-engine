--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 594e7937bdd9a8f619753965775d9e34fb733dad3d08f8ddbc9072f88c35de0d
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
c=Debug.AddCard(95448692,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 伤害瘦身
if not c then error("AddCard failed: 95448692") end
placed[0]["s1"]=c
c=Debug.AddCard(20281581,0,0,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 娱乐伙伴 飞毯鼯鼠
if not c then error("AddCard failed: 20281581") end
c=Debug.AddCard(14105623,0,0,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone 异色眼霸弧灵摆龙
if not c then error("AddCard failed: 14105623") end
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
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(20403123,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 娱乐伙伴 手艺魔术家
if not c then error("AddCard failed: 20403123") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
