--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3320d96cf15ee6d8886bcd3191a000da2f4d9a4037ae47f394e3214d925a5119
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
c=Debug.AddCard(21105106,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 索菲娅之影灵衣
if not c then error("AddCard failed: 21105106") end
c=Debug.AddCard(14735698,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 影灵衣的降魔镜
if not c then error("AddCard failed: 14735698") end
c=Debug.AddCard(32864,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(27796375,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 影灵衣大魔道士
if not c then error("AddCard failed: 27796375") end
placed[1]["m0"]=c
c=Debug.AddCard(95492061,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 万手神
if not c then error("AddCard failed: 95492061") end
placed[1]["m1"]=c
c=Debug.AddCard(99185129,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 辉剑鸟之影灵衣
if not c then error("AddCard failed: 99185129") end
placed[1]["m2"]=c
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
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(47355498,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 王家长眠之谷
if not c then error("AddCard failed: 47355498") end
Debug.ReloadFieldEnd()
