# Q&A 24431

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 鬼计之主 阿鲁卡德(100272052)、月之书(14087893)、日全食之书(35480699) |
| 官方页面 | [Q&A 24431](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24431&request_locale=ja) |
| 改动的文件 | card.cpp、operations.cpp |

## 官方裁定

（A）场上有攻击表示、①『表侧表示的这张卡不能变成里侧守备表示』适用中的鬼计之主 阿鲁卡德时，可以以它为对象发动月之书；（B）同样局面下可以发动日全食之书。两种情况处理时阿鲁卡德都不会变成里侧守备表示，以攻击表示留在怪兽区（不会变成表侧守备表示，也不会被送去墓地）。

## 现状（修前）

以下错误见于先行卡版本。锁定的萌卡正式服原版在对应正式卡号场景中已经允许发动月之书和日全食之书。

修前（sim-pre 原引擎）：P1 回合主要阶段1，场上表侧表示的怪兽只有①适用中的阿鲁卡德时，P1 的空闲菜单里手卡月之书／日全食之书只有“盖放”（选项只有 sset、进战斗阶段、进结束阶段），不提供发动；把阿鲁卡德换成通常怪兽（24431_control、24431-b_control）就提供。用正常操作让阿鲁卡德出场（P0 第1回合用3只6星通常怪兽超量召唤，结束回合）后，P1 第2回合同样不提供月之书的发动。

上游最新版内核（5b97f8c，2026-11-26）已经在 is_capable_turn_set 里加了同样的判断，这一段不再需要。

- 录像：[qa24431-b_before.yrp](qa24431-b_before.yrp)、[qa24431_before.yrp](qa24431_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)

修前录像里没有操作（问的是能不能选），视频是用同一个客户端的残局模式点出来的。

## 原因

内核 src/core/card.cpp 第4002–4012行 card::is_capable_turn_set（Lua 的 Card.IsCanTurnSet，src/core/libcard.cpp 第3048–3053行）第4007行 `if(is_affected_by_effect(EFFECT_CANNOT_TURN_SET)) return FALSE;` 把所有作用在这张卡上的 EFFECT_CANNOT_TURN_SET 一律当成“不能被选、不能算进去”。阿鲁卡德的①是登记在它自己身上的单体效果（script/c100272052.lua 第16–21行 e1：EFFECT_TYPE_SINGLE + EFFECT_FLAG_SINGLE_RANGE + EFFECT_CANNOT_TURN_SET），于是月之书的对象过滤（script/c14087893.lua 第15行 `c:IsFaceup() and c:IsCanTurnSet()`）选不到它，日全食之书的发动检查（script/c35480699.lua 第15行 `Duel.IsExistingMatchingCard(Card.IsCanTurnSet,...)`）找不到怪兽，两张卡都不能发动。官方的区分是：『不能盖放』这类限制（玩家效果，如暗黑神鸟 斯摩夫『对方不能把卡盖放』；全场效果，如神圣光辉『不能把怪兽盖放』）会让“变成里侧”的效果不能发动（Q&A 8028、9677、15906、8800）；而只保护这张卡的『这张卡不能变成里侧守备表示』不妨碍发动和取对象，只是处理时不变（本题）。内核没有区分这两种。处理时的排除在 src/core/operations.cpp 第4858行 field::change_position（也调用 is_capable_turn_set）。修法：is_capable_turn_set 只看规则（连接、衍生物、已里侧）、全场效果（aura_effect 里的 EFFECT_CANNOT_TURN_SET）和玩家效果；change_position 处理时另外检查 is_affected_by_effect(EFFECT_CANNOT_TURN_SET)，单体/装备/对象/超量素材给的保护在这里挡住变化。没有按卡号特判；现有脚本里单体用法只有阿鲁卡德，全场用法只有神圣光辉，其余8张都是玩家效果，行为不变。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/card.cpp
+++ b/src/core/card.cpp
@@ -3999,12 +3999,18 @@
 		return FALSE;
 	return TRUE;
 }
+// Card.IsCanTurnSet: may this card be chosen for, or count toward, an effect of playerid that turns it face-down?
+// Rules (Link, Token, already face-down) and restrictions on Setting decide this: field effects such as
+// "monsters cannot be Set" and player effects such as "your opponent cannot Set cards".
+// An EFFECT_CANNOT_TURN_SET that only protects this card (single, equip, target or Xyz-material effect,
+// "this face-up card cannot be changed to face-down") does not stop such an effect from being activated or
+// this card from being chosen; it only stops the change itself (field::change_position).
 int32_t card::is_capable_turn_set(uint8_t playerid) {
 	if(data.type & (TYPE_LINK | TYPE_TOKEN))
 		return FALSE;
 	if(is_position(POS_FACEDOWN))
 		return FALSE;
-	if(is_affected_by_effect(EFFECT_CANNOT_TURN_SET))
+	if(find_effect(pduel->game_field->effects.aura_effect, EFFECT_CANNOT_TURN_SET, default_aura_filter))
 		return FALSE;
 	if(pduel->game_field->is_player_affected_by_effect(playerid, EFFECT_CANNOT_TURN_SET))
 		return FALSE;
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -4855,7 +4855,8 @@
 				|| (pcard->data.type & TYPE_LINK)
 				|| pcard->get_status(STATUS_SUMMONING | STATUS_SPSUMMON_STEP)
 				|| !pcard->is_affect_by_effect(reason_effect) || npos == opos
-				|| (!(pcard->data.type & TYPE_TOKEN) && (opos & POS_FACEUP) && (npos & POS_FACEDOWN) && !pcard->is_capable_turn_set(reason_player))
+				|| (!(pcard->data.type & TYPE_TOKEN) && (opos & POS_FACEUP) && (npos & POS_FACEDOWN)
+					&& (!pcard->is_capable_turn_set(reason_player) || pcard->is_affected_by_effect(EFFECT_CANNOT_TURN_SET)))
 				|| (reason_effect && pcard->is_affected_by_effect(EFFECT_CANNOT_CHANGE_POS_E))) {
 				cit = targets->container.erase(cit);
 			}
```

## 修后

- 录像：[qa24431-b_after.yrp](qa24431-b_after.yrp)、[qa24431_after.yrp](qa24431_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

默认正式服引擎可使用「鬼计妖魔之主 阿鲁卡德」的正式卡号 54083371 重现[月之书](formal-cases/24431_after_activate.json)和[日全食之书](formal-cases/24431-b_after_activate.json)。两张魔法结算后，阿鲁卡德都以攻击表示留在场上。原录像和 [scenario/](scenario/) 使用先行卡号 100272052。

游戏录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
