--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 417cf80d6f20063a4ac2f4090d992dd72f8255574e6893db1ca07f83a63af20c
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
c=Debug.AddCard(32864,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(32274490,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(83764718,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(32864,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(32274490,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(83764718,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(25119460,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 YZ-战车龙
if not c then error("AddCard failed: 25119460") end
placed[1]["m0"]=c
c=Debug.AddCard(39890958,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 强化支援机械·重装铠甲
if not c then error("AddCard failed: 39890958") end
placed[1]["m1"]=c
c=Debug.AddCard(39890958,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 强化支援机械·重装铠甲
if not c then error("AddCard failed: 39890958") end
placed[1]["m2"]=c
c=Debug.AddCard(8964854,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 联合攻击
if not c then error("AddCard failed: 8964854") end
placed[1]["s0"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s1"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
