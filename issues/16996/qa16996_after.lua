--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: fb504433d9e31ceef5320c7308525a822188178ec7657d3676c8a57b59b7cdd5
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
c=Debug.AddCard(65422840,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 酒吞童子
if not c then error("AddCard failed: 65422840") end
c=Debug.AddCard(92826944,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 马头鬼
if not c then error("AddCard failed: 92826944") end
c=Debug.AddCard(53129443,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(73779005,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 德拉科尼亚的兽龙骑兵
if not c then error("AddCard failed: 73779005") end
c=Debug.AddCard(13760677,1,1,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone P·M 捕获者
if not c then error("AddCard failed: 13760677") end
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
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m0"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m1"]=c
c=Debug.AddCard(74701381,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA改造手术
if not c then error("AddCard failed: 74701381") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
