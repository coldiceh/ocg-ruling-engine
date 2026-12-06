--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 66b2ac69508f939bf20bf1df469eadd31fb3acacf5d5ffe2dc554b4c556f6205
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
c=Debug.AddCard(46232525,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 赫谟之爪
if not c then error("AddCard failed: 46232525") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(46354113,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 火箭赫谟炮
if not c then error("AddCard failed: 46354113") end
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(5851097,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 虚无空间
if not c then error("AddCard failed: 5851097") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
