--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 63629446ba360effb8eae7a20c08b045a7ce6428fff2e955862cb99d70951fee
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
c=Debug.AddCard(33767325,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死亡流星
if not c then error("AddCard failed: 33767325") end
c=Debug.AddCard(4081665,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 娱乐法师 高跷射手
if not c then error("AddCard failed: 4081665") end
c=Debug.AddCard(31292357,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 娱乐法师 帽子戏法师
if not c then error("AddCard failed: 31292357") end
c=Debug.AddCard(44968687,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 传说的渔人三世
if not c then error("AddCard failed: 44968687") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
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
c=Debug.AddCard(32864,1,1,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(17016362,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 娱乐法师 秋千魔术家
if not c then error("AddCard failed: 17016362") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
