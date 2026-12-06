--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b590c3ec3b504253c9413b197225ef9efe241296a510b9df7fc302b1f3a97316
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
c=Debug.AddCard(2483611,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(368382,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 雾动机龙·腕龙
if not c then error("AddCard failed: 368382") end
placed[0]["m1"]=c
c=Debug.AddCard(63251695,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 雾动机龙·霸王龙
if not c then error("AddCard failed: 63251695") end
placed[0]["m2"]=c
-- P1 (core player 1)
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(1641882,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 融合体
if not c then error("AddCard failed: 1641882") end
placed[1]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
c=Debug.AddCard(97204936,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 大地之骑士 盖亚骑士
if not c then error("AddCard failed: 97204936") end
placed[1]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SYNCHRO,LOCATION_EXTRA)
c=Debug.AddCard(1761063,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 猫妖精
if not c then error("AddCard failed: 1761063") end
placed[1]["m2"]=c
c=Debug.AddCard(71594310,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 宝石骑士·珍珠
if not c then error("AddCard failed: 71594310") end
placed[1]["m3"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1184620,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(2118022,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK) -- overlay 兵主部
if not t then error("overlay AddCard failed: 2118022") end
c=Debug.AddCard(77637979,1,1,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 LAN喙嘴龙
if not c then error("AddCard failed: 77637979") end
placed[1]["m5"]=c
Debug.PreSummon(c,SUMMON_TYPE_LINK,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
