--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c216e250e8b8ea0b4c0ce2d46ccf2289dc8a5f4312d952d2143c508a511ce8ad
  seed: 71928  first player (label): P0  -> core player 0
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(91299846,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 雷天气 姜黄
if not c then error("AddCard failed: 91299846") end
c=Debug.AddCard(91299846,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 雷天气 姜黄
if not c then error("AddCard failed: 91299846") end
c=Debug.AddCard(54895237,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 晴天气 锈红
if not c then error("AddCard failed: 54895237") end
c=Debug.AddCard(89355716,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 晴之天气模样
if not c then error("AddCard failed: 89355716") end
c=Debug.AddCard(75141056,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 英雄假面
if not c then error("AddCard failed: 75141056") end
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
Debug.ReloadFieldEnd()
