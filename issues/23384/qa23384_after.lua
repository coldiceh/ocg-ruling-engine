--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 7a46210873b4bc6866d2aae9b204b0636b3c49ebb26d5a20a37fe0bb76fda329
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(5318639,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(86541496,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 左腕的代偿
if not c then error("AddCard failed: 86541496") end
c=Debug.AddCard(55550921,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(91152256,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(27170599,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 不给糖就搞鬼计
if not c then error("AddCard failed: 27170599") end
placed[0]["s0"]=c
c=Debug.AddCard(7617062,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 鬼计博物馆
if not c then error("AddCard failed: 7617062") end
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
c=Debug.AddCard(58600555,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子光虫-核心菜粉蝶
if not c then error("AddCard failed: 58600555") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
