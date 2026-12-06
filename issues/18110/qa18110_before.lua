--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 912c3f7c8b1de84bf4d668c562fdb898d6dc504910240cb8e10a0cdf9f60bca5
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
c=Debug.AddCard(50371210,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光之引导
if not c then error("AddCard failed: 50371210") end
c=Debug.AddCard(83764718,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(45467446,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白色灵龙
if not c then error("AddCard failed: 45467446") end
c=Debug.AddCard(89631139,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(89631139,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(69247929,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 基因狼人
if not c then error("AddCard failed: 69247929") end
placed[1]["m0"]=c
c=Debug.AddCard(96474800,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔法偏转器
if not c then error("AddCard failed: 96474800") end
placed[1]["s0"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s1"]=c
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
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m0"]=c
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
