--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f04bcbc6f9a8e2db536924c31d658288a86799e6452b058b635726739f1cdb17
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
c=Debug.AddCard(23431858,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 天威龙-大同蟠龙
if not c then error("AddCard failed: 23431858") end
c=Debug.AddCard(60482781,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 谜之剑士 LV6
if not c then error("AddCard failed: 60482781") end
placed[1]["m0"]=c
c=Debug.AddCard(19048328,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 幻龙星-嘲风
if not c then error("AddCard failed: 19048328") end
placed[1]["m1"]=c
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
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
