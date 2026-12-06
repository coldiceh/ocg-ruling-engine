--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a5acf408aa079b33e42b5fcfb0f660a89a21fb9ca55bf894937dc01ed1ae7965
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
c=Debug.AddCard(53318263,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光之天穿 巴哈路蒂亚
if not c then error("AddCard failed: 53318263") end
c=Debug.AddCard(53318263,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光之天穿 巴哈路蒂亚
if not c then error("AddCard failed: 53318263") end
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m0"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m2"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m3"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32807846,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 增援
if not c then error("AddCard failed: 32807846") end
Debug.ReloadFieldEnd()
