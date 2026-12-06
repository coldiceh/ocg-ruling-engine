--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 51e60225086f914ba900b57cf28371fcc21a2e7c996720f0e89ddc41aa954867
  seed: 1  first player (label): P1  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(313513,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔法齿车
if not c then error("AddCard failed: 313513") end
c=Debug.AddCard(191749,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 英雄一闪！！
if not c then error("AddCard failed: 191749") end
c=Debug.AddCard(96540,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 下拍
if not c then error("AddCard failed: 96540") end
c=Debug.AddCard(59080,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣魔 裁决之雷
if not c then error("AddCard failed: 59080") end
c=Debug.AddCard(50073633,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 精灵圣贤者
if not c then error("AddCard failed: 50073633") end
placed[1]["m2"]=c
c=Debug.AddCard(2372506,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 混沌礼帽
if not c then error("AddCard failed: 2372506") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
-- P1 (core player 0)
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(55144522,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m2"]=c
c=Debug.AddCard(1149109,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 卡组封锁
if not c then error("AddCard failed: 1149109") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
