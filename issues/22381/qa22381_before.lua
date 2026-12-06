--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 23c5f1599f1a29e741f1d120f61ec607020a1a67727f2a14790daafa977b962b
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
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(53303460,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔神仪-蜡烛人偶
if not c then error("AddCard failed: 53303460") end
c=Debug.AddCard(53303460,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔神仪-蜡烛人偶
if not c then error("AddCard failed: 53303460") end
c=Debug.AddCard(13482262,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔神仪的隐蔽房间
if not c then error("AddCard failed: 13482262") end
c=Debug.AddCard(53303460,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔神仪-蜡烛人偶
if not c then error("AddCard failed: 53303460") end
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m1"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m2"]=c
c=Debug.AddCard(75953262,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
placed[0]["m3"]=c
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
Debug.ReloadFieldEnd()
