--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ff58258320702311c2fb705abfb802c158997ecbeb79a7fa17baebd8f04fb498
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
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m1"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m2"]=c
c=Debug.AddCard(84327329,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 元素英雄 黏土侠
if not c then error("AddCard failed: 84327329") end
placed[0]["m3"]=c
c=Debug.AddCard(97268402,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
placed[0]["m4"]=c
c=Debug.AddCard(41999284,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 连接栗子球
if not c then error("AddCard failed: 41999284") end
placed[0]["m5"]=c
c=Debug.AddCard(69868555,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 巨神龙的遗迹
if not c then error("AddCard failed: 69868555") end
placed[0]["s0"]=c
c=Debug.AddCard(82732705,0,0,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 技能抽取
if not c then error("AddCard failed: 82732705") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
