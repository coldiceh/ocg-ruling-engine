--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2670f752385e06321aa804d6d0586204bb8c0bb83ebc4a2b3ff7a2d5a5a4ef00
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
c=Debug.AddCard(31305911,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 棉花糖
if not c then error("AddCard failed: 31305911") end
placed[0]["m0"]=c
c=Debug.AddCard(8964854,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 联合攻击
if not c then error("AddCard failed: 8964854") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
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
c=Debug.AddCard(62651957,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 X-首领加农
if not c then error("AddCard failed: 62651957") end
placed[1]["m0"]=c
c=Debug.AddCard(65622692,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 Y-龙头
if not c then error("AddCard failed: 65622692") end
placed[1]["m1"]=c
c=Debug.AddCard(8964854,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 联合攻击
if not c then error("AddCard failed: 8964854") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
