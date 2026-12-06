--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3bc06a84e53556ad3eacceb5e6e496c08fd2892179ce08072c42a118be9a3e7c
  seed: 7  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(68184115,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 甲虫装机 豆娘
if not c then error("AddCard failed: 68184115") end
c=Debug.AddCard(21790410,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 甲虫装机 蜈蚣
if not c then error("AddCard failed: 21790410") end
c=Debug.AddCard(68184115,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 甲虫装机 豆娘
if not c then error("AddCard failed: 68184115") end
placed[0]["m0"]=c
c=Debug.AddCard(3492538,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 附火器的机甲铠
if not c then error("AddCard failed: 3492538") end
placed[0]["s0"]=c
-- P1 (core player 1)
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
c=Debug.AddCard(74701381,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 DNA改造手术
if not c then error("AddCard failed: 74701381") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
