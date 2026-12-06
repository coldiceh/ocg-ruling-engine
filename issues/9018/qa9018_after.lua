--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7821f9d7d25134c31f9a3a1fbbb222925fbbb8b1471b8df42ff497b0c313df5c
  seed: 1  first player (label): P0  -> core player 0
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(19847532,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 狱火帝皇
if not c then error("AddCard failed: 19847532") end
c=Debug.AddCard(2964201,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 蛋龙
if not c then error("AddCard failed: 2964201") end
c=Debug.AddCard(5388481,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 燃烧士兵
if not c then error("AddCard failed: 5388481") end
c=Debug.AddCard(5464695,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 火炎木人18
if not c then error("AddCard failed: 5464695") end
c=Debug.AddCard(8471389,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 高科技狼
if not c then error("AddCard failed: 8471389") end
c=Debug.AddCard(11813953,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 大型肉畜
if not c then error("AddCard failed: 11813953") end
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m1"]=c
c=Debug.AddCard(14087893,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 月之书
if not c then error("AddCard failed: 14087893") end
placed[0]["s0"]=c
c=Debug.AddCard(5318639,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(53046408,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 非常食
if not c then error("AddCard failed: 53046408") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s2"]=c
Debug.ReloadFieldEnd()
