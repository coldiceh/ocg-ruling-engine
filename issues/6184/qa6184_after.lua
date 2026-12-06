--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3327d57815bd76476dd903c867340ffa4046dbc2a4e941a0a0ca61e0a503c6ca
  seed: 1  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,300,0,0)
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
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(70903634,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右腕
if not c then error("AddCard failed: 70903634") end
c=Debug.AddCard(33396948,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 被封印的艾克佐迪亚
if not c then error("AddCard failed: 33396948") end
c=Debug.AddCard(44519536,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 被封印者的左足
if not c then error("AddCard failed: 44519536") end
c=Debug.AddCard(8124921,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 被封印者的右足
if not c then error("AddCard failed: 8124921") end
c=Debug.AddCard(7902349,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 被封印者的左腕
if not c then error("AddCard failed: 7902349") end
c=Debug.AddCard(79571449,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 天使的施舍
if not c then error("AddCard failed: 79571449") end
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
c=Debug.AddCard(98139712,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 死灵的引诱
if not c then error("AddCard failed: 98139712") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
