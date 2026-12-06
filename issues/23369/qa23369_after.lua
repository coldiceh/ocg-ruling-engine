--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: eca15dcac69e4e28dbf9c5aadb662cc187437fc4a0437cdcfc8bc0f73ac33a73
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(44095762,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 神圣防护罩 -反射镜力-
if not c then error("AddCard failed: 44095762") end
c=Debug.AddCard(23893227,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子龙核
if not c then error("AddCard failed: 23893227") end
c=Debug.AddCard(81843628,1,1,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 针虫
if not c then error("AddCard failed: 81843628") end
placed[1]["m0"]=c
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4042268,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(24508238,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
c=Debug.AddCard(48452496,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蛇眼炎龙
if not c then error("AddCard failed: 48452496") end
placed[0]["m0"]=c
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m1"]=c
c=Debug.AddCard(99735427,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 吸入暗阴的魔镜
if not c then error("AddCard failed: 99735427") end
placed[0]["s0"]=c
c=Debug.AddCard(56769674,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 DNA移植手术
if not c then error("AddCard failed: 56769674") end
placed[0]["s1"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s2"]=c
Debug.ReloadFieldEnd()
