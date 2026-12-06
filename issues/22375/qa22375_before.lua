--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 923f0f64c51f31d0fc6ef9a0699fa3cfc0ff08cbbbac357c9e6f8a25d22aeb0d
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(21844576,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 羽翼侠
if not c then error("AddCard failed: 21844576") end
c=Debug.AddCard(58932615,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 爆热女郎
if not c then error("AddCard failed: 58932615") end
c=Debug.AddCard(24094653,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(36841733,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 元素英雄 宏伟侠
if not c then error("AddCard failed: 36841733") end
c=Debug.AddCard(40080312,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 元素英雄 星云新宇侠
if not c then error("AddCard failed: 40080312") end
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
c=Debug.AddCard(1546123,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 电子终结龙
if not c then error("AddCard failed: 1546123") end
placed[0]["m1"]=c
c=Debug.AddCard(63485233,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 星级变化
if not c then error("AddCard failed: 63485233") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
