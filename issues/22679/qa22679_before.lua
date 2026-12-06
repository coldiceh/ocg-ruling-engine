--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 3ca1a2fda5f2c1e1e0770f41a697c0d50553105f532c9053747202f2bfb4e351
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
c=Debug.AddCard(70095154,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 电子龙
if not c then error("AddCard failed: 70095154") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(8148322,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 捕食霸种融合
if not c then error("AddCard failed: 8148322") end
c=Debug.AddCard(64599569,1,1,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 嵌合超载龙
if not c then error("AddCard failed: 64599569") end
c=Debug.AddCard(7359741,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机械猎手
if not c then error("AddCard failed: 7359741") end
placed[1]["m0"]=c
c=Debug.AddCard(1784619,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 荒野盗龙
if not c then error("AddCard failed: 1784619") end
placed[1]["m1"]=c
c=Debug.AddCard(39980304,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 连锁素材
if not c then error("AddCard failed: 39980304") end
placed[1]["s1"]=c
-- P1 (core player 0)
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(35272499,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 捕食植物 蜂兰蝎
if not c then error("AddCard failed: 35272499") end
placed[0]["m0"]=c
c=Debug.AddCard(70095154,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 电子龙
if not c then error("AddCard failed: 70095154") end
placed[0]["m1"]=c
Debug.ReloadFieldEnd()
