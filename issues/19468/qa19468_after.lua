--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 00c0d50f38312839836c3fe0ef3e2abdc60479b4c512fb68462cb4c3d9dd1f05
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(71786742,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 齿轮齿轮人
if not c then error("AddCard failed: 71786742") end
c=Debug.AddCard(1045143,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 齿轮齿轮人 Mk-2
if not c then error("AddCard failed: 1045143") end
c=Debug.AddCard(45286019,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 齿轮齿轮人 Mk-3
if not c then error("AddCard failed: 45286019") end
c=Debug.AddCard(32003338,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.34 电算机兽 太字节
if not c then error("AddCard failed: 32003338") end
c=Debug.AddCard(69610924,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.17 海恶龙
if not c then error("AddCard failed: 69610924") end
c=Debug.AddCard(29087919,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 齿轮齿轮变形
if not c then error("AddCard failed: 29087919") end
placed[0]["s0"]=c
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
c=Debug.AddCard(29843091,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 扰乱三人组
if not c then error("AddCard failed: 29843091") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
