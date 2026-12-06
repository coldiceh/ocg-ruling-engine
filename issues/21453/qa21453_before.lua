--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e968defcc856c30e5a4fd1c76f44e55b8358065ca709af0420234d5ea2860872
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
c=Debug.AddCard(2311603,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(86274272,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 圣灵兽骑 火狮
if not c then error("AddCard failed: 86274272") end
c=Debug.AddCard(87118301,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 灵兽使 蕾拉
if not c then error("AddCard failed: 87118301") end
placed[0]["m1"]=c
c=Debug.AddCard(86396750,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 精灵兽 火狮
if not c then error("AddCard failed: 86396750") end
placed[0]["m2"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(87170768,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 接触的G
if not c then error("AddCard failed: 87170768") end
Debug.ReloadFieldEnd()
