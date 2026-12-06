--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3866bd64cbae3050aceefe9ef84d7bf890a4572ca4e1321a1a18a4d973b9f840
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
c=Debug.AddCard(48130397,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超融合
if not c then error("AddCard failed: 48130397") end
c=Debug.AddCard(83764718,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(33166263,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超越召唤兽 纪元
if not c then error("AddCard failed: 33166263") end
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
c=Debug.AddCard(23204029,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 对极英雄 混沌侠
if not c then error("AddCard failed: 23204029") end
placed[1]["m0"]=c
c=Debug.AddCard(60461804,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 命运英雄 毁灭凤凰人
if not c then error("AddCard failed: 60461804") end
placed[1]["m1"]=c
c=Debug.AddCard(1546123,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 电子终结龙
if not c then error("AddCard failed: 1546123") end
placed[1]["m2"]=c
Debug.ReloadFieldEnd()
