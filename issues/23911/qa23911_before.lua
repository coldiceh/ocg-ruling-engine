--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 30a89bd2fad50fc7188ea253c69f4cd3a787207ee7aeef9681438a244ad6c0db
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,5000,0,0)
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
c=Debug.AddCard(91499077,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 我我我侍
if not c then error("AddCard failed: 91499077") end
placed[1]["m0"]=c
t=Debug.AddCard(32864,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 第13人的埋葬者
if not t then error("overlay AddCard failed: 32864") end
t=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 精灵剑士
if not t then error("overlay AddCard failed: 91152256") end
c=Debug.AddCard(14507213,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 同调素材
if not c then error("AddCard failed: 14507213") end
placed[1]["s2"]=c
c=Debug.AddCard(27243130,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
placed[1]["s3"]=c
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
c=Debug.AddCard(72302403,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 光之护封剑
if not c then error("AddCard failed: 72302403") end
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m1"]=c
c=Debug.AddCard(57069605,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魂之冰结
if not c then error("AddCard failed: 57069605") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
