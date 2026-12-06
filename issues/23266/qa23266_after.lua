--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a7a7b172bdc3def272420b5ae3eca14bf5fb6efc2a90b51260af28d39ae6db49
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
c=Debug.AddCard(21844576,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 羽翼侠
if not c then error("AddCard failed: 21844576") end
c=Debug.AddCard(37630732,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 力量结合
if not c then error("AddCard failed: 37630732") end
c=Debug.AddCard(70368879,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(80161395,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 神秘的中华锅
if not c then error("AddCard failed: 80161395") end
c=Debug.AddCard(75141056,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 英雄假面
if not c then error("AddCard failed: 75141056") end
c=Debug.AddCard(1546123,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 电子终结龙
if not c then error("AddCard failed: 1546123") end
c=Debug.AddCard(79229522,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 嵌合要塞龙
if not c then error("AddCard failed: 79229522") end
c=Debug.AddCard(37542782,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 铠皇龙-电子暗黑终结龙
if not c then error("AddCard failed: 37542782") end
c=Debug.AddCard(5370235,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子暗黑嵌合体
if not c then error("AddCard failed: 5370235") end
placed[0]["m0"]=c
c=Debug.AddCard(64631466,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 纳祭之魔
if not c then error("AddCard failed: 64631466") end
placed[0]["m1"]=c
c=Debug.AddCard(5370235,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 电子暗黑嵌合体
if not c then error("AddCard failed: 5370235") end
placed[0]["m2"]=c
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
c=Debug.AddCard(70095154,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子龙
if not c then error("AddCard failed: 70095154") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
