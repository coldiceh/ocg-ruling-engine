--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 78ad9e2ad4c86cfecb82394028a6cc0c53e428dd281541892bfd53e49b2e5f75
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
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(72443568,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 沉默魔术师 LV8
if not c then error("AddCard failed: 72443568") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(74117290,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 暗黑界的取引
if not c then error("AddCard failed: 74117290") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(73665146,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 沉默魔术师 LV4
if not c then error("AddCard failed: 73665146") end
placed[0]["m0"]=c
Debug.PreAddCounter(c,1,4)
-- P1 (core player 1)
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(72443568,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 沉默魔术师 LV8
if not c then error("AddCard failed: 72443568") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(98045062,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 敌人操纵器
if not c then error("AddCard failed: 98045062") end
c=Debug.AddCard(83968380,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(1184620,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(12538374,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 黄泉青蛙
if not c then error("AddCard failed: 12538374") end
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
