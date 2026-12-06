--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b21b941550727e1b49a04990607d74c0575bd26fb2a1a86121f903485163d285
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
c=Debug.AddCard(88923963,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣骑士 伊文
if not c then error("AddCard failed: 88923963") end
c=Debug.AddCard(88923963,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣骑士 伊文
if not c then error("AddCard failed: 88923963") end
c=Debug.AddCard(88923963,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣骑士 伊文
if not c then error("AddCard failed: 88923963") end
c=Debug.AddCard(88923963,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣骑士 伊文
if not c then error("AddCard failed: 88923963") end
c=Debug.AddCard(88923963,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 圣骑士 伊文
if not c then error("AddCard failed: 88923963") end
c=Debug.AddCard(73359475,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 圣骑士 珀西瓦尔
if not c then error("AddCard failed: 73359475") end
c=Debug.AddCard(5361816,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 佩里诺尔
if not c then error("AddCard failed: 5361816") end
c=Debug.AddCard(7721912,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士的持枪者
if not c then error("AddCard failed: 7721912") end
c=Debug.AddCard(13391185,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 加拉哈德
if not c then error("AddCard failed: 13391185") end
c=Debug.AddCard(19680539,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 高文
if not c then error("AddCard failed: 19680539") end
c=Debug.AddCard(30575681,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 贝德维尔
if not c then error("AddCard failed: 30575681") end
c=Debug.AddCard(34242278,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士的持盾者
if not c then error("AddCard failed: 34242278") end
c=Debug.AddCard(42472002,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 康尼厄斯
if not c then error("AddCard failed: 42472002") end
c=Debug.AddCard(47120245,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 鲍斯
if not c then error("AddCard failed: 47120245") end
c=Debug.AddCard(53550467,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 崔斯坦
if not c then error("AddCard failed: 53550467") end
c=Debug.AddCard(57690191,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士三兄弟
if not c then error("AddCard failed: 57690191") end
c=Debug.AddCard(59057152,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 莫德雷德
if not c then error("AddCard failed: 59057152") end
c=Debug.AddCard(92125819,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 圣骑士 阿托利斯
if not c then error("AddCard failed: 92125819") end
c=Debug.AddCard(55742055,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 圆桌的圣骑士
if not c then error("AddCard failed: 55742055") end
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
