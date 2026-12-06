--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 387e7b4991fa3d54fc537167103f6180abee34c72f664e57fb337f1a466adb1c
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(50321796,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 冰结界之龙 光枪龙
if not c then error("AddCard failed: 50321796") end
placed[0]["m0"]=c
c=Debug.AddCard(52687916,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 冰结界之龙 三叉龙
if not c then error("AddCard failed: 52687916") end
placed[0]["m1"]=c
c=Debug.AddCard(6075533,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 三叉龙的鼓动
if not c then error("AddCard failed: 6075533") end
placed[0]["s0"]=c
c=Debug.AddCard(47355498,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 王家长眠之谷
if not c then error("AddCard failed: 47355498") end
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1784619,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(2118022,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
