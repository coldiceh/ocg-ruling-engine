--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 015d5f170e4f881dd0bed09ae8700095a0d1ba1ce1f525c21ea9c7c64df2745d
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(63251695,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 雾动机龙·霸王龙
if not c then error("AddCard failed: 63251695") end
placed[1]["m0"]=c
c=Debug.AddCard(64973287,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 雾动机龙·无齿翼龙
if not c then error("AddCard failed: 64973287") end
placed[1]["m1"]=c
c=Debug.AddCard(38988538,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 雾动机龙·蛇颈龙
if not c then error("AddCard failed: 38988538") end
placed[1]["m2"]=c
c=Debug.AddCard(368382,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 雾动机龙·腕龙
if not c then error("AddCard failed: 368382") end
placed[1]["m3"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m4"]=c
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
c=Debug.AddCard(73915052,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 羊衍生物
if not c then error("AddCard failed: 73915052") end
placed[0]["m0"]=c
c=Debug.AddCard(73915052,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 羊衍生物
if not c then error("AddCard failed: 73915052") end
placed[0]["m1"]=c
c=Debug.AddCard(25789292,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
