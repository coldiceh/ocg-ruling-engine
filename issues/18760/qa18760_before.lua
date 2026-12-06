--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4c9bc0b5d0d7cd603d2f7e4bc79c6fe11ff98f540c2c659ae13ec955f4473d39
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(49032236,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.81 超重型炮塔列车 优越多拉炮
if not c then error("AddCard failed: 49032236") end
placed[1]["m0"]=c
t=Debug.AddCard(2311603,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 机关炮装甲车
if not t then error("overlay AddCard failed: 2311603") end
c=Debug.AddCard(12255007,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 娱乐伙伴 灯泡萤火虫
if not c then error("AddCard failed: 12255007") end
placed[1]["m1"]=c
c=Debug.AddCard(80896940,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 涅槃之超魔导剑士
if not c then error("AddCard failed: 80896940") end
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
