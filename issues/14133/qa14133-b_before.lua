--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: f20506c67f7aad35cb2500bd6c6da7fadbfc466cc91f129c924761730ea8e689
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
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(37744402,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 风灵使 薇茵
if not c then error("AddCard failed: 37744402") end
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,2,POS_FACEDOWN_DEFENSE,true) -- monster zone 2 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m2"]=c
c=Debug.AddCard(25704359,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 凭依解放
if not c then error("AddCard failed: 25704359") end
placed[1]["s0"]=c
-- P1 (core player 0)
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(2483611,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(60482781,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 谜之剑士 LV6
if not c then error("AddCard failed: 60482781") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_DECK)
Debug.ReloadFieldEnd()
