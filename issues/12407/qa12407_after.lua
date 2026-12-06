--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 01567a7afa670139ef2e464a3e4fba22c829b8d41149467aa86e0809820e89dd
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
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
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
c=Debug.AddCard(24094258,1,1,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 刚炼装勇士·银金公主
if not c then error("AddCard failed: 24094258") end
placed[1]["m5"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s2"]=c
c=Debug.AddCard(7868571,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 炼装勇士·银鸟
if not c then error("AddCard failed: 7868571") end
-- P1 (core player 0)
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
c=Debug.AddCard(98045062,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 敌人操纵器
if not c then error("AddCard failed: 98045062") end
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
