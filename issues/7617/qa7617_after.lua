--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 497119b5701774cd538f5b9c035e7408260c80926a0011b12a20fd3717797ff3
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
c=Debug.AddCard(69247929,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 基因狼人
if not c then error("AddCard failed: 69247929") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32274490,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(55550921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(39238953,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 天声的服从
if not c then error("AddCard failed: 39238953") end
c=Debug.AddCard(13093792,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 命运英雄 钻石人
if not c then error("AddCard failed: 13093792") end
placed[0]["m0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(55550921,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
Debug.ReloadFieldEnd()
