--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b73e36a645f85a01a93db44421fbf6288d267d19f9ff3ffdfcb91acf82b47af7
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(19230407,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 给死者的供物
if not c then error("AddCard failed: 19230407") end
c=Debug.AddCard(54447022,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灵魂补充
if not c then error("AddCard failed: 54447022") end
c=Debug.AddCard(9190563,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave RAM云雄羊
if not c then error("AddCard failed: 9190563") end
c=Debug.AddCard(34472920,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 蜜罐机器人
if not c then error("AddCard failed: 34472920") end
c=Debug.AddCard(1861629,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 解码语者
if not c then error("AddCard failed: 1861629") end
c=Debug.AddCard(36033786,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电子界男巫
if not c then error("AddCard failed: 36033786") end
placed[0]["m0"]=c
c=Debug.AddCard(14505685,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 电子界整流员
if not c then error("AddCard failed: 14505685") end
placed[0]["m1"]=c
c=Debug.AddCard(10813327,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 打草惹蛇
if not c then error("AddCard failed: 10813327") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(11375683,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 廷达魔三角之三位一体
if not c then error("AddCard failed: 11375683") end
c=Debug.AddCard(94365540,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 廷达魔三角之底边守卫者
if not c then error("AddCard failed: 94365540") end
placed[1]["m0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
