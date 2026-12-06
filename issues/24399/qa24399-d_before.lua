--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: dc280ff303e176d7e0a8f679319beef9ab9eea3ac76e9def33f5d48118bcc4e5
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
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2483611,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(100268024,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔法卡「敌人操纵器」
if not c then error("AddCard failed: 100268024") end
c=Debug.AddCard(10000080,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 拉之翼神龙-球体形
if not c then error("AddCard failed: 10000080") end
-- P1 (core player 1)
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m1"]=c
c=Debug.AddCard(1761063,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 猫妖精
if not c then error("AddCard failed: 1761063") end
placed[1]["m2"]=c
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m3"]=c
Debug.ReloadFieldEnd()
