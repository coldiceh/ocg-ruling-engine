--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bf39ce8f4f70902fa9efeae91b718559f66f4544f821128a26de4dc3ae3a7b41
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
c=Debug.AddCard(53129443,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(1845204,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 简易融合
if not c then error("AddCard failed: 1845204") end
c=Debug.AddCard(17881964,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 暗黑火炎龙
if not c then error("AddCard failed: 17881964") end
c=Debug.AddCard(28053763,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 机龙生成器
if not c then error("AddCard failed: 28053763") end
placed[1]["s0"]=c
-- P1 (core player 0)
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
c=Debug.AddCard(29843091,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 扰乱三人组
if not c then error("AddCard failed: 29843091") end
placed[0]["s0"]=c
c=Debug.AddCard(14470845,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 扰乱二人组
if not c then error("AddCard failed: 14470845") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
