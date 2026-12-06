--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 78b18cbfc10bae72bba6fb597cf9c48f907d489892625e225bb155d68a3c0011
  seed: 7  first player (label): P1  -> core player 0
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
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(52340444,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 闪刀机-大黄蜂浮游单元
if not c then error("AddCard failed: 52340444") end
c=Debug.AddCard(25123082,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水卜之魔导书
if not c then error("AddCard failed: 25123082") end
c=Debug.AddCard(50005218,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 闪刀空域-零区
if not c then error("AddCard failed: 50005218") end
c=Debug.AddCard(46448938,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔导书的神判
if not c then error("AddCard failed: 46448938") end
c=Debug.AddCard(63166095,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 闪刀起动-交闪
if not c then error("AddCard failed: 63166095") end
c=Debug.AddCard(25733157,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 闪刀机-鹰式推进器
if not c then error("AddCard failed: 25733157") end
c=Debug.AddCard(34433770,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 闪刀亚式-双纽闪门
if not c then error("AddCard failed: 34433770") end
c=Debug.AddCard(63288573,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 闪刀姬-燎里
if not c then error("AddCard failed: 63288573") end
c=Debug.AddCard(90673288,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 闪刀姬-雫空
if not c then error("AddCard failed: 90673288") end
c=Debug.AddCard(89208725,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 虚拟世界
if not c then error("AddCard failed: 89208725") end
placed[1]["s1"]=c
c=Debug.AddCard(24010609,1,1,LOCATION_SZONE,2,POS_FACEUP) -- spell/trap zone 2 闪刀机关-多任务战刀机
if not c then error("AddCard failed: 24010609") end
placed[1]["s2"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s3"]=c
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
c=Debug.AddCard(14558127,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灰流丽
if not c then error("AddCard failed: 14558127") end
c=Debug.AddCard(91152256,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(77414722,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔法干扰阵
if not c then error("AddCard failed: 77414722") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
