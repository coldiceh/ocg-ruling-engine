--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: dc19337e630d808eb1c123d89bf4c11a9dcdbf54ceb0d83abb3804ff4a0174bc
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,12000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(20715411,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck DDD 零死王 零·机降神
if not c then error("AddCard failed: 20715411") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
c=Debug.AddCard(41546,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 DD 魔导贤者 托马斯
if not c then error("AddCard failed: 41546") end
placed[1]["m2"]=c
c=Debug.AddCard(5997110,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone DD 计数测量员
if not c then error("AddCard failed: 5997110") end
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
c=Debug.AddCard(5851097,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 虚无空间
if not c then error("AddCard failed: 5851097") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
