--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f3b50e4707da5ed06539d0299491db6e6e9afbd0ce7ba2bd497c82b68c6107aa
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
c=Debug.AddCard(44430454,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 六武众的侍从
if not c then error("AddCard failed: 44430454") end
placed[0]["m1"]=c
c=Debug.AddCard(64398890,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 六武众-矢一
if not c then error("AddCard failed: 64398890") end
placed[0]["m2"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(82732705,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 技能抽取
if not c then error("AddCard failed: 82732705") end
placed[1]["s0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
