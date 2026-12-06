--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6896e6ccc0c15cc557702ee3e5ab57dd0027fa5cab360327fa98ff56aae4cc58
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
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(36553319,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 彼岸的恶鬼 法尔法雷洛
if not c then error("AddCard failed: 36553319") end
c=Debug.AddCard(81439173,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 愚蠢的埋葬
if not c then error("AddCard failed: 81439173") end
c=Debug.AddCard(84764038,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 彼岸的恶鬼 斯卡尔米利奥内
if not c then error("AddCard failed: 84764038") end
c=Debug.AddCard(51606429,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 幻影骑士团 墓盾
if not c then error("AddCard failed: 51606429") end
placed[0]["s0"]=c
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
