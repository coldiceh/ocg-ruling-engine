--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 32e0e9be9967bc3a8d3a4d4cd4e91e88246ecc0fa4bb9155f2bbb2547896e8a9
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
c=Debug.AddCard(69247929,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 基因狼人
if not c then error("AddCard failed: 69247929") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(5318639,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(83764718,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(14087893,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(32274490,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(74131780,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 流氓佣兵部队
if not c then error("AddCard failed: 74131780") end
c=Debug.AddCard(11961740,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 时间胶囊
if not c then error("AddCard failed: 11961740") end
c=Debug.AddCard(11961740,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 时间胶囊
if not c then error("AddCard failed: 11961740") end
c=Debug.AddCard(11961740,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 时间胶囊
if not c then error("AddCard failed: 11961740") end
c=Debug.AddCard(11961740,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 时间胶囊
if not c then error("AddCard failed: 11961740") end
-- P1 (core player 1)
c=Debug.AddCard(55144522,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(81439173,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 愚蠢的埋葬
if not c then error("AddCard failed: 81439173") end
c=Debug.AddCard(83968380,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(53129443,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(55550921,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(73542331,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 俱舍怒威族的香格里拉茧
if not c then error("AddCard failed: 73542331") end
placed[1]["m0"]=c
t=Debug.AddCard(46986414,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 黑魔术师
if not t then error("overlay AddCard failed: 46986414") end
c=Debug.AddCard(34124316,1,1,LOCATION_MZONE,1,POS_FACEDOWN_DEFENSE,true) -- monster zone 1 电子壶
if not c then error("AddCard failed: 34124316") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
