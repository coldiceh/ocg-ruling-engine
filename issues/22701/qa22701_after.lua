--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 2127b8ab2460c381822c5bbda968a3a316b3115411a5760f1ac6d10dd9d21b21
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
c=Debug.AddCard(24094653,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 融合
if not c then error("AddCard failed: 24094653") end
c=Debug.AddCard(13093792,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 命运英雄 钻石人
if not c then error("AddCard failed: 13093792") end
c=Debug.AddCard(18438874,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 邪心
if not c then error("AddCard failed: 18438874") end
c=Debug.AddCard(3557275,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 白尘妖
if not c then error("AddCard failed: 3557275") end
placed[0]["m0"]=c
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
c=Debug.AddCard(32864,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(549481,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 硬毛鼠
if not c then error("AddCard failed: 549481") end
c=Debug.AddCard(732302,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 骷髅寺院
if not c then error("AddCard failed: 732302") end
c=Debug.AddCard(756652,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 多隆
if not c then error("AddCard failed: 756652") end
c=Debug.AddCard(1184620,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1761063,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(1784619,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1929294,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 心钥妖精
if not c then error("AddCard failed: 1929294") end
c=Debug.AddCard(2118022,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 兵主部
if not c then error("AddCard failed: 2118022") end
c=Debug.AddCard(2311603,1,1,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(35563539,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 精灵之镜
if not c then error("AddCard failed: 35563539") end
placed[1]["s0"]=c
c=Debug.AddCard(25789292,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 禁忌的圣杯
if not c then error("AddCard failed: 25789292") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
