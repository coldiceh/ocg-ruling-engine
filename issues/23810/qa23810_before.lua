--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 099b1ad1bc3571e5bd9b8ef70c25753b4a3b68b5434aabba1e97d266050e3ddc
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
c=Debug.AddCard(11613567,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑羽-漆黑之艾尔芬
if not c then error("AddCard failed: 11613567") end
c=Debug.AddCard(9012916,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 黑翼龙
if not c then error("AddCard failed: 9012916") end
c=Debug.AddCard(71187462,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 黑羽-无赖之伐他
if not c then error("AddCard failed: 71187462") end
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
c=Debug.AddCard(92519087,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电脑堺狐-仙仙
if not c then error("AddCard failed: 92519087") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
