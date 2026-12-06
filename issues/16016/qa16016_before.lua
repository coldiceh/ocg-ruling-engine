--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 437b81b71d98628187fc6fe5e5882d942ee5ed322a10d4b2deabba9e1a48a3b4
  seed: 1  first player (label): P1  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,30000,0,0)
Debug.SetPlayerInfo(0,30000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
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
c=Debug.AddCard(95638658,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 流星之弓-烨焰
if not c then error("AddCard failed: 95638658") end
c=Debug.AddCard(23288411,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 冥骸合龙-莫忘冥地王灵
if not c then error("AddCard failed: 23288411") end
placed[1]["m2"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s0"]=c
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
c=Debug.AddCard(1784619,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_GRAVE)
c=Debug.AddCard(1784619,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_GRAVE)
c=Debug.AddCard(5318639,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[0]["s0"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
