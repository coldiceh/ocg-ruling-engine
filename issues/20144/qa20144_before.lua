--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d44d620b6836f3e9cba02c9ec09b2d4c0d1b3404ec074f8e79721979f9597e55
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
c=Debug.AddCard(18963306,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 银河眼光波龙
if not c then error("AddCard failed: 18963306") end
c=Debug.AddCard(18963306,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 银河眼光波龙
if not c then error("AddCard failed: 18963306") end
placed[1]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(4042268,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 岛龟
if not t then error("overlay AddCard failed: 4042268") end
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m2"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m3"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m4"]=c
c=Debug.AddCard(41999284,1,1,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 连接栗子球
if not c then error("AddCard failed: 41999284") end
placed[1]["m5"]=c
c=Debug.AddCard(98905,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 光波分光
if not c then error("AddCard failed: 98905") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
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
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
