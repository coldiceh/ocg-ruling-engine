--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 88e9cf48baf68c352c044d1848dfae929ba60468e57139c6594f968f98f768d5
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
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(42878636,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 古代的机械猎犬
if not c then error("AddCard failed: 42878636") end
c=Debug.AddCard(42878636,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 古代的机械猎犬
if not c then error("AddCard failed: 42878636") end
c=Debug.AddCard(27243130,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
c=Debug.AddCard(64061284,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 古代的机械融合
if not c then error("AddCard failed: 64061284") end
c=Debug.AddCard(12652643,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 古代的机械究极巨人
if not c then error("AddCard failed: 12652643") end
c=Debug.AddCard(83104731,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 古代的机械巨人
if not c then error("AddCard failed: 83104731") end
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
Debug.ReloadFieldEnd()
