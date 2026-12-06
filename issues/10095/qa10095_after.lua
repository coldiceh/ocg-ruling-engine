--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a971dd8f075ee02db54572a2c2eb77e0d829d2c09e3299dbb105af2ee3a13bcc
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(34370473,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(79968632,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 六武众的影忍术
if not c then error("AddCard failed: 79968632") end
c=Debug.AddCard(27782503,0,0,LOCATION_REMOVED,0,POS_FACEUP,true) -- banished 六武众-伊郎
if not c then error("AddCard failed: 27782503") end
c=Debug.AddCard(71207871,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 影六武众-风魔
if not c then error("AddCard failed: 71207871") end
placed[0]["m0"]=c
c=Debug.AddCard(7291576,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 影六武众-玄蕃
if not c then error("AddCard failed: 7291576") end
placed[0]["m1"]=c
c=Debug.AddCard(44686185,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 影六武众-初芽
if not c then error("AddCard failed: 44686185") end
placed[0]["m2"]=c
c=Debug.AddCard(70180284,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 影六武众-道治
if not c then error("AddCard failed: 70180284") end
placed[0]["m3"]=c
c=Debug.AddCard(6579928,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 影六武众-木猿
if not c then error("AddCard failed: 6579928") end
placed[0]["m4"]=c
c=Debug.AddCard(33964637,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 影六武众-理伴
if not c then error("AddCard failed: 33964637") end
placed[0]["m5"]=c
-- P1 (core player 1)
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
