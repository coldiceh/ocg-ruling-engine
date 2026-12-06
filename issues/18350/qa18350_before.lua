--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: fe1595f48442b22cb5e60444ba4fe268f73589a8ce667bca240fad7b053a83b1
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
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(23440231,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狱火机·莉莉丝
if not c then error("AddCard failed: 23440231") end
c=Debug.AddCard(14799437,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狱火机·拿玛
if not c then error("AddCard failed: 14799437") end
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(58446973,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 狱火机十进管
if not c then error("AddCard failed: 58446973") end
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(58446973,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 狱火机十进管
if not c then error("AddCard failed: 58446973") end
c=Debug.AddCard(82734805,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 狱火机·提耶拉
if not c then error("AddCard failed: 82734805") end
c=Debug.AddCard(84013237,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
c=Debug.AddCard(29301450,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra S：P小夜骑士
if not c then error("AddCard failed: 29301450") end
c=Debug.AddCard(42110604,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 高速疾行机人 比剑骑手
if not c then error("AddCard failed: 42110604") end
c=Debug.AddCard(96055137,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 狱火机·贝尔芬格
if not c then error("AddCard failed: 96055137") end
placed[0]["m0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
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
c=Debug.AddCard(84013237,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
c=Debug.AddCard(29301450,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra S：P小夜骑士
if not c then error("AddCard failed: 29301450") end
c=Debug.AddCard(42110604,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 高速疾行机人 比剑骑手
if not c then error("AddCard failed: 42110604") end
Debug.ReloadFieldEnd()
