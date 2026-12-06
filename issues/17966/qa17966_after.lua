--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8ad0304f3eeba80972546cec534ed497a65b3b8c0d899d50760537e84fa39edb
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
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(581014,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 大薰风骑士 翠玉
if not c then error("AddCard failed: 581014") end
placed[1]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1761063,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK) -- overlay 猫妖精
if not t then error("overlay AddCard failed: 1761063") end
t=Debug.AddCard(2468169,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK) -- overlay 封印师 明晴
if not t then error("overlay AddCard failed: 2468169") end
c=Debug.AddCard(63767246,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 No.38 希望魁龙 银河巨神
if not c then error("AddCard failed: 63767246") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
-- P1 (core player 0)
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(76372778,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 邪遗式人鱼风灵
if not c then error("AddCard failed: 76372778") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
t=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
t=Debug.AddCard(1784619,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK) -- overlay 荒野盗龙
if not t then error("overlay AddCard failed: 1784619") end
Debug.ReloadFieldEnd()
