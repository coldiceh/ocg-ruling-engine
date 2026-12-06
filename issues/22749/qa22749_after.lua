--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d823f6c9174afa7f697aee3d14a5501e98f6d1c8ed39c90ae2a7474b8c3bbb23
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
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(78868776,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 剑斗兽 绳斗
if not c then error("AddCard failed: 78868776") end
c=Debug.AddCard(42592719,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 剑斗兽 亚历山大
if not c then error("AddCard failed: 42592719") end
c=Debug.AddCard(31247589,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 剑斗兽 双斗
if not c then error("AddCard failed: 31247589") end
c=Debug.AddCard(52502677,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 剑斗兽 女斗
if not c then error("AddCard failed: 52502677") end
c=Debug.AddCard(72246674,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 剑斗兽 骏斗
if not c then error("AddCard failed: 72246674") end
c=Debug.AddCard(78868776,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 剑斗兽 绳斗
if not c then error("AddCard failed: 78868776") end
placed[1]["m0"]=c
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m1"]=c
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
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
