--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 28fe32bec4783b4620f5038e3aaac84daefa29ed61e715f4a3d1b4a001dffccc
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(70781052,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(95750695,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 超二重召唤
if not c then error("AddCard failed: 95750695") end
c=Debug.AddCard(40640057,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 栗子球
if not c then error("AddCard failed: 40640057") end
c=Debug.AddCard(94944637,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 魔族召唤师
if not c then error("AddCard failed: 94944637") end
placed[0]["m0"]=c
c=Debug.AddCard(94192409,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(70781052,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
