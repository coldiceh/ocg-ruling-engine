--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 47561e94dc725f822be7e0ff28df4995b5dd372668e62ac83cab5e5d921efd5d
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
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(80254726,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑鸟断道翼
if not c then error("AddCard failed: 80254726") end
c=Debug.AddCard(76913983,1,1,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 黑羽-兵翼鸦
if not c then error("AddCard failed: 76913983") end
placed[1]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SYNCHRO,LOCATION_EXTRA)
c=Debug.AddCard(54594017,1,1,LOCATION_MZONE,2,POS_FACEUP_DEFENSE,true) -- monster zone 2 黑羽-下弦之光弓鸟
if not c then error("AddCard failed: 54594017") end
placed[1]["m2"]=c
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(21623008,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 闪刀术式-爆风偏向
if not c then error("AddCard failed: 21623008") end
c=Debug.AddCard(8491308,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 闪刀姬-飒天
if not c then error("AddCard failed: 8491308") end
placed[0]["m5"]=c
Debug.PreSummon(c,SUMMON_TYPE_LINK,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
