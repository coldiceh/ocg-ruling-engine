--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a87caae57aadaffd346cb1b18c6e98c3dd793e43220c8ce9e4e3b61619d3edf5
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,20000,0,0)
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
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(80250185,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 自动手枪弹丸龙
if not c then error("AddCard failed: 80250185") end
c=Debug.AddCard(98371278,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 DMZ龙
if not c then error("AddCard failed: 98371278") end
placed[1]["m0"]=c
c=Debug.AddCard(27548199,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 装弹枪管狞猛龙
if not c then error("AddCard failed: 27548199") end
placed[1]["m1"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(61740673,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 王宫的敕命
if not c then error("AddCard failed: 61740673") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
