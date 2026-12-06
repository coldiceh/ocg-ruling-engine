--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: afe017b9edf473ad9dcb1471a04a684d379fb51e4841d32f90cd7fdc6344b97c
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
c=Debug.AddCard(20721928,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 元素英雄 电光侠
if not c then error("AddCard failed: 20721928") end
c=Debug.AddCard(75141056,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 英雄假面
if not c then error("AddCard failed: 75141056") end
c=Debug.AddCard(97362768,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 电光枪
if not c then error("AddCard failed: 97362768") end
c=Debug.AddCard(31292357,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 娱乐法师 帽子戏法师
if not c then error("AddCard failed: 31292357") end
placed[0]["m2"]=c
c=Debug.AddCard(93983867,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 戏法箱
if not c then error("AddCard failed: 93983867") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1761063,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m2"]=c
c=Debug.AddCard(4178474,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 雷破
if not c then error("AddCard failed: 4178474") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
