--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 9e8321d2d57d62d036ab8a0f2252cd03bbe6acdefa13ff79326c9db06f8b023b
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
c=Debug.AddCard(24094653,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(49161188,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 钢铁魔导骑士-基尔提基亚·弗里德
if not c then error("AddCard failed: 49161188") end
c=Debug.AddCard(91152256,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[0]["m0"]=c
c=Debug.AddCard(92125819,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 圣骑士 阿托利斯
if not c then error("AddCard failed: 92125819") end
placed[0]["m1"]=c
c=Debug.AddCard(14087893,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 月之书
if not c then error("AddCard failed: 14087893") end
placed[0]["s1"]=c
c=Debug.AddCard(38699854,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 太阳之书
if not c then error("AddCard failed: 38699854") end
placed[0]["s2"]=c
c=Debug.AddCard(35480699,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 日全食之书
if not c then error("AddCard failed: 35480699") end
placed[0]["s3"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m0"]=c
c=Debug.AddCard(32864,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
