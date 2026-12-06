--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: a12edbc44713113b0858ce80c7e36eaf96f50b9e1541c79f9184c5ef28815074
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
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
c=Debug.AddCard(1184620,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2311603,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(30922149,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 副作用？
if not c then error("AddCard failed: 30922149") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(81172176,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 恶魔喜剧演员
if not c then error("AddCard failed: 81172176") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
