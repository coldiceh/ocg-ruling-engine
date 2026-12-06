--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3c0bb700c203ed0168687757bd03c03ec31fbac07a0f852b77b3e1bfbd48681a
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
c=Debug.AddCard(48130397,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超融合
if not c then error("AddCard failed: 48130397") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(11765832,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 共命之翼 迦楼罗
if not c then error("AddCard failed: 11765832") end
c=Debug.AddCard(45663742,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蛇眼橡树灵
if not c then error("AddCard failed: 45663742") end
placed[0]["m0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(9674034,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蛇眼梣树灵
if not c then error("AddCard failed: 9674034") end
placed[1]["m0"]=c
c=Debug.AddCard(35059553,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 皇帝斗技场
if not c then error("AddCard failed: 35059553") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
