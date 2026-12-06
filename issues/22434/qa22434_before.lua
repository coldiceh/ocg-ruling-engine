--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d8ae2d964266e63f3bba7615746c401b69af69736a9b14f9c26812c0be69837c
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
c=Debug.AddCard(4998619,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 方界超兽 破坏之乾闼尔
if not c then error("AddCard failed: 4998619") end
c=Debug.AddCard(41587307,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 折断的竹光
if not c then error("AddCard failed: 41587307") end
c=Debug.AddCard(40619825,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 恶魔之斧
if not c then error("AddCard failed: 40619825") end
c=Debug.AddCard(38606913,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 方界缘起
if not c then error("AddCard failed: 38606913") end
c=Debug.AddCard(15610297,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 方界胤 毗贾姆
if not c then error("AddCard failed: 15610297") end
placed[1]["m0"]=c
c=Debug.AddCard(15610297,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 方界胤 毗贾姆
if not c then error("AddCard failed: 15610297") end
placed[1]["m1"]=c
c=Debug.AddCard(15610297,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 方界胤 毗贾姆
if not c then error("AddCard failed: 15610297") end
placed[1]["m2"]=c
c=Debug.AddCard(38606913,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 方界缘起
if not c then error("AddCard failed: 38606913") end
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
c=Debug.AddCard(38517737,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼亚白龙
if not c then error("AddCard failed: 38517737") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
