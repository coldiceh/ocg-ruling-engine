--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d06c50a8e05785e4e3ed6bf1c2656696c89312b3b11eb954190a7c622db3d185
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(9097866,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 交叉调试瓢虫
if not c then error("AddCard failed: 9097866") end
c=Debug.AddCard(60303245,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 转生炎兽 独角兔
if not c then error("AddCard failed: 60303245") end
c=Debug.AddCard(1861629,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 解码语者
if not c then error("AddCard failed: 1861629") end
c=Debug.AddCard(29301450,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave S：P小夜骑士
if not c then error("AddCard failed: 29301450") end
c=Debug.AddCard(53413628,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 码语者
if not c then error("AddCard failed: 53413628") end
placed[1]["m0"]=c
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
c=Debug.AddCard(77637979,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 LAN喙嘴龙
if not c then error("AddCard failed: 77637979") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
