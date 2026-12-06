--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0f7351274f8d66b4732959ed68fd1b459f42badb2d5e089a441afb46a8cb0a77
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(75672051,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑牙之魔术师
if not c then error("AddCard failed: 75672051") end
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(1845204,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 简易融合
if not c then error("AddCard failed: 1845204") end
c=Debug.AddCard(4042268,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(26435595,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 圣菓使 考维曲天使
if not c then error("AddCard failed: 26435595") end
c=Debug.AddCard(71625222,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 时间魔术师
if not c then error("AddCard failed: 71625222") end
placed[1]["m0"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s1"]=c
c=Debug.AddCard(55795155,1,1,LOCATION_SZONE,2,POS_FACEUP) -- spell/trap zone 2 灵摆进化
if not c then error("AddCard failed: 55795155") end
placed[1]["s2"]=c
c=Debug.AddCard(14920218,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone 贱龙之魔术师
if not c then error("AddCard failed: 14920218") end
c=Debug.AddCard(51531505,1,1,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone 龙穴之魔术师
if not c then error("AddCard failed: 51531505") end
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(95886782,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 异热同心武器-天风精灵翼
if not c then error("AddCard failed: 95886782") end
c=Debug.AddCard(19523799,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 昼夜的大火灾
if not c then error("AddCard failed: 19523799") end
c=Debug.AddCard(84013237,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
placed[0]["m0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
