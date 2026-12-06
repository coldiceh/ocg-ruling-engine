--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: c6708cdb0398dd979e1e415af868e1c4175db6aa847b08bf6c30f6e5df49fdd4
  seed: 7  first player (label): P1  -> core player 0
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
c=Debug.AddCard(5053103,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 牛头人
if not c then error("AddCard failed: 5053103") end
c=Debug.AddCard(2906250,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 捕猎蛇
if not c then error("AddCard failed: 2906250") end
c=Debug.AddCard(4042268,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1929294,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 心钥妖精
if not c then error("AddCard failed: 1929294") end
c=Debug.AddCard(95519486,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 六武众-斩次
if not c then error("AddCard failed: 95519486") end
placed[1]["m0"]=c
c=Debug.AddCard(41458579,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 六尺琼勾玉
if not c then error("AddCard failed: 41458579") end
placed[1]["s0"]=c
c=Debug.AddCard(41420027,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 神之宣告
if not c then error("AddCard failed: 41420027") end
placed[1]["s1"]=c
-- P1 (core player 0)
c=Debug.AddCard(5053103,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 牛头人
if not c then error("AddCard failed: 5053103") end
c=Debug.AddCard(2906250,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 捕猎蛇
if not c then error("AddCard failed: 2906250") end
c=Debug.AddCard(4042268,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 岛龟
if not c then error("AddCard failed: 4042268") end
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(70781052,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 恶魔召唤
if not c then error("AddCard failed: 70781052") end
placed[0]["m0"]=c
c=Debug.AddCard(35027493,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 魔之卡组破坏病毒
if not c then error("AddCard failed: 35027493") end
placed[0]["s0"]=c
c=Debug.AddCard(34694160,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 真实之眼
if not c then error("AddCard failed: 34694160") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
