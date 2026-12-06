--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6fa3c68c382b0d9087df51d1b1cbe40f6e79a735a95a1fe41a9f88f32224c855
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
c=Debug.AddCard(36021814,0,0,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 白骨王
if not c then error("AddCard failed: 36021814") end
c=Debug.AddCard(57473560,0,0,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 白骨王子
if not c then error("AddCard failed: 57473560") end
c=Debug.AddCard(32274490,0,0,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(57288064,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 刀神-不知火
if not c then error("AddCard failed: 57288064") end
placed[0]["m0"]=c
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
c=Debug.AddCard(19665973,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 消战者
if not c then error("AddCard failed: 19665973") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
