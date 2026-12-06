--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3f88701e38fe52dfebe03602c1eee9d34cdcc16ed11e999e27defa9670717286
  seed: 1  first player (label): P0  -> core player 0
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
c=Debug.AddCard(97811903,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 清透恶龙
if not c then error("AddCard failed: 97811903") end
placed[0]["m2"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(21208154,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 邪神 神之化身
if not c then error("AddCard failed: 21208154") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_ADVANCE,LOCATION_HAND)
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,3,POS_FACEUP_DEFENSE,true) -- monster zone 3 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m3"]=c
c=Debug.AddCard(19508728,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 月镜盾
if not c then error("AddCard failed: 19508728") end
placed[1]["s0"]=c
c=Debug.AddCard(19508728,1,1,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 月镜盾
if not c then error("AddCard failed: 19508728") end
placed[1]["s1"]=c
if not Debug.PreEquip(placed[1]["s0"],placed[1]["m2"]) then error("PreEquip failed: P1 szone 0") end
if not Debug.PreEquip(placed[1]["s1"],placed[1]["m2"]) then error("PreEquip failed: P1 szone 1") end
Debug.ReloadFieldEnd()
