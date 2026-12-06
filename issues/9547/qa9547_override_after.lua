--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 295d8f3caa36ed23127b8c83ef680704baa6afd168094234f18abe99fce347c0
  seed: 485  first player (label): P0  -> core player 0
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
c=Debug.AddCard(32999573,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超量超控
if not c then error("AddCard failed: 32999573") end
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(46986414,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(73964868,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 星圣·昴星团
if not c then error("AddCard failed: 73964868") end
c=Debug.AddCard(14759024,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 星圣·氐宿四
if not c then error("AddCard failed: 14759024") end
placed[1]["m0"]=c
c=Debug.AddCard(70095154,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 电子龙
if not c then error("AddCard failed: 70095154") end
placed[1]["m1"]=c
Debug.ReloadFieldEnd()
