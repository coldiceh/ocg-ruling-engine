--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 8043af4e77c41d1ef42d8ed538ef86d8f16bf70357fbc9ec1ccb661b5f84db4a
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
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(57473560,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨王子
if not c then error("AddCard failed: 57473560") end
c=Debug.AddCard(36021814,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨王
if not c then error("AddCard failed: 36021814") end
c=Debug.AddCard(40991587,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨夫人
if not c then error("AddCard failed: 40991587") end
c=Debug.AddCard(32274490,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(57473560,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 白骨王子
if not c then error("AddCard failed: 57473560") end
c=Debug.AddCard(83764718,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(32274490,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(32274490,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 白骨
if not c then error("AddCard failed: 32274490") end
c=Debug.AddCard(57473560,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白骨王子
if not c then error("AddCard failed: 57473560") end
placed[1]["m0"]=c
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m4"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s0"]=c
c=Debug.AddCard(97077563,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 活死人的呼声
if not c then error("AddCard failed: 97077563") end
placed[1]["s2"]=c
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
c=Debug.AddCard(94016752,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 深渊的宣告者
if not c then error("AddCard failed: 94016752") end
c=Debug.AddCard(70368879,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
Debug.ReloadFieldEnd()
