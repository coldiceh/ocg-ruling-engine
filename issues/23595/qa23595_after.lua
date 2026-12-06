--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5b20281414972c73226d7e4400e6149dd077eb9113d27848a5254b8e74eeb3ba
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(56832966,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 闪光No.39 希望皇 霍普·电光皇
if not c then error("AddCard failed: 56832966") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(2118022,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 兵主部
if not t then error("overlay AddCard failed: 2118022") end
t=Debug.AddCard(2311603,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 机关炮装甲车
if not t then error("overlay AddCard failed: 2311603") end
-- P1 (core player 1)
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(27660735,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 疾行机人 三目骰子
if not c then error("AddCard failed: 27660735") end
c=Debug.AddCard(44095762,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 神圣防护罩 -反射镜力-
if not c then error("AddCard failed: 44095762") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
