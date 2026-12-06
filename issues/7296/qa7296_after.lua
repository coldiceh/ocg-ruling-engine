--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: abd3eb78ff14f26e15686d5d3b17d3f89b56e416076b63deaee4d90dbd900480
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
c=Debug.AddCard(71345905,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 降阶魔法-源数之落
if not c then error("AddCard failed: 71345905") end
c=Debug.AddCard(25789292,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
c=Debug.AddCard(84124261,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.39 希望皇 霍普·源望
if not c then error("AddCard failed: 84124261") end
c=Debug.AddCard(84013237,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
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
c=Debug.AddCard(24317029,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 守墓的侦察者
if not c then error("AddCard failed: 24317029") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
