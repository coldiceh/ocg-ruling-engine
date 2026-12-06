--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1cd105a94848d8fea4bdc748c5157d0c10a109d6aa63c1cf0c277ced2391c763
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
c=Debug.AddCard(8102334,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 门之防壁
if not c then error("AddCard failed: 8102334") end
c=Debug.AddCard(13521194,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 地狱公路巡警
if not c then error("AddCard failed: 13521194") end
placed[1]["m0"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(28388927,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 蜂军-毒针之针刺蜂
if not c then error("AddCard failed: 28388927") end
c=Debug.AddCard(54772065,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 蜂军-连击之双弩蜂
if not c then error("AddCard failed: 54772065") end
placed[0]["m0"]=c
c=Debug.AddCard(25221249,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 蜂军巢
if not c then error("AddCard failed: 25221249") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
