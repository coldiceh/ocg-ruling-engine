--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 150c2e50132b944c9251e6c1073b062ecad991899c554b86b6b113d0247f2c08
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
c=Debug.AddCard(32864,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(732302,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 骷髅寺院
if not c then error("AddCard failed: 732302") end
c=Debug.AddCard(2468169,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 封印师 明晴
if not c then error("AddCard failed: 2468169") end
c=Debug.AddCard(3797883,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 角子老虎机AM-7
if not c then error("AddCard failed: 3797883") end
c=Debug.AddCard(4035199,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 形体抓取者
if not c then error("AddCard failed: 4035199") end
c=Debug.AddCard(78144171,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 击灭龙 暗黑武装
if not c then error("AddCard failed: 78144171") end
c=Debug.AddCard(78144171,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 击灭龙 暗黑武装
if not c then error("AddCard failed: 78144171") end
placed[0]["m5"]=c
t=Debug.AddCard(2118022,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK) -- overlay 兵主部
if not t then error("overlay AddCard failed: 2118022") end
t=Debug.AddCard(1184620,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
c=Debug.AddCard(71692913,0,0,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 相克之魔术师
if not c then error("AddCard failed: 71692913") end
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
