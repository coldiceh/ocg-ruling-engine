--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f74c3fa585a527d6895905d715de56aba784a889020ff880e159972817e1b379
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
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(26534688,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 深海之都 墨瓦腊泥加
if not c then error("AddCard failed: 26534688") end
c=Debug.AddCard(65749035,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 冰结界之龙 天枪龙
if not c then error("AddCard failed: 65749035") end
c=Debug.AddCard(487395,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 水精灵
if not c then error("AddCard failed: 487395") end
placed[0]["m0"]=c
c=Debug.AddCard(6631034,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 冰霜腕龙
if not c then error("AddCard failed: 6631034") end
placed[0]["m1"]=c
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
c=Debug.AddCard(75953262,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
c=Debug.AddCard(44508094,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星尘龙
if not c then error("AddCard failed: 44508094") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(30459350,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 王宫的铁壁
if not c then error("AddCard failed: 30459350") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
