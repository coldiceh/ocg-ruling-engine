--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: fff9fb1bf6e0c7553dccf3c4244622b42ee2f8e41cc6deb9629a76ab0d6b9fee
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
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(71564252,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 雷王
if not c then error("AddCard failed: 71564252") end
placed[1]["m0"]=c
c=Debug.AddCard(71564252,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 雷王
if not c then error("AddCard failed: 71564252") end
placed[1]["m1"]=c
c=Debug.AddCard(71564252,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 雷王
if not c then error("AddCard failed: 71564252") end
placed[1]["m2"]=c
c=Debug.AddCard(71564252,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 雷王
if not c then error("AddCard failed: 71564252") end
placed[1]["m3"]=c
c=Debug.AddCard(71564252,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 雷王
if not c then error("AddCard failed: 71564252") end
placed[1]["m4"]=c
c=Debug.AddCard(44612603,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 生存境界
if not c then error("AddCard failed: 44612603") end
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
