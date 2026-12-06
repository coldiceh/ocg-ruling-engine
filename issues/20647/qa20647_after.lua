--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6e136dfb019fc82ad958274bf956cf42c36b866206e2277b61715786f2113564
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(14169843,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 芳香法师-月桂叶
if not c then error("AddCard failed: 14169843") end
c=Debug.AddCard(98645731,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲而谦虚之壶
if not c then error("AddCard failed: 98645731") end
c=Debug.AddCard(14087893,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(92266279,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 湿润之风
if not c then error("AddCard failed: 92266279") end
placed[0]["s0"]=c
c=Debug.AddCard(61740673,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 王宫的敕命
if not c then error("AddCard failed: 61740673") end
placed[0]["s1"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s3"]=c
c=Debug.AddCard(19162134,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 娱乐决斗
if not c then error("AddCard failed: 19162134") end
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(14558127,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灰流丽
if not c then error("AddCard failed: 14558127") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s2"]=c
Debug.ReloadFieldEnd()
