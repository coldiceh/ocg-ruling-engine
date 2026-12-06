--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c698348dbb7926eb9d477bda393c0c9bcd3290df2e53c239dafb8a8c8da6f016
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
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
c=Debug.AddCard(91407982,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 命运视界
if not c then error("AddCard failed: 91407982") end
placed[0]["s0"]=c
c=Debug.AddCard(8267140,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 宇宙旋风
if not c then error("AddCard failed: 8267140") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(55144522,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m1"]=c
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m2"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
