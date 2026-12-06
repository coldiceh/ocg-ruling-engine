--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1232bbc8b050dcaa8b695e2f4b42197da20755fe980f7c3e0cb31077f2a6c973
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
c=Debug.AddCard(8078366,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 海皇的突击兵
if not c then error("AddCard failed: 8078366") end
placed[1]["m0"]=c
c=Debug.AddCard(74311226,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 海皇的龙骑队
if not c then error("AddCard failed: 74311226") end
placed[1]["m1"]=c
c=Debug.AddCard(61740673,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 王宫的敕命
if not c then error("AddCard failed: 61740673") end
placed[1]["s0"]=c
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
c=Debug.AddCard(35770983,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 恐龙摔跤手·武术甲龙
if not c then error("AddCard failed: 35770983") end
placed[0]["m0"]=c
c=Debug.AddCard(60082869,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 沙尘之大龙卷
if not c then error("AddCard failed: 60082869") end
placed[0]["s0"]=c
c=Debug.AddCard(90173539,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 世界恐龙摔跤
if not c then error("AddCard failed: 90173539") end
Debug.ReloadFieldEnd()
