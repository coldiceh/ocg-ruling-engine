--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 380a00e09bec431e063f0793987e17d841d044696cc5231a8aab2e4264afcce5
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
c=Debug.AddCard(27243130,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
c=Debug.AddCard(67050396,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 星际仙踪-格琳德尔
if not c then error("AddCard failed: 67050396") end
placed[1]["m0"]=c
c=Debug.AddCard(12385638,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 星际仙踪-尾声
if not c then error("AddCard failed: 12385638") end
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
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
