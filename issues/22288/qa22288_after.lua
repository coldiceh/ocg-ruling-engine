--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d2dedbb2b089d9059c0f7b6ae0497872513715b9ac03254e603ff7fa7d89cea3
  seed: 7  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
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
c=Debug.AddCard(74069667,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck DDD 坏薙王 深渊末日神
if not c then error("AddCard failed: 74069667") end
c=Debug.AddCard(92536468,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck DDD 反骨王 列奥尼达
if not c then error("AddCard failed: 92536468") end
c=Debug.AddCard(23434538,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 增殖的G
if not c then error("AddCard failed: 23434538") end
c=Debug.AddCard(9024198,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra DDD 深渊王 比尔伽美斯
if not c then error("AddCard failed: 9024198") end
c=Debug.AddCard(19302550,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 DD 魔导贤者 牛顿
if not c then error("AddCard failed: 19302550") end
placed[0]["m0"]=c
c=Debug.AddCard(74605254,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 DD 魔导贤者 伽利莱
if not c then error("AddCard failed: 74605254") end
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
c=Debug.AddCard(46918794,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 火炎地狱
if not c then error("AddCard failed: 46918794") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
