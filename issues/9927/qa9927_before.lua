--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8992dc0324e8dd12eb4c475dc79b20cf557c10949159d16c40590f11ec17fb76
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
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(4756629,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 入魔双蛇杖使
if not c then error("AddCard failed: 4756629") end
c=Debug.AddCard(4756629,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 入魔双蛇杖使
if not c then error("AddCard failed: 4756629") end
placed[1]["m0"]=c
c=Debug.AddCard(72710085,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 星邪的神食
if not c then error("AddCard failed: 72710085") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s3"]=c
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
c=Debug.AddCard(87288189,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 怨邪帝 盖乌斯
if not c then error("AddCard failed: 87288189") end
c=Debug.AddCard(24508238,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
c=Debug.AddCard(1784619,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[0]["m1"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
