--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 09e8f3a3d6148ba29f02a9adfa537b29fffe57c27379307ee2827d1aeea4de52
  seed: 1  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(67287533,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 死之信息「A」
if not c then error("AddCard failed: 67287533") end
c=Debug.AddCard(31893528,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 死之信息「E」
if not c then error("AddCard failed: 31893528") end
c=Debug.AddCard(94212438,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 通灵盘
if not c then error("AddCard failed: 94212438") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,4,POS_FACEDOWN) -- spell/trap zone 4 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s4"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(51452091,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 王宫的通告
if not c then error("AddCard failed: 51452091") end
placed[1]["s0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
