--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 839fbda146f4b6c5783aa2a60bf85bda7bcc01e02d4bb69bd493c7cd3a6d2047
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
c=Debug.AddCard(69327790,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 烈风帝 莱扎
if not c then error("AddCard failed: 69327790") end
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m0"]=c
c=Debug.AddCard(32274490,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 白骨
if not c then error("AddCard failed: 32274490") end
placed[1]["m1"]=c
-- P1 (core player 0)
c=Debug.AddCard(69247929,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 基因狼人
if not c then error("AddCard failed: 69247929") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(55550921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(32274490,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(5560911,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 亡龙之战栗-死欲龙
if not c then error("AddCard failed: 5560911") end
c=Debug.AddCard(32864,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(49881766,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 恶魔士兵
if not c then error("AddCard failed: 49881766") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
