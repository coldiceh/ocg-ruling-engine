--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 04bc54a6f6828bf4d98a8125fa426e66308dea2c2734e091424be51ea22c3494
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
c=Debug.AddCard(40844552,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 极星天 女武神
if not c then error("AddCard failed: 40844552") end
c=Debug.AddCard(2333365,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 极星将 提尔
if not c then error("AddCard failed: 2333365") end
c=Debug.AddCard(40666140,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 极星灵 光精灵
if not c then error("AddCard failed: 40666140") end
c=Debug.AddCard(27024795,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 极星灵 阿尔维斯
if not c then error("AddCard failed: 27024795") end
c=Debug.AddCard(90207654,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 极星天 古尔薇格
if not c then error("AddCard failed: 90207654") end
c=Debug.AddCard(93483212,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 极神圣帝 奥丁
if not c then error("AddCard failed: 93483212") end
c=Debug.AddCard(40844552,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 极星天 女武神
if not c then error("AddCard failed: 40844552") end
placed[0]["m0"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(30241314,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 大宇宙
if not c then error("AddCard failed: 30241314") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
