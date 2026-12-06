--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: d516987f748d4a6fcecf5b58d3d8123bcd30a63852f47c9fa6361d639689e54b
  seed: 1  first player (label): P0  -> core player 0
  core 6a56aa0  scripts 7aaa890  database 2ec5397  lua 5.4.8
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
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(51316684,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 狱火机·巴力
if not c then error("AddCard failed: 51316684") end
placed[0]["m2"]=c
Debug.PreSummon(c,SUMMON_TYPE_SPECIAL,LOCATION_HAND)
-- P1 (core player 1)
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(1184620,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(2311603,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[1]["m1"]=c
c=Debug.AddCard(2483611,1,1,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 水之舞女
if not c then error("AddCard failed: 2483611") end
placed[1]["m3"]=c
c=Debug.AddCard(98045062,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 敌人操纵器
if not c then error("AddCard failed: 98045062") end
placed[1]["s0"]=c
c=Debug.AddCard(83968380,1,1,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 强欲之瓶
if not c then error("AddCard failed: 83968380") end
placed[1]["s1"]=c
Debug.ReloadFieldEnd()
