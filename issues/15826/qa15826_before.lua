--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 63ba9a9bb1eb7e093239358c3127830c22a5714bd31b715984df65e8c29998bb
  seed: 2  first player (label): P0  -> core player 0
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m1"]=c
c=Debug.AddCard(2483611,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 水之舞女
if not c then error("AddCard failed: 2483611") end
placed[0]["m3"]=c
c=Debug.AddCard(36708764,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 轮盘蜘蛛
if not c then error("AddCard failed: 36708764") end
placed[0]["s0"]=c
c=Debug.AddCard(27243130,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 禁忌的圣枪
if not c then error("AddCard failed: 27243130") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2118022,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 兵主部
if not c then error("AddCard failed: 2118022") end
placed[1]["m1"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m2"]=c
c=Debug.AddCard(2483611,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 水之舞女
if not c then error("AddCard failed: 2483611") end
placed[1]["m3"]=c
Debug.ReloadFieldEnd()
