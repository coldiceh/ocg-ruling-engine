--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 110bcfc9215ebd526b1afbcc4cf764131b3e8d9f53a43f82917bd59cca811fe0
  seed: 1  first player (label): P0  -> core player 0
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(16725505,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 疾行机人 赤目骰子
if not c then error("AddCard failed: 16725505") end
c=Debug.AddCard(53932291,0,0,LOCATION_GRAVE,0,POS_FACEUP,true) -- grave 疾行机人 竹蜻蜓电子人
if not c then error("AddCard failed: 53932291") end
c=Debug.AddCard(12948099,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 古神 克图格亚
if not c then error("AddCard failed: 12948099") end
c=Debug.AddCard(2311603,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 机关炮装甲车
if not c then error("AddCard failed: 2311603") end
placed[0]["m0"]=c
c=Debug.AddCard(88482761,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 掷骰战斗
if not c then error("AddCard failed: 88482761") end
placed[0]["s0"]=c
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(89631139,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 青眼白龙
if not c then error("AddCard failed: 89631139") end
placed[1]["m0"]=c
c=Debug.AddCard(5851097,1,1,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 虚无空间
if not c then error("AddCard failed: 5851097") end
placed[1]["s0"]=c
Debug.ReloadFieldEnd()
