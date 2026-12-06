--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8defa6936d90b53828b53464b5f71a0198f35914f08692e82df7d01d5abbc9e8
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
c=Debug.AddCard(70095154,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(2460565,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 冲锋陷阵的队长
if not c then error("AddCard failed: 2460565") end
c=Debug.AddCard(32274490,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(23893227,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子龙核
if not c then error("AddCard failed: 23893227") end
c=Debug.AddCard(70095154,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(46986414,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(14087893,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(75988594,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超重剑圣 武藏-C
if not c then error("AddCard failed: 75988594") end
c=Debug.AddCard(9742784,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 喷气同调士
if not c then error("AddCard failed: 9742784") end
placed[0]["m0"]=c
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m1"]=c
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
Debug.ReloadFieldEnd()
