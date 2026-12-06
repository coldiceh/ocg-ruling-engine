--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3d0982ca9af5e0b9b42bbe2c1e941538adb5caa9c68db9983c0dd0069722a465
  seed: 1  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(36953371,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超重神鬼 酒吞童子-G
if not c then error("AddCard failed: 36953371") end
c=Debug.AddCard(71386411,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 超重武者 拳-C
if not c then error("AddCard failed: 71386411") end
placed[0]["m0"]=c
c=Debug.AddCard(41628550,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 超重武者 鬼若-O2
if not c then error("AddCard failed: 41628550") end
placed[0]["m1"]=c
c=Debug.AddCard(3117804,0,0,LOCATION_MZONE,2,POS_FACEUP_DEFENSE,true) -- monster zone 2 超重武者 大弁庆-K
if not c then error("AddCard failed: 3117804") end
placed[0]["m2"]=c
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
c=Debug.AddCard(24550676,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 月光舞狮子姬
if not c then error("AddCard failed: 24550676") end
placed[1]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
