--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 94fa30c5eed7d757304e09432c649a708e604e231e6ca9d85c9807bf5fa08f18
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(21377582,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 真龙剑皇 卓辉星·拼图
if not c then error("AddCard failed: 21377582") end
c=Debug.AddCard(14087893,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(38699854,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 太阳之书
if not c then error("AddCard failed: 38699854") end
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m1"]=c
c=Debug.AddCard(36261276,0,0,LOCATION_SZONE,4,POS_FACEDOWN) -- spell/trap zone 4 亚空间物质传送装置
if not c then error("AddCard failed: 36261276") end
placed[0]["s4"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(19523799,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(74131780,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 流氓佣兵部队
if not c then error("AddCard failed: 74131780") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
