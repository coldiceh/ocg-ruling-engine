--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 6d6d5c329b76ae271be0c294e35488aedb47b49e416af2d4606593f242402c1b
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
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(14087893,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(38699854,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 太阳之书
if not c then error("AddCard failed: 38699854") end
c=Debug.AddCard(70368879,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(5318639,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(45001322,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 书灵师·炽火燃点侠
if not c then error("AddCard failed: 45001322") end
c=Debug.AddCard(25789292,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
c=Debug.AddCard(83968380,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(97148796,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 龙辉巧-右枢α
if not c then error("AddCard failed: 97148796") end
c=Debug.AddCard(22420202,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 龙辉巧-天厨一δ
if not c then error("AddCard failed: 22420202") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(60238002,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 亚空间物质回送装置
if not c then error("AddCard failed: 60238002") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
c=Debug.AddCard(18890039,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 书灵师崛起
if not c then error("AddCard failed: 18890039") end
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
c=Debug.AddCard(70368879,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(4042268,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 岛龟
if not c then error("AddCard failed: 4042268") end
placed[0]["m0"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m1"]=c
c=Debug.AddCard(19230407,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 给死者的供物
if not c then error("AddCard failed: 19230407") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
