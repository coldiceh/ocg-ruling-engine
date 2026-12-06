--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 71e06acbb67236ce4504c23029c2f7f35d832206b4af730036a5366b784b4442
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
c=Debug.AddCard(85138716,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 救援兔
if not c then error("AddCard failed: 85138716") end
placed[0]["m2"]=c
c=Debug.AddCard(48422921,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 猪突猛进
if not c then error("AddCard failed: 48422921") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(22996376,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 百兽王 贝希摩斯
if not c then error("AddCard failed: 22996376") end
placed[1]["m2"]=c
c=Debug.AddCard(48422921,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 猪突猛进
if not c then error("AddCard failed: 48422921") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
