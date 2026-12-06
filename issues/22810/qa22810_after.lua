--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: ac29f058219a34369763c298e60863877a22619cf3c06c25afb697b1f78fa7cf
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
c=Debug.AddCard(27204311,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 原始生命态 尼比鲁
if not c then error("AddCard failed: 27204311") end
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
c=Debug.AddCard(54447022,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灵魂补充
if not c then error("AddCard failed: 54447022") end
c=Debug.AddCard(53129443,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(423585,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 召唤僧
if not c then error("AddCard failed: 423585") end
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(91152256,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(55550921,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(32274490,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(11091375,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 蓝宝石龙
if not c then error("AddCard failed: 11091375") end
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
