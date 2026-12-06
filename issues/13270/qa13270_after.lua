--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 840070a361211d0482b1342c43bcdd5a26f5e3e2f2e16001ef6acf3c764002fc
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(56350972,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 龙姬神 萨菲拉
if not c then error("AddCard failed: 56350972") end
c=Debug.AddCard(80566312,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 祝祷的圣歌
if not c then error("AddCard failed: 80566312") end
c=Debug.AddCard(89631139,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(97268402,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 效果遮蒙者
if not c then error("AddCard failed: 97268402") end
placed[1]["m0"]=c
c=Debug.AddCard(98045062,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 敌人操纵器
if not c then error("AddCard failed: 98045062") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
