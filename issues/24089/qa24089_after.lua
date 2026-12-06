--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 779789bc81fc13c3bd415d2926133f8ab05724ab44b1a93a6a5704e861b25639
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
c=Debug.AddCard(4178474,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 雷破
if not c then error("AddCard failed: 4178474") end
c=Debug.AddCard(19523799,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(75953262,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(99745551,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 未界域的槌子蛇
if not c then error("AddCard failed: 99745551") end
c=Debug.AddCard(43694650,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 未界域的鹿角兔
if not c then error("AddCard failed: 43694650") end
c=Debug.AddCard(16209941,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 未界域的卓柏卡布拉
if not c then error("AddCard failed: 16209941") end
c=Debug.AddCard(43316238,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 未界域的大脚怪
if not c then error("AddCard failed: 43316238") end
c=Debug.AddCard(52350806,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 未界域的天蛾人
if not c then error("AddCard failed: 52350806") end
c=Debug.AddCard(43316238,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 未界域的大脚怪
if not c then error("AddCard failed: 43316238") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4042268,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(75953262,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
c=Debug.AddCard(19523799,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(43316238,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 未界域的大脚怪
if not c then error("AddCard failed: 43316238") end
c=Debug.AddCard(16209941,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 未界域的卓柏卡布拉
if not c then error("AddCard failed: 16209941") end
-- P1 (core player 1)
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(75953262,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
c=Debug.AddCard(4042268,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 岛龟
if not c then error("AddCard failed: 4042268") end
placed[1]["m0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
