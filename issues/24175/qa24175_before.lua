--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: cb40501338012e37481eae4fe4f3ff0074353b0d1889b1a5595859e40edff629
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(35618217,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月光彩雏
if not c then error("AddCard failed: 35618217") end
c=Debug.AddCard(14152693,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月光翠鸟
if not c then error("AddCard failed: 14152693") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(6368038,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 暗黑骑士 盖亚
if not c then error("AddCard failed: 6368038") end
c=Debug.AddCard(28279543,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 诅咒之龙
if not c then error("AddCard failed: 28279543") end
c=Debug.AddCard(51777272,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 月光舞猫姬
if not c then error("AddCard failed: 51777272") end
c=Debug.AddCard(51777272,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 月光舞猫姬
if not c then error("AddCard failed: 51777272") end
c=Debug.AddCard(66889139,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 龙骑士 盖亚
if not c then error("AddCard failed: 66889139") end
c=Debug.AddCard(12450071,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 代理F魔术师
if not c then error("AddCard failed: 12450071") end
placed[0]["m0"]=c
c=Debug.AddCard(2344618,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 月光舞蹈会
if not c then error("AddCard failed: 2344618") end
placed[0]["s0"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s1"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s2"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
