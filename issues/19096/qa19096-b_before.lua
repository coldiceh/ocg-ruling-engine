--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4327386d5c6cb92d8bca6db9a9a50b494c85af74725c533dec945372d9eb1805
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(41589166,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 天下人 紫炎
if not c then error("AddCard failed: 41589166") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_NORMAL,LOCATION_HAND)
c=Debug.AddCard(43959432,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 变形黏土要塞
if not c then error("AddCard failed: 43959432") end
placed[0]["s0"]=c
c=Debug.AddCard(5318639,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 旋风
if not c then error("AddCard failed: 5318639") end
placed[0]["s2"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
