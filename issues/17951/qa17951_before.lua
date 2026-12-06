--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 20b31089c3163c615e7bb7b32047102881d65af56369a77cbc56dfb7394d2230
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
c=Debug.AddCard(62541668,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.77 七罪蛛
if not c then error("AddCard failed: 62541668") end
placed[1]["m0"]=c
t=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 精灵剑士
if not t then error("overlay AddCard failed: 91152256") end
t=Debug.AddCard(69247929,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 基因狼人
if not t then error("overlay AddCard failed: 69247929") end
c=Debug.AddCard(29843091,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 扰乱三人组
if not c then error("AddCard failed: 29843091") end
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
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(54241725,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 真源的帝王
if not c then error("AddCard failed: 54241725") end
c=Debug.AddCard(19870120,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 进击的帝王
if not c then error("AddCard failed: 19870120") end
c=Debug.AddCard(32274490,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白骨
if not c then error("AddCard failed: 32274490") end
Debug.ReloadFieldEnd()
