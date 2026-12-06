--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0fc2ca9c25a5de234079796043f1c41139305be10c46947d2494bd6c34926f42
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
c=Debug.AddCard(12817939,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 漆黑之魔王 LV6
if not c then error("AddCard failed: 12817939") end
c=Debug.AddCard(58206034,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 漆黑之魔王 LV8
if not c then error("AddCard failed: 58206034") end
c=Debug.AddCard(12538374,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 黄泉青蛙
if not c then error("AddCard failed: 12538374") end
c=Debug.AddCard(85313220,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 漆黑之魔王 LV4
if not c then error("AddCard failed: 85313220") end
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
c=Debug.AddCard(31560081,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 圣魔术师
if not c then error("AddCard failed: 31560081") end
placed[0]["m0"]=c
c=Debug.AddCard(81599449,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 化合兽 碳素蟹
if not c then error("AddCard failed: 81599449") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
