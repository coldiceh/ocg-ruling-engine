--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 376da65dc11f9c4e86eff429d0a7dd77b62a40d7943ea0bfa367be6507e09dee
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(1761063,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(39987164,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 双西格马大日
if not c then error("AddCard failed: 39987164") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(1784619,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 荒野盗龙
if not t then error("overlay AddCard failed: 1784619") end
t=Debug.AddCard(2118022,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 兵主部
if not t then error("overlay AddCard failed: 2118022") end
-- P1 (core player 1)
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(26593852,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 正义盟军 灾亡虫
if not c then error("AddCard failed: 26593852") end
placed[1]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SYNCHRO,LOCATION_EXTRA)
c=Debug.AddCard(40640057,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 栗子球
if not c then error("AddCard failed: 40640057") end
placed[1]["m3"]=c
Debug.ReloadFieldEnd()
