--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 376eabdc4334079710c0ded38f61c31821ffd84a69a8a05924bf2452c7ba765b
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
c=Debug.AddCard(82482194,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 千年蝎
if not c then error("AddCard failed: 82482194") end
placed[1]["m2"]=c
c=Debug.AddCard(63017368,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 石版神殿
if not c then error("AddCard failed: 63017368") end
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(73580471,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 黑蔷薇龙
if not c then error("AddCard failed: 73580471") end
c=Debug.AddCard(42026772,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 泽塔次元的魔术王
if not c then error("AddCard failed: 42026772") end
placed[0]["m1"]=c
c=Debug.AddCard(1761063,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 猫妖精
if not c then error("AddCard failed: 1761063") end
placed[0]["m3"]=c
Debug.ReloadFieldEnd()
