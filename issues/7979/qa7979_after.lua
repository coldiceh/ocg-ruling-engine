--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 428458f5af8085768d6709866a096caba125a2d8878128dac8e292bc3658a760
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
c=Debug.AddCard(31629407,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔弹射手 斯塔尔
if not c then error("AddCard failed: 31629407") end
placed[1]["m0"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
c=Debug.AddCard(92534075,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔弹-恶魔交易
if not c then error("AddCard failed: 92534075") end
placed[1]["s0"]=c
c=Debug.AddCard(29628180,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 魔弹-死者连发
if not c then error("AddCard failed: 29628180") end
placed[1]["s1"]=c
c=Debug.AddCard(98045062,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 敌人操纵器
if not c then error("AddCard failed: 98045062") end
placed[1]["s2"]=c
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
c=Debug.AddCard(20745268,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔弹-亡命之徒
if not c then error("AddCard failed: 20745268") end
c=Debug.AddCard(66149377,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔弹-舞动之针
if not c then error("AddCard failed: 66149377") end
c=Debug.AddCard(70368879,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(43422537,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 二重召唤
if not c then error("AddCard failed: 43422537") end
c=Debug.AddCard(19523799,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(3134241,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(30907810,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔弹恶魔 萨米尔
if not c then error("AddCard failed: 30907810") end
placed[0]["m0"]=c
c=Debug.AddCard(49881766,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 恶魔士兵
if not c then error("AddCard failed: 49881766") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
