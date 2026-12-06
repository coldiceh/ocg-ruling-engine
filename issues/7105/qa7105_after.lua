--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4eb684c86191954c8e96ff024817fc88eb666e7c3269f61f6efe9f18f403e443
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(70781052,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(91152256,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(53129443,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(28649820,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 阿匹卜之化神
if not c then error("AddCard failed: 28649820") end
placed[0]["s0"]=c
c=Debug.AddCard(2122975,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 陷阱捕获
if not c then error("AddCard failed: 2122975") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(70781052,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
Debug.ReloadFieldEnd()
