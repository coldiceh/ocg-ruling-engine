--[[ ocg-repro puzzle (generated; this is the exact engine input)
  scenario sha256: 71c86ee7f10c4bf516c12f52f5d8be46668defe1637e5f6bc0f35cff74d676ac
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
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(72892473,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 手札抹杀
if not c then error("AddCard failed: 72892473") end
c=Debug.AddCard(30328508,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 影依蜥蜴
if not c then error("AddCard failed: 30328508") end
c=Debug.AddCard(30328508,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 影依蜥蜴
if not c then error("AddCard failed: 30328508") end
c=Debug.AddCard(30328508,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- hand 影依蜥蜴
if not c then error("AddCard failed: 30328508") end
c=Debug.AddCard(94977269,0,0,LOCATION_EXTRA,0,POS_FACEDOWN_DEFENSE) -- extra 神影依·米德拉什
if not c then error("AddCard failed: 94977269") end
c=Debug.AddCard(732302,0,0,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 骷髅寺院
if not c then error("AddCard failed: 732302") end
placed[0]["m0"]=c
c=Debug.AddCard(60226558,0,0,LOCATION_SZONE,0,POS_FACEDOWN) -- spell/trap zone 0 假魂的同化
if not c then error("AddCard failed: 60226558") end
placed[0]["s0"]=c
c=Debug.AddCard(81788994,0,0,LOCATION_SZONE,5,POS_FACEUP) -- field zone 影牢之咒缚
if not c then error("AddCard failed: 81788994") end
-- P1 (core player 1)
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(32864,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- deck 第13人的埋葬者
if not c then error("AddCard failed: 32864") end
c=Debug.AddCard(77723643,1,1,LOCATION_MZONE,0,POS_FACEUP_ATTACK,true) -- monster zone 0 影依龙
if not c then error("AddCard failed: 77723643") end
placed[1]["m0"]=c
Debug.ReloadFieldEnd()
