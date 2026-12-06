--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1c35efea79225f73c5c0c65ecc8a5bd07495942733ec78493ad44c3a5e59970c
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,1)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(7986397,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 归魂复仇死者的爆诞
if not c then error("AddCard failed: 7986397") end
c=Debug.AddCard(55761792,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 混沌的仪式
if not c then error("AddCard failed: 55761792") end
c=Debug.AddCard(70551291,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 传说的剑斗士 混沌战士
if not c then error("AddCard failed: 70551291") end
c=Debug.AddCard(26293219,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 燃烧骷髅头
if not c then error("AddCard failed: 26293219") end
c=Debug.AddCard(99899504,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 骷髅炎鬼
if not c then error("AddCard failed: 99899504") end
placed[1]["m0"]=c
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
Debug.ReloadFieldEnd()
