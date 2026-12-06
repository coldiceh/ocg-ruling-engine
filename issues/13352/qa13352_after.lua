--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 545c5bd6ea8fe6aa38c57fbfa1b895c405ac5236e19a4b2f0d262284ca9ab792
  seed: 1  first player (label): P0  -> core player 0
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
c=Debug.AddCard(83968380,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强欲之瓶
if not c then error("AddCard failed: 83968380") end
c=Debug.AddCard(94192409,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 强制脱出装置
if not c then error("AddCard failed: 94192409") end
c=Debug.AddCard(3027001,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 伪陷阱
if not c then error("AddCard failed: 3027001") end
placed[0]["s0"]=c
c=Debug.AddCard(12607053,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 和睦的使者
if not c then error("AddCard failed: 12607053") end
placed[0]["s1"]=c
c=Debug.AddCard(97077563,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[0]["s2"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(70781052,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 恶魔召唤
if not c then error("AddCard failed: 70781052") end
placed[1]["m0"]=c
c=Debug.AddCard(54974237,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 暗之卡组破坏病毒
if not c then error("AddCard failed: 54974237") end
placed[1]["s0"]=c
c=Debug.AddCard(5318639,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 旋风
if not c then error("AddCard failed: 5318639") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
