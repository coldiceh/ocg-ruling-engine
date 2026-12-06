--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4b743ac9301a9a7f294bbfb6adfe50c064b06828107240650359dc5aaa75def0
  seed: 7  first player (label): P1  -> core player 0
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
c=Debug.AddCard(72332074,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超级量子必杀 阿尔方球
if not c then error("AddCard failed: 72332074") end
c=Debug.AddCard(12369277,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 超级量子战士 蓝光层
if not c then error("AddCard failed: 12369277") end
placed[1]["m0"]=c
c=Debug.AddCard(59975920,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 超级量子战士 红光层
if not c then error("AddCard failed: 59975920") end
placed[1]["m1"]=c
c=Debug.AddCard(73422829,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 超级量子战士 白光层
if not c then error("AddCard failed: 73422829") end
placed[1]["m2"]=c
-- P1 (core player 0)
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
c=Debug.AddCard(73915051,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 替罪羊
if not c then error("AddCard failed: 73915051") end
c=Debug.AddCard(44508094,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星尘龙
if not c then error("AddCard failed: 44508094") end
Debug.ReloadFieldEnd()
