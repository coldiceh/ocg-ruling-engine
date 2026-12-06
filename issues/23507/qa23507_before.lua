--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 038d1c103541fd073c135b398e62ec3b1b1cd0340daa8656f3c64f19fede2fd5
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
c=Debug.AddCard(26082117,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 我我我魔术师
if not c then error("AddCard failed: 26082117") end
c=Debug.AddCard(46986414,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(7922915,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔术师的导门阵
if not c then error("AddCard failed: 7922915") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(70781052,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(23931679,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 海龙神-利维坦
if not c then error("AddCard failed: 23931679") end
placed[1]["m0"]=c
c=Debug.AddCard(22702055,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 海
if not c then error("AddCard failed: 22702055") end
Debug.ReloadFieldEnd()
