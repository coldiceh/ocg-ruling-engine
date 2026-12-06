--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6f2493052ef77030af23b980c3eb40efe79ce869cb91d82381f38b99c63e0f20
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
c=Debug.AddCard(22398665,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 流星辉巧群
if not c then error("AddCard failed: 22398665") end
c=Debug.AddCard(69815951,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 龙仪巧-天龙流星DRA
if not c then error("AddCard failed: 69815951") end
c=Debug.AddCard(66523544,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 超次元机器人 银河破坏王
if not c then error("AddCard failed: 66523544") end
placed[1]["m0"]=c
-- P1 (core player 0)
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
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_GRAVE)
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_GRAVE)
Debug.ReloadFieldEnd()
