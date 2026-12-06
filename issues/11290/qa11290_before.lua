--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 43e16f131d00fcb5441f4fa05ce3c7a0da75690834aa6ab8a0b04a26107429fe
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
c=Debug.AddCard(55144522,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(2118022,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1184620,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1287123,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 物质猎鹰
if not c then error("AddCard failed: 1287123") end
placed[0]["m2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
c=Debug.AddCard(35371948,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 淘气仙星的灯光舞台
if not c then error("AddCard failed: 35371948") end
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
c=Debug.AddCard(2118022,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(9464441,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔救之奇迹-巨龙晶石
if not c then error("AddCard failed: 9464441") end
placed[1]["m2"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
