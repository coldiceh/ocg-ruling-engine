--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 12427688e8abe008eada5df7a60452b93a084f174a636caef3cb72f42682f81e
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
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(37520316,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精神操作
if not c then error("AddCard failed: 37520316") end
c=Debug.AddCard(95697223,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 龙之斗志
if not c then error("AddCard failed: 95697223") end
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
-- P1 (core player 0)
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
c=Debug.AddCard(89631139,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(1184620,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(87025064,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 银龙的轰咆
if not c then error("AddCard failed: 87025064") end
placed[0]["s0"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
