--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2643d8d24aa04ca3f76e9be8f05c8175ff10a9dc0f63b22e014fc7b7a3e30a4f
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(17209452,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 杀手级调整曲·旋钮手
if not c then error("AddCard failed: 17209452") end
c=Debug.AddCard(17209452,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 杀手级调整曲·旋钮手
if not c then error("AddCard failed: 17209452") end
c=Debug.AddCard(41069676,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 杀手级调整曲响度战争
if not c then error("AddCard failed: 41069676") end
c=Debug.AddCard(16509007,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 杀手级调整曲·混音手
if not c then error("AddCard failed: 16509007") end
placed[0]["m0"]=c
c=Debug.AddCard(43904702,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 杀手级调整曲·削波手
if not c then error("AddCard failed: 43904702") end
placed[0]["m1"]=c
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
Debug.ReloadFieldEnd()
