--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3232ebb81ab41317664a6c68232fd1d359b59526d3ed72e41adf978bde91df3d
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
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
c=Debug.AddCard(4178474,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 雷破
if not c then error("AddCard failed: 4178474") end
c=Debug.AddCard(2311603,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(25341652,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 交响魔人 剑击指挥
if not c then error("AddCard failed: 25341652") end
placed[0]["m0"]=c
t=Debug.AddCard(2118022,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 兵主部
if not t then error("overlay AddCard failed: 2118022") end
c=Debug.AddCard(22862454,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 代理龙
if not c then error("AddCard failed: 22862454") end
placed[0]["m1"]=c
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m3"]=c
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
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
