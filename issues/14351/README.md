# Q&A 14351

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 狱火机·巴力(51316684)、敌人操纵器(98045062) |
| 官方页面 | [Q&A 14351](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14351&request_locale=ja) |
| 改动的文件 | c51316684.lua |

## 官方裁定

巴力先攻击了对方怪兽，之后在同一个战斗阶段里，对方发动敌人操纵器拿走了巴力的控制权。到战斗阶段结束时，巴力的①（这张卡向对方怪兽攻击的战斗阶段结束时才能发动，场上1张卡除外）可以发动，由靠敌人操纵器拿到控制权的那一方发动，在题目里就是对方。

## 现状（修前）

修前引擎：P0 的巴力攻击 P1 的机关炮装甲车，把它战斗破坏。之后在战斗步骤里，P1 发动敌人操纵器（选夺取控制权，解放水之舞女当代价，以巴力为对象），巴力移到 P1 的怪兽区。P0 结束战斗阶段后，P1 在『即将结束战斗步骤』（提示 29）和『战斗阶段结束时』（提示 25）两个窗口里都只能发动强欲之瓶，巴力①一直没出现，战斗阶段就这样结束，进入主要阶段2，巴力还留在 P1 场上。对照局（不夺控制权）里，回合玩家 P0 在战斗阶段结束时可以发动①。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa14351_before.yrp](qa14351_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c51316684.lua 第83-85行 rmcon（①的发动条件，第28行 e3:SetCondition 挂上）原来写的是 `Duel.GetTurnPlayer()==tp and e:GetHandler():GetBattledGroup():GetCount()>0`，拿『现在的控制者是回合玩家』来代替『这张卡是攻击的一方』。控制权给了非回合玩家以后，tp 就是非回合玩家，这个条件永远不成立，所以拿到控制权的玩家发动不了。核心本身其实记着这张卡攻击过谁：src/core/processor.cpp 第2830行（process_battle_command 的伤害步骤开始）把攻击对象记进攻击怪兽自己的 attacked_cards，只记在攻击方身上；第3034-3036行（伤害计算）把战斗双方都记进 battled_cards。控制权转移时这两项不清空：card.cpp 第2110-2121行 card::reset 的清空条件里没有 RESET_CONTROL，operations.cpp 第953行 get_control 只调用 reset(RESET_CONTROL)。它们只在回合开始（processor.cpp 第3714-3715行 process_turn）和进入第2次战斗阶段（第3926-3927行）时清空。所以是脚本条件写错了，核心没问题。修法：条件改成『这张卡战斗过的怪兽里，有它自己攻击的那只』，也就是 battled_cards 和 attacked_cards 取交集，判断时不再看回合玩家是谁。原来要求真的进行过伤害计算（battled）、直接攻击不算，这两点都保留。巴力一直在回合玩家手里时，结果和修前完全一样。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c51316684.lua
+++ b/script/c51316684.lua
@@ -81,7 +81,8 @@
 	g:DeleteGroup()
 end
 function c51316684.rmcon(e,tp,eg,ep,ev,re,r,rp)
-	return Duel.GetTurnPlayer()==tp and e:GetHandler():GetBattledGroup():GetCount()>0
+	local c=e:GetHandler()
+	return c:GetBattledGroup():IsExists(aux.IsInGroup,1,nil,c:GetAttackedGroup())
 end
 function c51316684.rmtg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,nil) end
```

## 修后

- 录像：[qa14351_after.yrp](qa14351_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
