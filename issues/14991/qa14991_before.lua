--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b9ff5bad5c4b780afe12384ad43f12cae9a3fc00638766a043d433696ac1368a
  seed: 7  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,40000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(14087893,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(38699854,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 太阳之书
if not c then error("AddCard failed: 38699854") end
c=Debug.AddCard(44708154,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 浮世绘朋克 惊龙
if not c then error("AddCard failed: 44708154") end
c=Debug.AddCard(18313046,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 浮世绘朋克 升鲤
if not c then error("AddCard failed: 18313046") end
placed[1]["m0"]=c
c=Debug.AddCard(13258285,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 浮世绘朋克 娑乐斋
if not c then error("AddCard failed: 13258285") end
placed[1]["m1"]=c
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
c=Debug.AddCard(13140300,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 神龙之圣刻印
if not c then error("AddCard failed: 13140300") end
placed[0]["m0"]=c
c=Debug.AddCard(13140300,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 神龙之圣刻印
if not c then error("AddCard failed: 13140300") end
placed[0]["m1"]=c
c=Debug.AddCard(13140300,0,0,LOCATION_MZONE,2,POS_FACEUP_DEFENSE,true) -- monster zone 2 神龙之圣刻印
if not c then error("AddCard failed: 13140300") end
placed[0]["m2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
