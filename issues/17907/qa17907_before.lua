--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 65b0a54b23a1d735e8eee3bb5ae4c87086a2b0cf51fa7468a2830a8ca885d84e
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
c=Debug.AddCard(70902743,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 红莲魔龙
if not c then error("AddCard failed: 70902743") end
c=Debug.AddCard(80666118,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 红莲魔龙·右红痕
if not c then error("AddCard failed: 80666118") end
placed[1]["m0"]=c
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m1"]=c
c=Debug.AddCard(50584941,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 红莲霸权
if not c then error("AddCard failed: 50584941") end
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
c=Debug.AddCard(91812341,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 特莱恩之虫惑魔
if not c then error("AddCard failed: 91812341") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL)
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
