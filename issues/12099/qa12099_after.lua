--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 02176f08cbbde18488e61fd3cfbc04f09edd8dcdbaffce018eafc59350a135cf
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(73964868,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 星圣·昴星团
if not c then error("AddCard failed: 73964868") end
placed[0]["m0"]=c
t=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK) -- overlay 魔物狩人
if not t then error("overlay AddCard failed: 1184620") end
c=Debug.AddCard(56769674,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA移植手术
if not c then error("AddCard failed: 56769674") end
placed[0]["s0"]=c
c=Debug.AddCard(86825483,0,0,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 神星领域
if not c then error("AddCard failed: 86825483") end
placed[0]["s1"]=c
-- P1 (core player 1)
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
c=Debug.AddCard(1784619,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m0"]=c
c=Debug.AddCard(49010598,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 天罚
if not c then error("AddCard failed: 49010598") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
