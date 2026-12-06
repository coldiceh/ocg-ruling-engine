--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: bf9670ffe453ab1fe39edf88b0cd3292fd351d0a6dab78a597c85256951aa911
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
c=Debug.AddCard(1784619,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 荒野盗龙
if not c then error("AddCard failed: 1784619") end
c=Debug.AddCard(1184620,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 魔物狩人
if not c then error("AddCard failed: 1184620") end
c=Debug.AddCard(50383626,0,0,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- monster zone 2 黯黑之魔王 迪亚波罗斯
if not c then error("AddCard failed: 50383626") end
placed[0]["m2"]=c
c=Debug.AddCard(32864,0,0,LOCATION_MZONE,3,POS_FACEUP_ATTACK,true) -- monster zone 3 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
placed[0]["m3"]=c
c=Debug.AddCard(85555787,0,0,LOCATION_SZONE,1,POS_FACEDOWN) -- spell/trap zone 1 恶之卡组破坏病毒
if not c then error("AddCard failed: 85555787") end
placed[0]["s1"]=c
-- P1 (core player 1)
c=Debug.AddCard(1761063,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 猫妖精
if not c then error("AddCard failed: 1761063") end
c=Debug.AddCard(2483611,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 水之舞女
if not c then error("AddCard failed: 2483611") end
c=Debug.AddCard(2468169,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 封印师 明晴
if not c then error("AddCard failed: 2468169") end
c=Debug.AddCard(2311603,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
c=Debug.AddCard(2118022,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 兵主部
if not c then error("AddCard failed: 2118022") end
Debug.ReloadFieldEnd()
