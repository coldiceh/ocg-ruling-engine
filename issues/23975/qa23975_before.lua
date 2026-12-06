--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b7c983fa3a7e51c617f715e32b88813cdea9aebfa967a6970b31c41fd0081c40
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
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(34370473,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狮鹫的羽毛扫
if not c then error("AddCard failed: 34370473") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(73642296,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 屋敷童
if not c then error("AddCard failed: 73642296") end
c=Debug.AddCard(74078255,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 珠泪哀歌族·梅洛人鱼
if not c then error("AddCard failed: 74078255") end
c=Debug.AddCard(84330567,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 珠泪哀歌族·鲁莎卡人鱼
if not c then error("AddCard failed: 84330567") end
placed[1]["m0"]=c
c=Debug.AddCard(98127546,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 闭锁世界的冥神
if not c then error("AddCard failed: 98127546") end
placed[1]["m1"]=c
c=Debug.AddCard(40366667,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 灵王的波动
if not c then error("AddCard failed: 40366667") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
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
c=Debug.AddCard(82732705,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 技能抽取
if not c then error("AddCard failed: 82732705") end
c=Debug.AddCard(14554127,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 和平之像
if not c then error("AddCard failed: 14554127") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
