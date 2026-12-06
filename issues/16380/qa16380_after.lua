--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bb9ad4eb0072c38f079ba3e6b2b40197522a57e922b3cf8729d0af8855c8f59a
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
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(67696066,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 娱乐法师 戏法小丑
if not c then error("AddCard failed: 67696066") end
c=Debug.AddCard(30312361,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 混沌幻影
if not c then error("AddCard failed: 30312361") end
placed[0]["m0"]=c
c=Debug.AddCard(67696066,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 娱乐法师 戏法小丑
if not c then error("AddCard failed: 67696066") end
placed[0]["m1"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s1"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s2"]=c
c=Debug.AddCard(7563579,0,0,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 娱乐法师 火布偶
if not c then error("AddCard failed: 7563579") end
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
