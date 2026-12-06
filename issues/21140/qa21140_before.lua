--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bda5141820dd7ead02b8e6d625eebf6785457059cea683f610db91ec6e7787e7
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
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(5318639,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 旋风
if not c then error("AddCard failed: 5318639") end
c=Debug.AddCard(98978921,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 连接蜘蛛
if not c then error("AddCard failed: 98978921") end
c=Debug.AddCard(34472920,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 蜜罐机器人
if not c then error("AddCard failed: 34472920") end
c=Debug.AddCard(13536606,0,0,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- monster zone 1 V-LAN多头蛇
if not c then error("AddCard failed: 13536606") end
placed[0]["m1"]=c
Debug.PreSummon(c,SUMMON_TYPE_LINK,LOCATION_EXTRA)
c=Debug.AddCard(32295838,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 数字机灵
if not c then error("AddCard failed: 32295838") end
placed[0]["m3"]=c
c=Debug.AddCard(36211150,0,0,LOCATION_MZONE,4,POS_FACEUP_ATTACK,true) -- monster zone 4 比特机灵
if not c then error("AddCard failed: 36211150") end
placed[0]["m4"]=c
c=Debug.AddCard(32995276,0,0,LOCATION_MZONE,5,POS_FACEUP_ATTACK,true) -- monster zone 5 连接弟子
if not c then error("AddCard failed: 32995276") end
placed[0]["m5"]=c
Debug.PreSummon(c,SUMMON_TYPE_LINK,LOCATION_EXTRA)
-- P1 (core player 1)
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(5851097,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 虚无空间
if not c then error("AddCard failed: 5851097") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
