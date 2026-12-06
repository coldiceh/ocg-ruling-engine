--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b0d52ad04f99bf8651ffe13a9248cab22979104be4345f8bb470428704d2d8c8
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
c=Debug.AddCard(987311,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave DDD 疾风王 亚历山大
if not c then error("AddCard failed: 987311") end
c=Debug.AddCard(6766208,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 DDD 疾风大王 决策亚历山大
if not c then error("AddCard failed: 6766208") end
placed[1]["m0"]=c
c=Debug.AddCard(33814281,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 特许权的契约书类
if not c then error("AddCard failed: 33814281") end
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
c=Debug.AddCard(64880894,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星尘充能战士
if not c then error("AddCard failed: 64880894") end
c=Debug.AddCard(97268402,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
placed[0]["m0"]=c
c=Debug.AddCard(2971090,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 战神 奥利安
if not c then error("AddCard failed: 2971090") end
placed[0]["m1"]=c
c=Debug.AddCard(20899496,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 天龙雪狱
if not c then error("AddCard failed: 20899496") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
