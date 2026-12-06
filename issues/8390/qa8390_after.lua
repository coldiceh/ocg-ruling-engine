--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 99f5a6201e724e1de09968ed8aa668384d0dce6d41fd53e41ee19caaa977e16f
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,1)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(70781052,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 恶魔召唤
if not c then error("AddCard failed: 70781052") end
placed[0]["m2"]=c
c=Debug.AddCard(35027493,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔之卡组破坏病毒
if not c then error("AddCard failed: 35027493") end
placed[0]["s0"]=c
c=Debug.AddCard(12197543,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 剑之指挥
if not c then error("AddCard failed: 12197543") end
placed[0]["s1"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s2"]=c
-- P1 (core player 1)
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
Debug.ReloadFieldEnd()
