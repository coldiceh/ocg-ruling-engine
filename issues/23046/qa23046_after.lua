--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1bb12fcb44b373f3f4182e39559635b8f04cd541764b203b2a89b260a839fa4c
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(41209827,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 凶饿毒融合龙
if not c then error("AddCard failed: 41209827") end
c=Debug.AddCard(48461764,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 紫毒之魔术师
if not c then error("AddCard failed: 48461764") end
placed[0]["m0"]=c
c=Debug.AddCard(75672051,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 黑牙之魔术师
if not c then error("AddCard failed: 75672051") end
placed[0]["m1"]=c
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
c=Debug.AddCard(26273196,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 时间魔导士
if not c then error("AddCard failed: 26273196") end
placed[1]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
