--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a23c53b1168dce7367597a3c30c4b15a9096faee66a79242b5313d17668201b0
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
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(58932615,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 爆热女郎
if not c then error("AddCard failed: 58932615") end
c=Debug.AddCard(21844576,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 羽翼侠
if not c then error("AddCard failed: 21844576") end
c=Debug.AddCard(77565204,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 未来融合
if not c then error("AddCard failed: 77565204") end
c=Debug.AddCard(35809262,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 元素英雄 火焰翼侠
if not c then error("AddCard failed: 35809262") end
c=Debug.AddCard(23471572,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 所罗门的律法书
if not c then error("AddCard failed: 23471572") end
placed[0]["s0"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
