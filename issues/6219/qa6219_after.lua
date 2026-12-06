--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 70c3a1cbe0d66c87e3fafcb4a127b12e73fd370b8f39274acec7e1a49c5749c1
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
c=Debug.AddCard(90357090,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 银牙狼
if not c then error("AddCard failed: 90357090") end
c=Debug.AddCard(90357090,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 银牙狼
if not c then error("AddCard failed: 90357090") end
c=Debug.AddCard(90357090,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 银牙狼
if not c then error("AddCard failed: 90357090") end
c=Debug.AddCard(90357090,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 银牙狼
if not c then error("AddCard failed: 90357090") end
c=Debug.AddCard(73665146,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 沉默魔术师 LV4
if not c then error("AddCard failed: 73665146") end
placed[1]["m0"]=c
c=Debug.AddCard(44968459,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 沉默魔爆破
if not c then error("AddCard failed: 44968459") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(80863132,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 无效
if not c then error("AddCard failed: 80863132") end
placed[0]["s0"]=c
c=Debug.AddCard(12607053,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 和睦的使者
if not c then error("AddCard failed: 12607053") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
