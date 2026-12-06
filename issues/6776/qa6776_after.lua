--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: eadeafd6ba53d4584d34b5dd36629ec182040154e157cc82f4c389eed678b5c9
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(94820406,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 暗黑融合
if not c then error("AddCard failed: 94820406") end
c=Debug.AddCard(31036355,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强制转移
if not c then error("AddCard failed: 31036355") end
c=Debug.AddCard(20721928,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 电光侠
if not c then error("AddCard failed: 20721928") end
c=Debug.AddCard(84327329,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 元素英雄 黏土侠
if not c then error("AddCard failed: 84327329") end
c=Debug.AddCard(14087893,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(21947653,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 邪心英雄 闪电巨魔
if not c then error("AddCard failed: 21947653") end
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
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m0"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
