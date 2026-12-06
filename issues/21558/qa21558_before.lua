--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 678292a11c6f0009c1b67b3dd269447def3fca61517ac3b869757451ea1997ed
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
c=Debug.AddCard(32710364,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 宝玉兽 红玉兽
if not c then error("AddCard failed: 32710364") end
c=Debug.AddCard(7093411,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 宝玉兽 青玉飞马
if not c then error("AddCard failed: 7093411") end
c=Debug.AddCard(9334391,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 宝玉的牵绊
if not c then error("AddCard failed: 9334391") end
c=Debug.AddCard(93260132,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔法效果之矢
if not c then error("AddCard failed: 93260132") end
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s1"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s2"]=c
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(50913601,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 山
if not c then error("AddCard failed: 50913601") end
Debug.ReloadFieldEnd()
