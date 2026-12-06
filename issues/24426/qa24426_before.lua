--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2e779248bfa66255d2f8056ee655fb3ab35900c2308f8f0c2404a1215a067557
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(101307051,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 不死的太阳神
if not c then error("AddCard failed: 101307051") end
c=Debug.AddCard(101307073,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 太阳神的守护者-神·史莱姆
if not c then error("AddCard failed: 101307073") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(14087893,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 月之书
if not c then error("AddCard failed: 14087893") end
placed[1]["s0"]=c
c=Debug.AddCard(25789292,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
