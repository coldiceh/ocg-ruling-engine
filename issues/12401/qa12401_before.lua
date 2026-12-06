--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3b55a4e9c297a6a5b8276a161151ef73f48ea1f2caa8e84e322e0cda6b65d3d7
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
c=Debug.AddCard(55550921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(32274490,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(10026986,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 异虫王
if not c then error("AddCard failed: 10026986") end
c=Debug.AddCard(10026986,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 异虫王
if not c then error("AddCard failed: 10026986") end
c=Debug.AddCard(10026986,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 异虫王
if not c then error("AddCard failed: 10026986") end
c=Debug.AddCard(47111934,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 亚冈异虫
if not c then error("AddCard failed: 47111934") end
placed[0]["m0"]=c
c=Debug.AddCard(56769674,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA移植手术
if not c then error("AddCard failed: 56769674") end
placed[0]["s0"]=c
c=Debug.AddCard(28649820,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 阿匹卜之化神
if not c then error("AddCard failed: 28649820") end
placed[0]["s1"]=c
c=Debug.AddCard(90075978,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 W星云陨石
if not c then error("AddCard failed: 90075978") end
placed[0]["s2"]=c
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
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
