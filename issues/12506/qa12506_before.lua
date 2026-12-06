--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bef19da2ea7abb9f5d516cc37974c4051999c87d17d138b8a318bfb563706d87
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
c=Debug.AddCard(53129443,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(2311603,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(60181553,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 巨星之米拉
if not c then error("AddCard failed: 60181553") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_XYZ,LOCATION_EXTRA)
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s0"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(18144506,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 鹰身女妖的羽毛扫
if not c then error("AddCard failed: 18144506") end
Debug.ReloadFieldEnd()
