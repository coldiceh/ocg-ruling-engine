--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 0d17bf81dda3eb8ad10e7cdcc0a230b4d95cbba7cc6d039cc2798740b01821de
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
  opening_hand 5: start_count 5, the engine deals each opening hand from the top of the deck.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,5,1)
Debug.SetPlayerInfo(1,8000,5,1)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(1761063,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(44519536,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左足
if not c then error("AddCard failed: 44519536") end
c=Debug.AddCard(8124921,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右足
if not c then error("AddCard failed: 8124921") end
c=Debug.AddCard(70903634,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右腕
if not c then error("AddCard failed: 70903634") end
c=Debug.AddCard(7902349,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左腕
if not c then error("AddCard failed: 7902349") end
c=Debug.AddCard(33396948,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印的艾克佐迪亚
if not c then error("AddCard failed: 33396948") end
-- P1 (core player 1)
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(44519536,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左足
if not c then error("AddCard failed: 44519536") end
c=Debug.AddCard(8124921,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右足
if not c then error("AddCard failed: 8124921") end
c=Debug.AddCard(70903634,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的右腕
if not c then error("AddCard failed: 70903634") end
c=Debug.AddCard(7902349,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印者的左腕
if not c then error("AddCard failed: 7902349") end
c=Debug.AddCard(33396948,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 被封印的艾克佐迪亚
if not c then error("AddCard failed: 33396948") end
Debug.ReloadFieldEnd()
