--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 87f68b37dc0eb6feef5938be707ae10161b14e961217e2a4f66d8a5f1a340f75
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
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(90876561,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 卫兵骑士
if not c then error("AddCard failed: 90876561") end
c=Debug.AddCard(64788463,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 国王骑士
if not c then error("AddCard failed: 64788463") end
c=Debug.AddCard(29062925,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 绘札融合
if not c then error("AddCard failed: 29062925") end
c=Debug.AddCard(6150044,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 天位骑士
if not c then error("AddCard failed: 6150044") end
c=Debug.AddCard(25652259,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 王后骑士
if not c then error("AddCard failed: 25652259") end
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
c=Debug.AddCard(14558127,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灰流丽
if not c then error("AddCard failed: 14558127") end
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
