--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d68fa4649012a2d0223d2d9ec83ce1bb646a9906de0426c3c41495d1be4a0bf7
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
c=Debug.AddCard(75141056,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 英雄假面
if not c then error("AddCard failed: 75141056") end
c=Debug.AddCard(2403771,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 动力工具龙
if not c then error("AddCard failed: 2403771") end
c=Debug.AddCard(63977008,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 废品同调士
if not c then error("AddCard failed: 63977008") end
placed[0]["m0"]=c
c=Debug.AddCard(62125438,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 同调士运送者
if not c then error("AddCard failed: 62125438") end
placed[0]["m1"]=c
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m2"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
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
Debug.ReloadFieldEnd()
