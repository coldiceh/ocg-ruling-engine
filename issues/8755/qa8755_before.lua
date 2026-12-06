--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 9b0f1a9304082e0a23f0b91c58d7d7cbc3c7e866c5beef5a2d5e10212b4176e6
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
c=Debug.AddCard(58383100,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光波镜骑士
if not c then error("AddCard failed: 58383100") end
c=Debug.AddCard(7672244,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 紫炎的间者
if not c then error("AddCard failed: 7672244") end
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(18963306,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 银河眼光波龙
if not c then error("AddCard failed: 18963306") end
placed[1]["m0"]=c
t=Debug.AddCard(32864,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 第13人的埋葬者
if not t then error("overlay AddCard failed: 32864") end
c=Debug.AddCard(1362589,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 光子粉碎者
if not c then error("AddCard failed: 1362589") end
placed[1]["m1"]=c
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
c=Debug.AddCard(23995346,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼究极龙
if not c then error("AddCard failed: 23995346") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
