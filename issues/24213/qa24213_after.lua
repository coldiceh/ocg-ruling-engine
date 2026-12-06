--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 1ed3b360707750473909232759cd00412dac99a3488e277e205dccbf7936a534
  seed: 7  first player (label): P0  -> core player 0
  core 5b97f8c  scripts 3eb2ee8  database 91d9215  lua 5.4.8
  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.
  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.
  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.
]]
Debug.ReloadFieldBegin(DUEL_PSEUDO_SHUFFLE,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,100,0,0)
local c,t
local placed={[0]={},[1]={}}
-- P0 (core player 0)
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(3134241,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(56187077,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 纠罪巧α'-愤怒“orgIA”
if not c then error("AddCard failed: 56187077") end
c=Debug.AddCard(70368879,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 成金哥布林
if not c then error("AddCard failed: 70368879") end
c=Debug.AddCard(3134241,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(56187077,0,0,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 纠罪巧α'-愤怒“orgIA”
if not c then error("AddCard failed: 56187077") end
placed[0]["m0"]=c
c=Debug.AddCard(1184620,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 魔物狩人
if not c then error("AddCard failed: 1184620") end
placed[0]["m1"]=c
c=Debug.AddCard(83968380,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(3134241,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 飞螳螂
if not c then error("AddCard failed: 3134241") end
c=Debug.AddCard(3606209,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 狩魂者
if not c then error("AddCard failed: 3606209") end
c=Debug.AddCard(9411399,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 命运英雄 魔性人
if not c then error("AddCard failed: 9411399") end
c=Debug.AddCard(44287299,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 传说的剑豪 正树
if not c then error("AddCard failed: 44287299") end
c=Debug.AddCard(24508238,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand D.D.乌鸦
if not c then error("AddCard failed: 24508238") end
c=Debug.AddCard(32807846,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 增援
if not c then error("AddCard failed: 32807846") end
c=Debug.AddCard(83764718,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 死者苏生
if not c then error("AddCard failed: 83764718") end
c=Debug.AddCard(53129443,1,1,LOCATION_HAND,0,POS_FACEDOWN) -- hand 黑洞
if not c then error("AddCard failed: 53129443") end
c=Debug.AddCard(9411399,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 命运英雄 魔性人
if not c then error("AddCard failed: 9411399") end
c=Debug.AddCard(92798873,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 恐啡肽狂龙·狂飙霸王龙
if not c then error("AddCard failed: 92798873") end
placed[1]["m0"]=c
c=Debug.AddCard(94192409,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 强制脱出装置
if not c then error("AddCard failed: 94192409") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
c=Debug.AddCard(41420027,1,1,LOCATION_SZONE,2,POS_FACEDOWN) -- spell/trap zone 2 神之宣告
if not c then error("AddCard failed: 41420027") end
placed[1]["s2"]=c
Debug.ReloadFieldEnd()
