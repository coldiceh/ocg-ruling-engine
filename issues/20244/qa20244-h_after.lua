--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d4140f78ef278f895677c0df612a292190bc6459330b5a54f35e3d99517bebe6
  seed: 1  first player (label): P1  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(5318639,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(44994712,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 捕食植物 长叶挖耳草络新妇
if not c then error("AddCard failed: 44994712") end
c=Debug.AddCard(51858200,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 捕食惑星
if not c then error("AddCard failed: 51858200") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(2483611,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(49514333,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 灵魂之像
if not c then error("AddCard failed: 49514333") end
placed[0]["s0"]=c
c=Debug.AddCard(28649820,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 阿匹卜之化神
if not c then error("AddCard failed: 28649820") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
