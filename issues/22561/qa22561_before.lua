--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7a086886e9c282d45abb57a35e7c2584874aab38847c352948e1b5e0136af527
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
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(53266486,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 麻醉弹丸龙
if not c then error("AddCard failed: 53266486") end
c=Debug.AddCard(98371278,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 DMZ龙
if not c then error("AddCard failed: 98371278") end
placed[1]["m0"]=c
c=Debug.AddCard(85289965,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 刺刀枪管龙
if not c then error("AddCard failed: 85289965") end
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m1"]=c
c=Debug.AddCard(69247929,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 基因狼人
if not c then error("AddCard failed: 69247929") end
placed[0]["m2"]=c
Debug.ReloadFieldEnd()
