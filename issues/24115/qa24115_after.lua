--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b9cd8ec909031c25dc397e9ac56fced439684551b7d583dc933da8987aa3a733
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
c=Debug.AddCard(91152256,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32274490,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(55550921,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(32864,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(19665973,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 消战者
if not c then error("AddCard failed: 19665973") end
placed[0]["m3"]=c
c=Debug.AddCard(75953262,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
placed[0]["m4"]=c
c=Debug.AddCard(65889305,0,0,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 阿尔戈☆群星-紫电的堤丢尔
if not c then error("AddCard failed: 65889305") end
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
c=Debug.AddCard(24508238,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
c=Debug.AddCard(55144522,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(9753964,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 琰魔龙 红莲魔·渊
if not c then error("AddCard failed: 9753964") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
