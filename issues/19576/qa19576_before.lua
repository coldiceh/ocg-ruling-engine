--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 907852625f376b339beaffa9142b6a21eb39ba772da67dddaea9575220e0fc2d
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
c=Debug.AddCard(20050865,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水晶机巧-矩阵黄晶
if not c then error("AddCard failed: 20050865") end
c=Debug.AddCard(56049970,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 水晶机巧-绿晶龟
if not c then error("AddCard failed: 56049970") end
placed[0]["m0"]=c
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m1"]=c
c=Debug.AddCard(1784619,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[0]["m2"]=c
c=Debug.AddCard(2118022,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 兵主部
if not c then error("AddCard failed: 2118022") end
placed[0]["m3"]=c
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m4"]=c
c=Debug.AddCard(41999284,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 连接栗子球
if not c then error("AddCard failed: 41999284") end
placed[0]["m5"]=c
c=Debug.AddCard(30459350,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 王宫的铁壁
if not c then error("AddCard failed: 30459350") end
placed[0]["s0"]=c
c=Debug.AddCard(47355498,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 王家长眠之谷
if not c then error("AddCard failed: 47355498") end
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
