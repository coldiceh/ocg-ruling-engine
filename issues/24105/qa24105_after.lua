--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e428d9a3b7e0ff4f1f07843e8dae71f29b24ae11f10843d251af2b54638d22da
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
c=Debug.AddCard(70903634,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右腕
if not c then error("AddCard failed: 70903634") end
c=Debug.AddCard(44519536,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左足
if not c then error("AddCard failed: 44519536") end
c=Debug.AddCard(33396948,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印的艾克佐迪亚
if not c then error("AddCard failed: 33396948") end
c=Debug.AddCard(8124921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右足
if not c then error("AddCard failed: 8124921") end
c=Debug.AddCard(7902349,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左腕
if not c then error("AddCard failed: 7902349") end
c=Debug.AddCard(37613663,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 千年十字
if not c then error("AddCard failed: 37613663") end
c=Debug.AddCard(54475145,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 宿心的青眼龙
if not c then error("AddCard failed: 54475145") end
c=Debug.AddCard(83257450,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 幻之召唤神 艾克佐迪亚
if not c then error("AddCard failed: 83257450") end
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
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(83764718,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(32991300,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 刻魔的神圣棺
if not c then error("AddCard failed: 32991300") end
c=Debug.AddCard(60434101,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔轰神 加尔巴斯
if not c then error("AddCard failed: 60434101") end
Debug.ReloadFieldEnd()
