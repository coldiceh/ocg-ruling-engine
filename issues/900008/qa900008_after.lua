--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f2b891e4eaf66d5778c021f3cee7147b7f27adb6a97f7aaeeb6b5834432259d4
  seed: 7  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(4206964,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(549481,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(62633180,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 本阵强袭
if not c then error("AddCard failed: 62633180") end
c=Debug.AddCard(58242947,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 废品收集者
if not c then error("AddCard failed: 58242947") end
-- P1 (core player 1)
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
c=Debug.AddCard(4206964,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 落穴
if not c then error("AddCard failed: 4206964") end
Debug.ReloadFieldEnd()
