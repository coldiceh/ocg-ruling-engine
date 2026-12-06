--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5c417c69414849e6755131bd934dd7818a1971c60ebde276cf11016acf950954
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
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(18108166,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 幻壳龙
if not c then error("AddCard failed: 18108166") end
c=Debug.AddCard(11091375,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蓝宝石龙
if not c then error("AddCard failed: 11091375") end
placed[1]["m0"]=c
c=Debug.AddCard(16960351,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 幻界突破
if not c then error("AddCard failed: 16960351") end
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
c=Debug.AddCard(33878931,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 撞击兽
if not c then error("AddCard failed: 33878931") end
placed[0]["m0"]=c
c=Debug.AddCard(28649820,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 阿匹卜之化神
if not c then error("AddCard failed: 28649820") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
