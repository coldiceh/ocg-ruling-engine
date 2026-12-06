--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 50f79f945c82d940032209bae850cad9102fc859eedb08ce194bf3eec248e275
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
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(74677422,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 真红眼黑龙
if not c then error("AddCard failed: 74677422") end
placed[0]["m0"]=c
c=Debug.AddCard(57135971,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 附锁链的真红眼牙
if not c then error("AddCard failed: 57135971") end
placed[0]["s0"]=c
c=Debug.AddCard(57135971,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 附锁链的真红眼牙
if not c then error("AddCard failed: 57135971") end
placed[0]["s1"]=c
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
c=Debug.AddCard(91869203,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 亚马逊射手
if not c then error("AddCard failed: 91869203") end
placed[1]["m0"]=c
c=Debug.AddCard(94004268,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 亚马逊剑士
if not c then error("AddCard failed: 94004268") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
