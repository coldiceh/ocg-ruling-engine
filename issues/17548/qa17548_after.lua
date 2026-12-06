--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f8675c7b8cffd225ea548b0553bdd563a858f5047c9aead0b3463ed16e282847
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
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(49036338,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand PSY骨架驱动者
if not c then error("AddCard failed: 49036338") end
c=Debug.AddCard(38981606,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 沙漠守护者
if not c then error("AddCard failed: 38981606") end
placed[1]["m0"]=c
c=Debug.AddCard(3134241,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 飞螳螂
if not c then error("AddCard failed: 3134241") end
placed[1]["m1"]=c
c=Debug.AddCard(36970611,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 PSY骨架超载
if not c then error("AddCard failed: 36970611") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(38601126,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 破坏剑-武器破坏之剑
if not c then error("AddCard failed: 38601126") end
c=Debug.AddCard(2118022,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(78193831,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 破坏之剑士
if not c then error("AddCard failed: 78193831") end
placed[0]["m0"]=c
c=Debug.AddCard(4178474,0,0,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 雷破
if not c then error("AddCard failed: 4178474") end
placed[0]["s3"]=c
Debug.ReloadFieldEnd()
