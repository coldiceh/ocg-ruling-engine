--[[ 残局：超融合 × 对极英雄 混沌侠（修前修后对照录像用）
  我方手卡：超融合、大木炭18（拿来丢弃）；额外卡组：超越召唤兽 纪元
  对方场上：对极英雄 混沌侠、命运英雄 毁灭凤凰人（都是表侧攻击表示）
  修前：超融合可以发动，能用这两只融合召唤纪元。
  修后（换上打了补丁的 utility.lua）：超融合发动不了。
]]
Debug.SetAIName("对手")
Debug.ReloadFieldBegin(DUEL_ATTACK_FIRST_TURN+DUEL_SIMPLE_AI,5)
Debug.SetPlayerInfo(0,8000,0,0)
Debug.SetPlayerInfo(1,8000,0,0)
-- 我方
Debug.AddCard(48130397,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- 超融合
Debug.AddCard(13179332,0,0,LOCATION_HAND,0,POS_FACEDOWN) -- 大木炭18
Debug.AddCard(33166263,0,0,LOCATION_EXTRA,0,POS_FACEDOWN) -- 超越召唤兽 纪元
Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
Debug.AddCard(89631139,0,0,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
-- 对方
Debug.AddCard(23204029,1,1,LOCATION_MZONE,1,POS_FACEUP_ATTACK,true) -- 对极英雄 混沌侠
Debug.AddCard(60461804,1,1,LOCATION_MZONE,2,POS_FACEUP_ATTACK,true) -- 命运英雄 毁灭凤凰人
Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
Debug.AddCard(89631139,1,1,LOCATION_DECK,0,POS_FACEDOWN) -- 青眼白龙
Debug.ReloadFieldEnd()
aux.BeginPuzzle()
