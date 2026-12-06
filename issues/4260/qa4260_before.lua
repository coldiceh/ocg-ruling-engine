--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ba270319d8e8642f5b7cc669e73ec936e293286958fe3f8f467da6cdc9dd0e15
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
c=Debug.AddCard(24094653,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(70117860,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 风魔女-雪铃
if not c then error("AddCard failed: 70117860") end
c=Debug.AddCard(14577226,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 风魔女-冬铃
if not c then error("AddCard failed: 14577226") end
c=Debug.AddCard(25793414,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 风魔女-水晶钟
if not c then error("AddCard failed: 25793414") end
c=Debug.AddCard(43722862,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 风魔女-冰铃
if not c then error("AddCard failed: 43722862") end
placed[1]["m0"]=c
c=Debug.AddCard(71007216,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 风魔女-玻璃铃
if not c then error("AddCard failed: 71007216") end
placed[1]["m1"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m2"]=c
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
c=Debug.AddCard(26412047,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 槌击
if not c then error("AddCard failed: 26412047") end
c=Debug.AddCard(29843091,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 扰乱三人组
if not c then error("AddCard failed: 29843091") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
