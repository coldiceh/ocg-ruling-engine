--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2f39ec8019ee9f5e890a24a255ac9b7004bbd15fbd9140b982c436037d4513f2
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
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
c=Debug.AddCard(20951752,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 裁决下达者-伏尔泰尼斯
if not c then error("AddCard failed: 20951752") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m0"]=c
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m1"]=c
c=Debug.AddCard(4440873,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强烈的打落
if not c then error("AddCard failed: 4440873") end
placed[1]["s0"]=c
c=Debug.AddCard(59160188,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 黯黑世界-暗影敌托邦-
if not c then error("AddCard failed: 59160188") end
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
c=Debug.AddCard(55144522,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之壶
if not c then error("AddCard failed: 55144522") end
c=Debug.AddCard(2118022,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 兵主部
if not c then error("AddCard failed: 2118022") end
placed[0]["m2"]=c
Debug.ReloadFieldEnd()
