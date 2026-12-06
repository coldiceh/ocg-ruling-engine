--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a61c0a14e90ce82c05e2435dd93001ba9a2f0f078a0fe6554f6cc00123d13a2f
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
c=Debug.AddCard(70046172,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 突进
if not c then error("AddCard failed: 70046172") end
c=Debug.AddCard(80117527,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.11 巨眼
if not c then error("AddCard failed: 80117527") end
placed[1]["m0"]=c
t=Debug.AddCard(4042268,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 岛龟
if not t then error("overlay AddCard failed: 4042268") end
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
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
c=Debug.AddCard(17016362,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 娱乐法师 秋千魔术家
if not c then error("AddCard failed: 17016362") end
placed[0]["m0"]=c
t=Debug.AddCard(4042268,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 岛龟
if not t then error("overlay AddCard failed: 4042268") end
c=Debug.AddCard(75953262,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
