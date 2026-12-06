--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 08bf457ac28cc2c676fa501b0eaad992d6a46d9785b17219982c9b894be711b2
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
c=Debug.AddCard(74063034,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 召唤魔术
if not c then error("AddCard failed: 74063034") end
c=Debug.AddCard(86120751,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 召唤师 阿莱斯特
if not c then error("AddCard failed: 86120751") end
c=Debug.AddCard(2957055,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔头邪龙
if not c then error("AddCard failed: 2957055") end
c=Debug.AddCard(49513164,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 召唤兽 雷电
if not c then error("AddCard failed: 49513164") end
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
c=Debug.AddCard(57288708,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 星遗物-『星杯』
if not c then error("AddCard failed: 57288708") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
