--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 52cde3a05df0e021c6c3e6771d544f60575b4c869d214c2ef433bfe7b1815dbb
  seed: 1  first player (label): P1  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(1,8000,0,0)
Debug.SetPlayerInfo(0,8000,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(46986414,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(85551711,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 虚空之黑魔导师
if not c then error("AddCard failed: 85551711") end
c=Debug.AddCard(46986414,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 黑魔术师
if not c then error("AddCard failed: 46986414") end
placed[1]["m0"]=c
c=Debug.AddCard(46986414,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 黑魔术师
if not c then error("AddCard failed: 46986414") end
placed[1]["m1"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(48343627,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 墓场蠕动者
if not c then error("AddCard failed: 48343627") end
placed[0]["m0"]=c
Debug.ReloadFieldEnd()
