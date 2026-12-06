--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: de824f6279eae4bb9a7925e7c2a8fb296000fd7540f548e23e6a6e70de87b818
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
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
c=Debug.AddCard(33453260,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 漫画之手
if not c then error("AddCard failed: 33453260") end
c=Debug.AddCard(45247637,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 蔷薇刻印
if not c then error("AddCard failed: 45247637") end
c=Debug.AddCard(20546916,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 植物狮子
if not c then error("AddCard failed: 20546916") end
c=Debug.AddCard(35877582,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 法典之守护者 艾华斯
if not c then error("AddCard failed: 35877582") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
c=Debug.AddCard(15259703,0,0,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 卡通世界
if not c then error("AddCard failed: 15259703") end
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(75830094,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 荷鲁斯之黑炎龙 LV4
if not c then error("AddCard failed: 75830094") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
