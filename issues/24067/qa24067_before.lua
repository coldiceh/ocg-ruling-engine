--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 4cc35c218fc632dfa5efee398a5e8828475340eade71084ec1c9a0894a8214fa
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
c=Debug.AddCard(32864,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(83257450,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 幻之召唤神 艾克佐迪亚
if not c then error("AddCard failed: 83257450") end
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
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
c=Debug.AddCard(4130270,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 G·B·猎人
if not c then error("AddCard failed: 4130270") end
placed[1]["m0"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
