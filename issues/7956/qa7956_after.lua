--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0b13913f23ef4e418c8545edd9660dcaa4420a1c6673535ac7fe8edffb731e13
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
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(55599882,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 武神决战
if not c then error("AddCard failed: 55599882") end
c=Debug.AddCard(55713623,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 收缩
if not c then error("AddCard failed: 55713623") end
c=Debug.AddCard(32339440,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 武神-倭
if not c then error("AddCard failed: 32339440") end
placed[1]["m0"]=c
c=Debug.AddCard(10719350,1,1,LOCATION_SZONE,3,POS_FACEUP) -- spell/trap zone 3 炎舞-「天枢」
if not c then error("AddCard failed: 10719350") end
placed[1]["s3"]=c
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(70095154,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(70095154,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(70095154,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子龙
if not c then error("AddCard failed: 70095154") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
