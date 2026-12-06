--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: e942cc48d424a8937f60cfe2668e37d323ac8698865c3afee1cec2d305347eaa
  seed: 7  first player (label): P0  -> core player 0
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
c=Debug.AddCard(70781052,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(56910167,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 超重型炮塔列车 古斯塔夫最大炮
if not c then error("AddCard failed: 56910167") end
c=Debug.AddCard(8387138,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 No.27 重型战舰-准无畏舰
if not c then error("AddCard failed: 8387138") end
placed[0]["m0"]=c
c=Debug.AddCard(36468556,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 停战协定
if not c then error("AddCard failed: 36468556") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(70781052,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 恶魔召唤
if not c then error("AddCard failed: 70781052") end
c=Debug.AddCard(91152256,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 精灵剑士
if not c then error("AddCard failed: 91152256") end
c=Debug.AddCard(46986414,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 黑魔术师
if not c then error("AddCard failed: 46986414") end
c=Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 青眼白龙
if not c then error("AddCard failed: 89631139") end
c=Debug.AddCard(34853266,1,1,LOCATION_MZONE,0,POS_FACEDOWN_DEFENSE,true) -- monster zone 0 月读命
if not c then error("AddCard failed: 34853266") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
