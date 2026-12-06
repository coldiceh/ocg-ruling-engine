--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bb3fec385564b91d76cafeb23fc601ce570d8fdcd9cf4cf0f3ac8082515ee440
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
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32274490,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(55550921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32274490,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(55144522,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(89631139,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(1295111,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 转生炎兽的圣域
if not c then error("AddCard failed: 1295111") end
c=Debug.AddCard(60279710,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 电子界魔法师
if not c then error("AddCard failed: 60279710") end
c=Debug.AddCard(36033786,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子界男巫
if not c then error("AddCard failed: 36033786") end
placed[0]["m0"]=c
c=Debug.AddCard(71413901,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔导战士 破坏者
if not c then error("AddCard failed: 71413901") end
placed[0]["m1"]=c
c=Debug.AddCard(95027497,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 忍者头领 半藏
if not c then error("AddCard failed: 95027497") end
placed[0]["m2"]=c
c=Debug.AddCard(11384280,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 加农炮兵
if not c then error("AddCard failed: 11384280") end
placed[0]["m4"]=c
c=Debug.AddCard(36261276,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 亚空间物质传送装置
if not c then error("AddCard failed: 36261276") end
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
c=Debug.AddCard(55550921,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 格斗战士 阿提米特
if not c then error("AddCard failed: 55550921") end
c=Debug.AddCard(12580477,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 雷击
if not c then error("AddCard failed: 12580477") end
c=Debug.AddCard(32274490,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白骨
if not c then error("AddCard failed: 32274490") end
placed[1]["m0"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s0"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
