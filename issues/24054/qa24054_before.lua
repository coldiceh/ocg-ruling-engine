--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c52088ec2c85bd08a0dc3ef0292baa7d5c8360a1583f291c718cb7f109fba3a7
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
c=Debug.AddCard(19302550,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand DD 魔导贤者 牛顿
if not c then error("AddCard failed: 19302550") end
c=Debug.AddCard(39943352,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 液状巨人 胀流大太郎
if not c then error("AddCard failed: 39943352") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
c=Debug.AddCard(549481,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 硬毛鼠
if not c then error("AddCard failed: 549481") end
placed[0]["m1"]=c
c=Debug.AddCard(55795155,0,0,LOCATION_SZONE,2,POS_FACEUP) -- spell/trap zone 2 灵摆进化
if not c then error("AddCard failed: 55795155") end
placed[0]["s2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s3"]=c
c=Debug.AddCard(15146890,0,0,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 龙脉之魔术师
if not c then error("AddCard failed: 15146890") end
c=Debug.AddCard(51531505,0,0,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone 龙穴之魔术师
if not c then error("AddCard failed: 51531505") end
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
c=Debug.AddCard(41420027,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 神之宣告
if not c then error("AddCard failed: 41420027") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
