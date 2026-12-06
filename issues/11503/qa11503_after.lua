--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 83197064cd2b917233aece913caa75d58650bd5c33cd37f0906aaa19c7a5db13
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
c=Debug.AddCard(81480460,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 左轮手枪龙
if not c then error("AddCard failed: 81480460") end
placed[0]["m0"]=c
c=Debug.AddCard(81480460,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 左轮手枪龙
if not c then error("AddCard failed: 81480460") end
placed[0]["m1"]=c
c=Debug.AddCard(36562627,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 第二次机会
if not c then error("AddCard failed: 36562627") end
placed[0]["s0"]=c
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
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m0"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
