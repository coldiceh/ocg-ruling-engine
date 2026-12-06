--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7614389d41667ac7d4cb77d0cc71ee62b7341de69c1f3850ede0536a2ec53309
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
c=Debug.AddCard(20721928,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 电光侠
if not c then error("AddCard failed: 20721928") end
c=Debug.AddCard(28630501,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 妖仙兽 镰叁太刀
if not c then error("AddCard failed: 28630501") end
placed[0]["m2"]=c
c=Debug.AddCard(79861914,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 妖仙大旋风
if not c then error("AddCard failed: 79861914") end
placed[0]["s0"]=c
c=Debug.AddCard(75141056,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 英雄假面
if not c then error("AddCard failed: 75141056") end
placed[0]["s1"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s2"]=c
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m2"]=c
Debug.ReloadFieldEnd()
