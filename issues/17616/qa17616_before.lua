--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 10ff44a921c381020f05f0543b6ad8cb4e8467a97a35e48b40ef14690acb09b0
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(36704180,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 幻影骑士团 脆铠甲
if not c then error("AddCard failed: 36704180") end
c=Debug.AddCard(1966438,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 双极之破械神
if not c then error("AddCard failed: 1966438") end
c=Debug.AddCard(90432163,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 幻影骑士团 沾尘袍
if not c then error("AddCard failed: 90432163") end
c=Debug.AddCard(30312361,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 混沌幻影
if not c then error("AddCard failed: 30312361") end
placed[0]["m2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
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
c=Debug.AddCard(83555666,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 破坏轮
if not c then error("AddCard failed: 83555666") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
