--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 33cb145fc5316b21d6e26f5027a30412a30506842e1925de022b7a6023ab6a52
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
c=Debug.AddCard(14087893,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 月之书
if not c then error("AddCard failed: 14087893") end
c=Debug.AddCard(25789292,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
c=Debug.AddCard(2009101,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 黑羽-疾风之盖尔
if not c then error("AddCard failed: 2009101") end
placed[1]["m0"]=c
c=Debug.AddCard(12607053,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 和睦的使者
if not c then error("AddCard failed: 12607053") end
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(23274061,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 电气红松鼠
if not c then error("AddCard failed: 23274061") end
placed[0]["m0"]=c
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m1"]=c
c=Debug.AddCard(98434877,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 水魔神-斯迦
if not c then error("AddCard failed: 98434877") end
placed[0]["m2"]=c
c=Debug.AddCard(12607053,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 和睦的使者
if not c then error("AddCard failed: 12607053") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
