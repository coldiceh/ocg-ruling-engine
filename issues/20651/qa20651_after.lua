--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 80dc064d5235db23a0939a535a7d36d55d91a3c30aa172e3c9daa7371f1b2b45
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
c=Debug.AddCard(57496978,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 相互碰撞的灵魂
if not c then error("AddCard failed: 57496978") end
c=Debug.AddCard(64414267,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 炼狱之骑士 多禄某
if not c then error("AddCard failed: 64414267") end
placed[1]["m0"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s0"]=c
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
c=Debug.AddCard(57761191,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 真龙机兵 十二炼机梅塔特隆
if not c then error("AddCard failed: 57761191") end
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m0"]=c
c=Debug.AddCard(48605591,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 终端世界二代
if not c then error("AddCard failed: 48605591") end
placed[0]["s0"]=c
c=Debug.AddCard(30459350,0,0,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 王宫的铁壁
if not c then error("AddCard failed: 30459350") end
placed[0]["s1"]=c
c=Debug.AddCard(5318639,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 旋风
if not c then error("AddCard failed: 5318639") end
placed[0]["s2"]=c
Debug.ReloadFieldEnd()
