--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: cd81d4152791044bb2c8328411aed0103c7a00246dd06b047e05da9946a80310
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(27126980,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 宝石骑士·青玉
if not c then error("AddCard failed: 27126980") end
c=Debug.AddCard(99645428,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 宝石骑士·小琉
if not c then error("AddCard failed: 99645428") end
c=Debug.AddCard(81846636,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 宝石骑士·小璃
if not c then error("AddCard failed: 81846636") end
c=Debug.AddCard(7394770,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 明亮融合
if not c then error("AddCard failed: 7394770") end
c=Debug.AddCard(27243130,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(19355597,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 宝石骑士女郎·亮钻
if not c then error("AddCard failed: 19355597") end
-- P1 (core player 1)
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
