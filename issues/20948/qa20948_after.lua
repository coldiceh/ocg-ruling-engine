--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 022201b5582ec5e5cd3c6bdb84ec6ff9caf766cc5ea5c50ec9167cd4c0cfad09
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,30000,0,0)
Debug.SetPlayerInfo(0,30000,0,0)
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
c=Debug.AddCard(19230407,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 给死者的供物
if not c then error("AddCard failed: 19230407") end
c=Debug.AddCard(19230407,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 给死者的供物
if not c then error("AddCard failed: 19230407") end
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(3557275,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白尘妖
if not c then error("AddCard failed: 3557275") end
placed[1]["m0"]=c
c=Debug.AddCard(71607202,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔界特派员 死亡主播
if not c then error("AddCard failed: 71607202") end
placed[1]["m2"]=c
c=Debug.AddCard(1639384,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 神龙骑士 闪耀
if not c then error("AddCard failed: 1639384") end
placed[1]["m4"]=c
t=Debug.AddCard(32864,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK) -- overlay 第13人的埋葬者
if not t then error("overlay AddCard failed: 32864") end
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
c=Debug.AddCard(69073023,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 无限起动要塞 百万吨百臂狂风
if not c then error("AddCard failed: 69073023") end
placed[0]["m3"]=c
c=Debug.AddCard(67835547,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 微睡的神碑
if not c then error("AddCard failed: 67835547") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
