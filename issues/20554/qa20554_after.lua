--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5adbd6044e7991f674361c147bf7649249fd5b4bc8d03236e948cc84a580f127
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,40000,0,0)
Debug.SetPlayerInfo(0,40000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(48308134,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 幻煌龙的螺旋突
if not c then error("AddCard failed: 48308134") end
c=Debug.AddCard(75702749,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 幻煌龙的螺旋绞
if not c then error("AddCard failed: 75702749") end
c=Debug.AddCard(1197847,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 幻煌龙的螺旋波
if not c then error("AddCard failed: 1197847") end
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m0"]=c
c=Debug.AddCard(56649609,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 幻煌龙 螺旋
if not c then error("AddCard failed: 56649609") end
placed[1]["m1"]=c
c=Debug.AddCard(97795930,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 幻煌龙的天涡
if not c then error("AddCard failed: 97795930") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(40640057,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 栗子球
if not c then error("AddCard failed: 40640057") end
placed[0]["m0"]=c
c=Debug.AddCard(71625222,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 时间魔术师
if not c then error("AddCard failed: 71625222") end
placed[0]["m1"]=c
c=Debug.AddCard(62645025,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 幻影骑士团 失常磁环
if not c then error("AddCard failed: 62645025") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
