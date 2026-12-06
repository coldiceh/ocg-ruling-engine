--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 11753c2416e1411fe1d64e31fb39e8a9d2dcdce25cb04bd25e6a69b582815f12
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(37092104,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 亚特兰蒂斯的怪腕
if not c then error("AddCard failed: 37092104") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(80831552,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 恐龙摔跤手·无限制重爪龙
if not c then error("AddCard failed: 80831552") end
placed[0]["m0"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
c=Debug.AddCard(64603351,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 亚特兰蒂斯的龙神-泰达路斯
if not c then error("AddCard failed: 64603351") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_NORMAL,LOCATION_HAND)
Debug.ReloadFieldEnd()
