--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7adeca2cb3dd5fc2760ca40bd2836b40b522fa4f560028146cd5bfa07e0481da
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
c=Debug.AddCard(50139096,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 破灭之天使 露茵
if not c then error("AddCard failed: 50139096") end
c=Debug.AddCard(81439173,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 愚蠢的埋葬
if not c then error("AddCard failed: 81439173") end
c=Debug.AddCard(13518809,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 破灭之美神 露茵
if not c then error("AddCard failed: 13518809") end
placed[0]["m0"]=c
c=Debug.AddCard(72426662,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 终焉之王 迪米斯
if not c then error("AddCard failed: 72426662") end
placed[0]["m1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(37520316,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精神操作
if not c then error("AddCard failed: 37520316") end
c=Debug.AddCard(45986603,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强夺
if not c then error("AddCard failed: 45986603") end
c=Debug.AddCard(44095762,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 神圣防护罩 -反射镜力-
if not c then error("AddCard failed: 44095762") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
