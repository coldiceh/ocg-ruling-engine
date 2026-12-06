--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4d5bf6b9d80b9897713a3259f1c8f3f5af6b982dd1c36f03b4503f1181243ee2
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
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(83104731,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 古代的机械巨人
if not c then error("AddCard failed: 83104731") end
c=Debug.AddCard(313513,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔法齿车
if not c then error("AddCard failed: 313513") end
c=Debug.AddCard(1184620,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(72302403,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光之护封剑
if not c then error("AddCard failed: 72302403") end
c=Debug.AddCard(1082946,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 命运之火钟
if not c then error("AddCard failed: 1082946") end
c=Debug.AddCard(56094445,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 古代的机械士兵
if not c then error("AddCard failed: 56094445") end
placed[1]["m0"]=c
c=Debug.AddCard(10509340,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 古代的机械兽
if not c then error("AddCard failed: 10509340") end
placed[1]["m1"]=c
c=Debug.AddCard(17663375,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 古代的机械飞龙
if not c then error("AddCard failed: 17663375") end
placed[1]["m2"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
Debug.ReloadFieldEnd()
