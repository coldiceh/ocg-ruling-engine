--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1932ec0c4f387d844ca0cd4c93fb0d9d96359bb7e7d02bfd482c2dd4d4976106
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
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(41420027,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 神之宣告
if not c then error("AddCard failed: 41420027") end
c=Debug.AddCard(53666449,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 天空贤者 密涅瓦
if not c then error("AddCard failed: 53666449") end
placed[1]["m0"]=c
c=Debug.AddCard(49905576,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 天空圣者 莫提乌斯
if not c then error("AddCard failed: 49905576") end
placed[1]["m1"]=c
c=Debug.AddCard(49010598,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 天罚
if not c then error("AddCard failed: 49010598") end
placed[1]["s0"]=c
c=Debug.AddCard(56433456,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 天空的圣域
if not c then error("AddCard failed: 56433456") end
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
c=Debug.AddCard(74131780,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 流氓佣兵部队
if not c then error("AddCard failed: 74131780") end
placed[0]["m0"]=c
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
