--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b845a270ab764c021215dca9e31f647d61c7d27523577c4cb0d4ea109d87d9ed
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
c=Debug.AddCard(71345905,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 降阶魔法-源数之落
if not c then error("AddCard failed: 71345905") end
c=Debug.AddCard(84124261,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra No.39 希望皇 霍普·源望
if not c then error("AddCard failed: 84124261") end
c=Debug.AddCard(84013237,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 No.39 希望皇 霍普
if not c then error("AddCard failed: 84013237") end
placed[1]["m2"]=c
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
c=Debug.AddCard(50789693,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 铠甲河童
if not c then error("AddCard failed: 50789693") end
c=Debug.AddCard(38180759,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 虚构王 无形巨洞
if not c then error("AddCard failed: 38180759") end
placed[0]["m2"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s0"]=c
Debug.ReloadFieldEnd()
