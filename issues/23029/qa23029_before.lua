--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5cc4b31be188405a416ff9e95bf06709f54550f0b5a88ef18e39048ae98102a2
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
c=Debug.AddCard(43413875,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 花札卫-芒上月-
if not c then error("AddCard failed: 43413875") end
c=Debug.AddCard(16780318,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超胜负！
if not c then error("AddCard failed: 16780318") end
c=Debug.AddCard(89818984,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 花札卫-柳间小野道风-
if not c then error("AddCard failed: 89818984") end
c=Debug.AddCard(16024176,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 花札卫-松上鹤-
if not c then error("AddCard failed: 16024176") end
c=Debug.AddCard(43413875,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 花札卫-芒上月-
if not c then error("AddCard failed: 43413875") end
c=Debug.AddCard(16802689,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 花札卫-桐上凤凰-
if not c then error("AddCard failed: 16802689") end
c=Debug.AddCard(42291297,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 花札卫-雨四光-
if not c then error("AddCard failed: 42291297") end
placed[0]["m0"]=c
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
c=Debug.AddCard(24508238,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
Debug.ReloadFieldEnd()
