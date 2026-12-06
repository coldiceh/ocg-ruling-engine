--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bbad97f760f161702b6756af824a0ebd981737538ca7c484c7637e635bd513c4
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
c=Debug.AddCard(53183600,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼卡通龙
if not c then error("AddCard failed: 53183600") end
c=Debug.AddCard(70560957,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 卡通倒带
if not c then error("AddCard failed: 70560957") end
c=Debug.AddCard(5318639,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(3606209,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 狩魂者
if not c then error("AddCard failed: 3606209") end
placed[1]["m0"]=c
c=Debug.AddCard(1184620,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[1]["m1"]=c
c=Debug.AddCard(3134241,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 飞螳螂
if not c then error("AddCard failed: 3134241") end
placed[1]["m2"]=c
c=Debug.AddCard(82732705,1,1,LOCATION_SZONE,0,POS_FACEUP) -- spell/trap zone 0 技能抽取
if not c then error("AddCard failed: 82732705") end
placed[1]["s0"]=c
c=Debug.AddCard(15259703,1,1,LOCATION_SZONE,1,POS_FACEUP) -- spell/trap zone 1 卡通世界
if not c then error("AddCard failed: 15259703") end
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
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,0,POS_FACEUP_DEFENSE,true) -- monster zone 0 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m0"]=c
c=Debug.AddCard(3606209,0,0,LOCATION_MZONE,1,POS_FACEUP_DEFENSE,true) -- monster zone 1 狩魂者
if not c then error("AddCard failed: 3606209") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
