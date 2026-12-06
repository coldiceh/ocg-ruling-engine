--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d25fa6a92fb240c696612a6c3d9f052c5ff82fd25ffceb2272fde70c94327119
  seed: 2  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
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
c=Debug.AddCard(36708764,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 轮盘蜘蛛
if not c then error("AddCard failed: 36708764") end
c=Debug.AddCard(69247929,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 基因狼人
if not c then error("AddCard failed: 69247929") end
placed[0]["m0"]=c
c=Debug.AddCard(46986414,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 黑魔术师
if not c then error("AddCard failed: 46986414") end
placed[0]["m1"]=c
c=Debug.AddCard(11250655,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 水陆的帝王
if not c then error("AddCard failed: 11250655") end
placed[0]["m2"]=c
c=Debug.AddCard(72621670,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 二重魔术臂束缚
if not c then error("AddCard failed: 72621670") end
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
c=Debug.AddCard(91152256,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 精灵剑士
if not c then error("AddCard failed: 91152256") end
placed[1]["m0"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m1"]=c
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m2"]=c
Debug.ReloadFieldEnd()
