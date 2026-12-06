--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e3d2df48b8df35dd32ce9bcd9bda53bcad077e8ca95f9469abe6bb9a1c83b3b8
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
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(298846,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 淘气仙星·科尔奇卡
if not c then error("AddCard failed: 298846") end
c=Debug.AddCard(86750474,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 淘气仙星·福克希维琪
if not c then error("AddCard failed: 86750474") end
placed[0]["m5"]=c
Debug.PreSummon(c,SUMMON_TYPE_LINK,LOCATION_EXTRA)
c=Debug.AddCard(35371948,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 淘气仙星的灯光舞台
if not c then error("AddCard failed: 35371948") end
-- P1 (core player 1)
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(40640057,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m2"]=c
c=Debug.AddCard(96540,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 下拍
if not c then error("AddCard failed: 96540") end
placed[1]["s1"]=c
c=Debug.AddCard(313513,1,1,LOCATION_SZONE,3,POS_FACEDOWN) -- spell/trap zone 3 魔法齿车
if not c then error("AddCard failed: 313513") end
placed[1]["s3"]=c
Debug.ReloadFieldEnd()
