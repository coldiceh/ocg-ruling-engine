--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d0d945b045e40a54b242292df0b5baa2a073856610d61a987564abcb3eae5993
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(19523799,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(7572887,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 异次元的女战士
if not c then error("AddCard failed: 7572887") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(70368879,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(34124316,0,0,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 电子壶
if not c then error("AddCard failed: 34124316") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
