--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e015144604a77320d7fac1b1fbf9903b40bf22458c9734f3d1889abbe1508d05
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
c=Debug.AddCard(22702055,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 海
if not c then error("AddCard failed: 22702055") end
c=Debug.AddCard(15248873,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 弹出式翻页
if not c then error("AddCard failed: 15248873") end
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s1"]=c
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
c=Debug.AddCard(48605591,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 终端世界二代
if not c then error("AddCard failed: 48605591") end
placed[1]["s0"]=c
c=Debug.AddCard(295517,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 传说之都 亚特兰蒂斯
if not c then error("AddCard failed: 295517") end
Debug.ReloadFieldEnd()
