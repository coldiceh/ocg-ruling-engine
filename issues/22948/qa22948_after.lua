--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 088f7e36e8358c917c7a2896a977a6db44aaedca4986ed1d0dd2a794568c9406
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
c=Debug.AddCard(54447022,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 灵魂补充
if not c then error("AddCard failed: 54447022") end
c=Debug.AddCard(52038441,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 朔夜时雨
if not c then error("AddCard failed: 52038441") end
c=Debug.AddCard(32864,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(89631139,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(88819587,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 宝贝龙
if not c then error("AddCard failed: 88819587") end
c=Debug.AddCard(26976414,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 海皇的长枪兵
if not c then error("AddCard failed: 26976414") end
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
c=Debug.AddCard(27204311,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 原始生命态 尼比鲁
if not c then error("AddCard failed: 27204311") end
c=Debug.AddCard(69247929,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 基因狼人
if not c then error("AddCard failed: 69247929") end
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
