--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f6ae8c03e268d32e88a0d8d9500961f7061911b8645c94121493a8a81738a352
  seed: 7  first player (label): P1  -> core player 0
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
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(44293356,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 巨石遗物·诺特拉·普鲁拉
if not c then error("AddCard failed: 44293356") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(34370473,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(29301450,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra S：P小夜骑士
if not c then error("AddCard failed: 29301450") end
c=Debug.AddCard(78156759,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 发条机雷 发条雷
if not c then error("AddCard failed: 78156759") end
placed[0]["m0"]=c
c=Debug.AddCard(74131780,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 流氓佣兵部队
if not c then error("AddCard failed: 74131780") end
placed[0]["m1"]=c
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m2"]=c
Debug.ReloadFieldEnd()
