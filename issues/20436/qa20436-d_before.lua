--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: b1fe15ef55015e2319d7bd2cbfd09d6372b04601cc940f8ac96f1ec1728d6798
  seed: 1  first player (label): P1  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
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
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(9030160,1,1,LOCATION_SZONE,2,POS_FACEUP) -- spell/trap zone 2 常暗的契约书
if not c then error("AddCard failed: 9030160") end
placed[1]["s2"]=c
c=Debug.AddCard(11609969,1,1,LOCATION_PZONE,0,POS_FACEUP,true) -- left pendulum zone DD 魔导贤者 开普勒
if not c then error("AddCard failed: 11609969") end
c=Debug.AddCard(74605254,1,1,LOCATION_PZONE,1,POS_FACEUP,true) -- right pendulum zone DD 魔导贤者 伽利莱
if not c then error("AddCard failed: 74605254") end
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(56910167,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超重型炮塔列车 古斯塔夫最大炮
if not c then error("AddCard failed: 56910167") end
c=Debug.AddCard(51788412,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 古代的机械混沌巨人
if not c then error("AddCard failed: 51788412") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
c=Debug.AddCard(51788412,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 古代的机械混沌巨人
if not c then error("AddCard failed: 51788412") end
placed[0]["m3"]=c
Debug.PreSummon(c,SUMMON_TYPE_FUSION,LOCATION_EXTRA)
Debug.ReloadFieldEnd()
