--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5b6935569b77123c3cd695aee5ac984d9cc8a0950516a34b6cbce16b75065399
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
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(84211599,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 金满而谦虚之壶
if not c then error("AddCard failed: 84211599") end
c=Debug.AddCard(44508094,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星尘龙
if not c then error("AddCard failed: 44508094") end
c=Debug.AddCard(70902743,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 红莲魔龙
if not c then error("AddCard failed: 70902743") end
c=Debug.AddCard(26593852,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 正义盟军 灾亡虫
if not c then error("AddCard failed: 26593852") end
c=Debug.AddCard(59642500,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 假面英雄 暗鬼
if not c then error("AddCard failed: 59642500") end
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
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
