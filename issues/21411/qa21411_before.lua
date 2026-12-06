--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 269df213aeb77b18946f5daae05a6cb5841693d4c843e263284598a4bab65614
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
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(1784619,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(53129443,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(13331639,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 霸王龙 扎克
if not c then error("AddCard failed: 13331639") end
placed[1]["m0"]=c
-- P1 (core player 0)
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(12510878,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 天空勇士 尼奥珀耳修斯
if not c then error("AddCard failed: 12510878") end
c=Debug.AddCard(41420027,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 神之宣告
if not c then error("AddCard failed: 41420027") end
c=Debug.AddCard(1184620,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(42444868,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 轮回之珀耳修斯
if not c then error("AddCard failed: 42444868") end
placed[0]["s0"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s1"]=c
Debug.ReloadFieldEnd()
