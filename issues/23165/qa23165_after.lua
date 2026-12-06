--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 198bfdc5f4489daf205f45cdb27fe1e35a93ea5281664cc433e93cb212fbad76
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
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(3557275,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白尘妖
if not c then error("AddCard failed: 3557275") end
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(75574498,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 珂珑公主
if not c then error("AddCard failed: 75574498") end
c=Debug.AddCard(44190146,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 德梅特爷爷
if not c then error("AddCard failed: 44190146") end
placed[0]["m0"]=c
c=Debug.AddCard(89362180,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 天生的白骨恐龙
if not c then error("AddCard failed: 89362180") end
placed[0]["m1"]=c
c=Debug.AddCard(5053103,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 牛头人
if not c then error("AddCard failed: 5053103") end
placed[0]["m2"]=c
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m3"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s0"]=c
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
c=Debug.AddCard(90357090,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 银牙狼
if not c then error("AddCard failed: 90357090") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
