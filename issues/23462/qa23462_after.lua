--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5377c7c6e17e0841626f9fc89100d1e0bc1bed71c7c5cb703dd54617407dc258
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
c=Debug.AddCard(2971090,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 战神 奥利安
if not c then error("AddCard failed: 2971090") end
c=Debug.AddCard(46052429,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 高等仪式术
if not c then error("AddCard failed: 46052429") end
c=Debug.AddCard(99427357,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 电子化天使-那沙帝弥-
if not c then error("AddCard failed: 99427357") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(77235086,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子化天使-弁天-
if not c then error("AddCard failed: 77235086") end
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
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
c=Debug.AddCard(95440946,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 黄金卿 黄金国巫妖
if not c then error("AddCard failed: 95440946") end
placed[1]["m0"]=c
c=Debug.AddCard(90846359,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 群雄割据
if not c then error("AddCard failed: 90846359") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
