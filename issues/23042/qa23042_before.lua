--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 61c565d3e414784233e5d9a22649dabab7440e4029b80bc99d75e3b3348b3a0c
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
c=Debug.AddCard(7805359,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 胖鸡
if not c then error("AddCard failed: 7805359") end
c=Debug.AddCard(94395649,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 超重禽属 鸡蛇矿
if not c then error("AddCard failed: 94395649") end
c=Debug.AddCard(94395649,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 超重禽属 鸡蛇矿
if not c then error("AddCard failed: 94395649") end
placed[0]["m0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
Debug.ReloadFieldEnd()
