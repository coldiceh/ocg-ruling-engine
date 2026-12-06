--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7c564e354405fd9c1ba82bebee9b0c9cfd03801c34e44495ead4718ffd958709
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
c=Debug.AddCard(81913510,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 新空间侠界限
if not c then error("AddCard failed: 81913510") end
c=Debug.AddCard(78734254,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 新空间侠·海洋海豚
if not c then error("AddCard failed: 78734254") end
c=Debug.AddCard(17955766,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 新空间侠·水波海豚
if not c then error("AddCard failed: 17955766") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(30241314,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 大宇宙
if not c then error("AddCard failed: 30241314") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
