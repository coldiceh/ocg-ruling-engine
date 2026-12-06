--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 5e60ac4f454e543cd3d80228e92ab22b0ac0f07e5493a11209e70c23de483703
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
c=Debug.AddCard(82482194,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 千年蝎
if not c then error("AddCard failed: 82482194") end
placed[1]["m2"]=c
c=Debug.AddCard(65169794,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 黑项链
if not c then error("AddCard failed: 65169794") end
placed[1]["s0"]=c
c=Debug.AddCard(55144522,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之壶
if not c then error("AddCard failed: 55144522") end
placed[1]["s1"]=c
c=Debug.AddCard(55144522,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强欲之壶
if not c then error("AddCard failed: 55144522") end
placed[1]["s2"]=c
c=Debug.AddCard(55144522,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 强欲之壶
if not c then error("AddCard failed: 55144522") end
placed[1]["s3"]=c
c=Debug.AddCard(55144522,1,1,LOCATION_SZONE,4,POS_FACEDOWN) -- spell/trap zone 4 强欲之壶
if not c then error("AddCard failed: 55144522") end
placed[1]["s4"]=c
c=Debug.AddCard(63017368,1,1,LOCATION_SZONE,5,POS_FACEUP) -- field zone 石版神殿
if not c then error("AddCard failed: 63017368") end
-- P1 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(89631139,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[0]["m2"]=c
if not Debug.PreEquip(placed[1]["s0"],placed[1]["m2"]) then error("PreEquip failed: P0 szone 0") end
Debug.ReloadFieldEnd()
