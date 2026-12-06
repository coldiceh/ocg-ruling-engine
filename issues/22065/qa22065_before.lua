--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b548a9216ddbfac9ae9865f09e28e7bbcd0ab95ff8ca4c894c3e4f4b001f8774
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
c=Debug.AddCard(41729254,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 翼之魔妖-波旬
if not c then error("AddCard failed: 41729254") end
placed[1]["m0"]=c
c=Debug.AddCard(5325155,1,1,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 毒之魔妖-束胫
if not c then error("AddCard failed: 5325155") end
placed[1]["m1"]=c
c=Debug.AddCard(26202165,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 三眼怪
if not c then error("AddCard failed: 26202165") end
placed[1]["m2"]=c
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(53582587,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 激流葬
if not c then error("AddCard failed: 53582587") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
