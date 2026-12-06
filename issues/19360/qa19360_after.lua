--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3fc57624a51a3f57d50b32546e90c4ace509a2b2e57efa10c45a2ba6df086870
  seed: 1  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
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
c=Debug.AddCard(4035199,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 形体抓取者
if not c then error("AddCard failed: 4035199") end
c=Debug.AddCard(46609443,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 混沌终结王
if not c then error("AddCard failed: 46609443") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_NORMAL,LOCATION_HAND)
c=Debug.AddCard(5318639,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(98827725,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 幻影骑士团 阴暗布面甲
if not c then error("AddCard failed: 98827725") end
placed[1]["s0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
