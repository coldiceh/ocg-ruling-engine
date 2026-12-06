--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c1845cb05deb50e516ead4f4d22bbdaa92317bc1b470539d302754e7a15842cd
  seed: 2  first player (label): P0  -> core player 0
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
c=Debug.AddCard(53129443,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(4178474,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 雷破
if not c then error("AddCard failed: 4178474") end
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(49511705,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 铳炮击
if not c then error("AddCard failed: 49511705") end
c=Debug.AddCard(25551951,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 回膛手枪龙
if not c then error("AddCard failed: 25551951") end
placed[0]["m0"]=c
c=Debug.AddCard(49511705,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 铳炮击
if not c then error("AddCard failed: 49511705") end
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
c=Debug.AddCard(87997872,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 斯芬克斯·安德鲁吉尼斯
if not c then error("AddCard failed: 87997872") end
c=Debug.AddCard(15013468,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 斯芬克斯·安德鲁
if not c then error("AddCard failed: 15013468") end
placed[1]["m0"]=c
c=Debug.AddCard(51402177,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 斯芬克斯·迪蕾雅
if not c then error("AddCard failed: 51402177") end
placed[1]["m1"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
