--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 767b30d3a360641ff5f536d34ebaf5fd411d4d2bde89b27f5f292c69ab97f4f2
  seed: 313  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(98076754,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 神数的圣选士
if not c then error("AddCard failed: 98076754") end
c=Debug.AddCard(20773176,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 炎兽之影灵衣-神数艾可萨龙
if not c then error("AddCard failed: 20773176") end
c=Debug.AddCard(21495657,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 宝龙星-神数负屃
if not c then error("AddCard failed: 21495657") end
c=Debug.AddCard(22617205,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 觉星辉士-神数蝇王
if not c then error("AddCard failed: 22617205") end
c=Debug.AddCard(23166823,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 影灵兽使-神数文蒂
if not c then error("AddCard failed: 23166823") end
c=Debug.AddCard(57777714,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 英灵兽使-神数心皮莉佳
if not c then error("AddCard failed: 57777714") end
c=Debug.AddCard(58016954,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 救影依-神数纳迦
if not c then error("AddCard failed: 58016954") end
c=Debug.AddCard(58990362,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 秘龙星-神数囚牛
if not c then error("AddCard failed: 58990362") end
c=Debug.AddCard(84388461,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 剑圣之影灵衣-神数剑士
if not c then error("AddCard failed: 84388461") end
c=Debug.AddCard(95401059,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 绊影依-神数原核
if not c then error("AddCard failed: 95401059") end
c=Debug.AddCard(96223501,0,0,LOCATION_EXTRA,0,POS_FACEUP) -- extra face-up 龙星因士-神数右枢
if not c then error("AddCard failed: 96223501") end
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(15025844,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 圣精灵
if not c then error("AddCard failed: 15025844") end
c=Debug.AddCard(46986414,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m2"]=c
Debug.ReloadFieldEnd()
