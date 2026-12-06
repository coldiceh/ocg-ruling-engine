--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d5da5bcd87b23a5b8c2fa10ca661db8362e2ca580aba1bbf4f9d0b266a90f532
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(55349375,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 海造贼-蓝胡子海技士
if not c then error("AddCard failed: 55349375") end
c=Debug.AddCard(85969517,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 海造贼-庄重之大地号
if not c then error("AddCard failed: 85969517") end
placed[0]["m0"]=c
c=Debug.AddCard(19523799,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
placed[0]["s0"]=c
c=Debug.AddCard(19523799,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
placed[0]["s1"]=c
c=Debug.AddCard(19523799,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
placed[0]["s2"]=c
c=Debug.AddCard(19523799,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
placed[0]["s3"]=c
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
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
c=Debug.AddCard(25789292,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
