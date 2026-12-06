--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 02f0db94e55863654f54e4719148c8230ea3fa128180661b6fa57c1c3f72797b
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
c=Debug.AddCard(70939418,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 疾行机人 OMK口香糖
if not c then error("AddCard failed: 70939418") end
c=Debug.AddCard(70913714,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 古神 哈斯塔
if not c then error("AddCard failed: 70913714") end
c=Debug.AddCard(21844576,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 元素英雄 羽翼侠
if not c then error("AddCard failed: 21844576") end
placed[0]["m0"]=c
c=Debug.AddCard(32274490,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 白骨
if not c then error("AddCard failed: 32274490") end
placed[0]["m1"]=c
c=Debug.AddCard(36468556,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 停战协定
if not c then error("AddCard failed: 36468556") end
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
c=Debug.AddCard(11384280,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 加农炮兵
if not c then error("AddCard failed: 11384280") end
placed[1]["m0"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
c=Debug.AddCard(32274490,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 白骨
if not c then error("AddCard failed: 32274490") end
placed[1]["m2"]=c
c=Debug.AddCard(14087893,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 月之书
if not c then error("AddCard failed: 14087893") end
placed[1]["s0"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
