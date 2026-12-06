--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 42d95576b9624067fb44a2a8e745ad7e0889e609666aa7e1ed1bcff1831bc71c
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
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(25067275,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旗鼓堂堂
if not c then error("AddCard failed: 25067275") end
c=Debug.AddCard(14745409,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣剑 加拉廷
if not c then error("AddCard failed: 14745409") end
c=Debug.AddCard(40619825,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 恶魔之斧
if not c then error("AddCard failed: 40619825") end
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m2"]=c
c=Debug.AddCard(14745409,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 圣剑 加拉廷
if not c then error("AddCard failed: 14745409") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
if not Debug.PreEquip(placed[0]["s0"],placed[0]["m2"]) then error("PreEquip failed: P0 szone 0") end
Debug.ReloadFieldEnd()
