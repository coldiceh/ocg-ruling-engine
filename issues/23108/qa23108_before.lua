--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c71512ab523ae2078dc3cca8d546f86ebe8a4f144b1752df24d5e123c88fd48e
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(75888208,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 梦魔镜的梦魔-伊刻罗斯
if not c then error("AddCard failed: 75888208") end
c=Debug.AddCard(14087893,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(5318639,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(74665651,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣光之梦魔镜
if not c then error("AddCard failed: 74665651") end
c=Debug.AddCard(18189187,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 梦魔镜的使徒-涅洛伊
if not c then error("AddCard failed: 18189187") end
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(49389190,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 梦魔镜的少女-伊刻罗斯
if not c then error("AddCard failed: 49389190") end
placed[0]["m1"]=c
c=Debug.AddCard(81210420,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔术礼帽
if not c then error("AddCard failed: 81210420") end
placed[0]["s0"]=c
c=Debug.AddCard(36468556,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 停战协定
if not c then error("AddCard failed: 36468556") end
placed[0]["s1"]=c
c=Debug.AddCard(1050355,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 黯黑之梦魔镜
if not c then error("AddCard failed: 1050355") end
-- P1 (core player 1)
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
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
