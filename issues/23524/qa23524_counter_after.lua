--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 108f70d05c60a73469108aad17bf55e267c5fbe882ad34565e8c41ec9050ae2f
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
c=Debug.AddCard(87746184,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 烙印龙 白界龙
if not c then error("AddCard failed: 87746184") end
c=Debug.AddCard(84013237,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
c=Debug.AddCard(48305365,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 巨斧袭击者
if not c then error("AddCard failed: 48305365") end
placed[0]["m0"]=c
c=Debug.AddCard(75953262,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 战士 戴·格雷法
if not c then error("AddCard failed: 75953262") end
placed[0]["m1"]=c
c=Debug.AddCard(42719764,0,0,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 召唤电击
if not c then error("AddCard failed: 42719764") end
placed[0]["s0"]=c
Debug.PreAddCounter(c,76,1)
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(10065487,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 烙印丧失
if not c then error("AddCard failed: 10065487") end
c=Debug.AddCard(41373230,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 灰烬龙 落胤龙
if not c then error("AddCard failed: 41373230") end
c=Debug.AddCard(45231177,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 炎之剑士
if not c then error("AddCard failed: 45231177") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
