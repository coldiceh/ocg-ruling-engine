--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 151573c02371a821d0456c90a19084a94afe3437ee29ee0cd8e4f66c3979ffaa
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(14087893,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(50855622,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超骑甲虫 绝对大力独角仙
if not c then error("AddCard failed: 50855622") end
c=Debug.AddCard(15367030,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蟑螂球
if not c then error("AddCard failed: 15367030") end
placed[0]["m0"]=c
c=Debug.AddCard(16587243,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 新虫
if not c then error("AddCard failed: 16587243") end
placed[0]["m1"]=c
c=Debug.AddCard(26566878,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 恶魔蝎
if not c then error("AddCard failed: 26566878") end
placed[0]["m2"]=c
c=Debug.AddCard(32569498,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 屎壳郎
if not c then error("AddCard failed: 32569498") end
placed[0]["m3"]=c
c=Debug.AddCard(82732705,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 技能抽取
if not c then error("AddCard failed: 82732705") end
placed[0]["s0"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
