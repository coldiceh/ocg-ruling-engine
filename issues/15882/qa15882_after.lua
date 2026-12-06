--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2920d9f496812d773e83e54a686396fb0756f1defe7d3f2fc59d0e193e15ff2e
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
c=Debug.AddCard(1761063,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(2483611,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(46232525,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 赫谟之爪
if not c then error("AddCard failed: 46232525") end
c=Debug.AddCard(46232525,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 赫谟之爪
if not c then error("AddCard failed: 46232525") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(5405695,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 混沌战士
if not c then error("AddCard failed: 5405695") end
c=Debug.AddCard(83743222,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 女神的圣弓-矢月
if not c then error("AddCard failed: 83743222") end
c=Debug.AddCard(83743222,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 女神的圣弓-矢月
if not c then error("AddCard failed: 83743222") end
c=Debug.AddCard(25652259,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 王后骑士
if not c then error("AddCard failed: 25652259") end
placed[0]["m0"]=c
c=Debug.AddCard(90876561,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 卫兵骑士
if not c then error("AddCard failed: 90876561") end
placed[0]["m1"]=c
-- P1 (core player 1)
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
