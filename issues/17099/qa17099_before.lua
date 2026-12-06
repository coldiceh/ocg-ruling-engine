--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0b2d2c528957729dfefcb1dde4b3c1bf2c015ace4ebd16e156a6d3dbd70ea646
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
c=Debug.AddCard(17259470,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 僵尸之主
if not c then error("AddCard failed: 17259470") end
c=Debug.AddCard(83011277,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 杀人番茄
if not c then error("AddCard failed: 83011277") end
c=Debug.AddCard(53129443,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(73779005,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 德拉科尼亚的兽龙骑兵
if not c then error("AddCard failed: 73779005") end
c=Debug.AddCard(13760677,1,1,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone P·M 捕获者
if not c then error("AddCard failed: 13760677") end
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
c=Debug.AddCard(46130346,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 火球
if not c then error("AddCard failed: 46130346") end
c=Debug.AddCard(74701381,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA改造手术
if not c then error("AddCard failed: 74701381") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
